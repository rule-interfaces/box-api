public import Box_Contracts_1
public import Form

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
    public func update(ownedBy: BoxContracts1.Users.Folders.Request.Update.OwnedBy, fields: Box.Joined<String>? = nil, notify: Bool? = nil) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.users.folders.update(
            userId: self.userId,
            folderId: self.folderId,
            BoxContracts1.Users.Folders.Request.UpdateQuery(fields: fields, notify: notify),
            BoxContracts1.Users.Folders.Request.Update(ownedBy: ownedBy)
        )
    }
}
