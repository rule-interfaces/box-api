public import Box_Contracts_1
public import Box_Types

extension Box.Path.User {
    public struct Folder: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
        package let folderId: String
    }
}

extension Box.Path.User {
    public func folder(_ folderId: String) -> Box.Path.User.Folder { .init(contract: contract, userId: userId, folderId: folderId) }
}

extension Box.Path.User.Folder {
    public func update(_ query: BoxContracts1.Users.Folders.Request.UpdateQuery, _ request: BoxContracts1.Users.Folders.Request.Update) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.users.folders.update(userId: self.userId, folderId: self.folderId, query, request)
    }
}
