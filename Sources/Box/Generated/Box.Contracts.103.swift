import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.Folder {
    public struct Trash: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path.Folder {
    public var trash: Box.Path.Folder.Trash { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder.Trash {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.TrashFolder {
        try await self.contract.folders.trash.get(folderId: self.folderId, BoxContracts1.Folders.Trash.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.folders.trash.delete(folderId: self.folderId) }
}
