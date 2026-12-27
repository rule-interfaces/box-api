import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.Folder {
    public struct Metadata: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path.Folder {
    public var metadata: Box.Path.Folder.Metadata { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder.Metadata {
    public func get(view: String? = nil) async throws(Box.Failure) -> Box.Metadatas {
        try await self.contract.folders.metadata.get(folderId: self.folderId, BoxContracts1.Folders.Metadata.Request.GetFolderIdQuery(view: view))
    }
}
