public import Box_Contracts_1
public import Form

extension Box.Path {
    public struct Folders: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var folders: Box.Path.Folders { .init(contract: contract) }
}

extension Box.Path.Folders {
    public func create(
        name: String,
        parent: BoxContracts1.Folders.Request.Create.Parent,
        fields: Box.Joined<String>? = nil,
        folderUploadEmail: BoxContracts1.Folders.Request.Create.FolderUploadEmail? = nil,
        syncState: BoxContracts1.Folders.Request.Create.SyncState? = nil
    ) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.create(
            BoxContracts1.Folders.Request.CreateQuery(fields: fields),
            BoxContracts1.Folders.Request.Create(name: name, parent: parent, folderUploadEmail: folderUploadEmail, syncState: syncState)
        )
    }
}
