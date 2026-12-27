public import Box_Contracts_1
public import Box_Types

extension Box.Path {
    public struct Folder: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path {
    public func folder(_ folderId: String) -> Box.Path.Folder { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder {
    public func getSharedLink() async throws(Box.Failure) -> Box.FolderFull { try await self.contract.folders.getSharedLink(folderId: self.folderId) }

    public func updateSharedLink(sharedLink: BoxContracts1.Folders.Request.UpdateSharedLink.SharedLink? = nil) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.updateSharedLink(folderId: self.folderId, BoxContracts1.Folders.Request.UpdateSharedLink(sharedLink: sharedLink))
    }

    public func get(_ query: BoxContracts1.Folders.Request.GetQuery, _ headers: BoxContracts1.Folders.Request.GetHeaders) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.get(folderId: self.folderId, query, headers)
    }

    public func restore(_ query: BoxContracts1.Folders.Request.RestoreQuery, _ request: BoxContracts1.Folders.Request.Restore) async throws(Box.Failure) -> Box.TrashFolderRestored {
        try await self.contract.folders.restore(folderId: self.folderId, query, request)
    }

    public func update(
        _ query: BoxContracts1.Folders.Request.UpdateQuery,
        _ headers: BoxContracts1.Folders.Request.UpdateHeaders,
        _ request: BoxContracts1.Folders.Request.Update
    ) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.update(folderId: self.folderId, query, headers, request)
    }

    public func delete(_ query: BoxContracts1.Folders.Request.DeleteQuery, _ headers: BoxContracts1.Folders.Request.DeleteHeaders) async throws(Box.Failure) {
        try await self.contract.folders.delete(folderId: self.folderId, query, headers)
    }

    public func copy(_ query: BoxContracts1.Folders.Request.CopyQuery, _ request: BoxContracts1.Folders.Request.Copy) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.copy(folderId: self.folderId, query, request)
    }
}
