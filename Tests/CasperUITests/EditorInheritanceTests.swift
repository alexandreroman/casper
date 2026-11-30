import Foundation
import XCTest
import CasperCore
import CasperGit
import CasperTestSupport
@testable import CasperUI

/// Which editor a new or adopted workspace starts with. Each repository keeps its own
/// editor, so the choice is scoped to the target Space: the workspace the creation
/// was requested from when it belongs there, else the selected one when it does,
/// falling back to the Space's primary — never a workspace of another Space.
@MainActor
final class EditorInheritanceTests: XCTestCase {
    /// Open a fresh Git repository as a Space of `model`. `addSpace` selects the new
    /// primary, which is how its id is read back. Returns the Space's id, the
    /// primary's id, and the repository folder.
    private func addGitSpace(to model: AppModel) throws -> (spaceID: UUID, primaryID: UUID, repo: URL) {
        let repo = makeTemporaryDirectory(prefix: "casper-editor")
        try GitFixture.repository(at: repo.path)
        model.addSpace(folderURL: repo, probe: AppModel.gitProbe)
        let primaryID = try XCTUnwrap(model.selectedWorkspaceID)
        let space = try XCTUnwrap(model.workspace(id: primaryID).flatMap { model.space(for: $0) })
        return (space.id, primaryID, repo)
    }

    /// A worktree of `repo` registered at a sibling path, on a branch named `name`,
    /// that Casper does not track yet.
    private func makeUntrackedWorktree(of repo: URL, named name: String) throws -> URL {
        let worktree = repo.deletingLastPathComponent()
            .appendingPathComponent(repo.lastPathComponent + "-" + name)
        _ = try Repository.open(atPath: repo.path).addWorktree(name: name, atPath: worktree.path, basedOn: nil)
        return worktree
    }

    private func editor(of workspaceID: UUID, in model: AppModel) throws -> EditorKind? {
        try XCTUnwrap(model.workspace(id: workspaceID)).lastUsedEditor
    }

    // MARK: - Space header "+" (UI creation)

    func testCreatingIntoASpaceIgnoresTheSelectedWorkspaceOfAnotherSpace() async throws {
        let model = makeModel()
        let spaceA = try addGitSpace(to: model)
        let spaceB = try addGitSpace(to: model)
        model.selectEditor(.intellijIdea, for: spaceA.primaryID)
        model.selectEditor(.vscode, for: spaceB.primaryID)
        model.selectWorkspace(spaceB.primaryID)

        let created = try await model.createLinkedWorkspace(
            spaceID: spaceA.spaceID, name: "feature", base: nil).get()

        XCTAssertEqual(try editor(of: created.id, in: model), .intellijIdea)
    }

    func testCreatingFromASelectedSiblingWithoutAnEditorFallsBackToThePrimary() async throws {
        let model = makeModel()
        let space = try addGitSpace(to: model)
        // Created while the primary has no editor yet, so the sibling starts with none.
        let sibling = try await model.createLinkedWorkspace(
            spaceID: space.spaceID, name: "sibling", base: nil).get()
        model.selectEditor(.intellijIdea, for: space.primaryID)
        model.selectWorkspace(sibling.id)
        XCTAssertNil(try editor(of: sibling.id, in: model))

        let created = try await model.createLinkedWorkspace(
            spaceID: space.spaceID, name: "feature", base: nil).get()

        XCTAssertEqual(try editor(of: created.id, in: model), .intellijIdea)
    }

    func testCreatingFromASelectedSiblingKeepsItsOwnEditorOverThePrimary() async throws {
        let model = makeModel()
        let space = try addGitSpace(to: model)
        model.selectEditor(.intellijIdea, for: space.primaryID)
        let sibling = try await model.createLinkedWorkspace(
            spaceID: space.spaceID, name: "sibling", base: nil).get()
        model.selectEditor(.xcode, for: sibling.id)
        model.selectWorkspace(sibling.id)

        let created = try await model.createLinkedWorkspace(
            spaceID: space.spaceID, name: "feature", base: nil).get()

        XCTAssertEqual(try editor(of: created.id, in: model), .xcode)
    }

    // MARK: - `casper workspace new` (control channel)

    func testControlCreationInheritsFromTheCallerNotTheSelectedWorkspace() async throws {
        let model = makeModel()
        let spaceA = try addGitSpace(to: model)
        let spaceB = try addGitSpace(to: model)
        model.selectEditor(.intellijIdea, for: spaceA.primaryID)
        model.selectEditor(.vscode, for: spaceB.primaryID)
        model.selectWorkspace(spaceB.primaryID)

        let info = try await model.controlCreateWorkspace(
            inSpaceOf: spaceA.primaryID, branch: "feature", base: nil).get()

        let createdID = try XCTUnwrap(UUID(uuidString: info.id))
        XCTAssertEqual(try editor(of: createdID, in: model), .intellijIdea)
    }

    func testControlCreationFromALinkedWorkspacePrefersItsEditorOverThePrimary() async throws {
        let model = makeModel()
        let spaceA = try addGitSpace(to: model)
        model.selectEditor(.intellijIdea, for: spaceA.primaryID)
        let caller = try await model.createLinkedWorkspace(
            spaceID: spaceA.spaceID, name: "caller", base: nil).get()
        model.selectEditor(.xcode, for: caller.id)
        let spaceB = try addGitSpace(to: model)
        model.selectEditor(.vscode, for: spaceB.primaryID)
        model.selectWorkspace(spaceB.primaryID)

        let info = try await model.controlCreateWorkspace(
            inSpaceOf: caller.id, branch: "feature", base: nil).get()

        let createdID = try XCTUnwrap(UUID(uuidString: info.id))
        XCTAssertEqual(try editor(of: createdID, in: model), .xcode)
    }

    // MARK: - Adopting an existing worktree ("Add Folder…")

    func testAdoptingAWorktreeOfAnOpenRepositoryTakesThePrimaryEditor() throws {
        let model = makeModel()
        let spaceA = try addGitSpace(to: model)
        let worktree = try makeUntrackedWorktree(of: spaceA.repo, named: "adopted")
        let spaceB = try addGitSpace(to: model)
        model.selectEditor(.intellijIdea, for: spaceA.primaryID)
        model.selectEditor(.vscode, for: spaceB.primaryID)
        model.selectWorkspace(spaceB.primaryID)

        model.addSpace(folderURL: worktree, probe: AppModel.gitProbe)

        // Adoption selects the adopted workspace.
        let adoptedID = try XCTUnwrap(model.selectedWorkspaceID)
        XCTAssertNotEqual(adoptedID, spaceB.primaryID)
        XCTAssertEqual(try editor(of: adoptedID, in: model), .intellijIdea)
    }

    /// A worktree whose repository is not open brings a brand-new Space with it: there
    /// is nothing in that Space to inherit from, so the adopted workspace starts with
    /// no editor, like the new primary — not with the selected workspace's.
    func testAdoptingAWorktreeIntoANewSpaceInheritsNothingFromAnotherSpace() throws {
        let model = makeModel()
        let other = try addGitSpace(to: model)
        model.selectEditor(.vscode, for: other.primaryID)
        let repo = makeTemporaryDirectory(prefix: "casper-editor")
        try GitFixture.repository(at: repo.path)
        let worktree = try makeUntrackedWorktree(of: repo, named: "adopted")

        model.addSpace(folderURL: worktree, probe: AppModel.gitProbe)

        let adoptedID = try XCTUnwrap(model.selectedWorkspaceID)
        XCTAssertNotEqual(adoptedID, other.primaryID)
        XCTAssertNil(try editor(of: adoptedID, in: model))
    }
}
