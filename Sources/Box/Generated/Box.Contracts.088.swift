public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct File: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path {
    public func file(_ fileId: String) -> Box.Path.File { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File {
    public func getSharedLink() async throws(Box.Failure) -> Box.FileFull { try await self.contract.files.getSharedLink(fileId: self.fileId) }

    public func updateSharedLink(sharedLink: BoxContracts1.Files.Request.UpdateSharedLink.SharedLink? = nil) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.updateSharedLink(fileId: self.fileId, BoxContracts1.Files.Request.UpdateSharedLink(sharedLink: sharedLink))
    }

    public func get(_ query: BoxContracts1.Files.Request.GetQuery, _ headers: BoxContracts1.Files.Request.GetHeaders) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.get(fileId: self.fileId, query, headers)
    }

    public func restore(_ query: BoxContracts1.Files.Request.RestoreQuery, _ request: BoxContracts1.Files.Request.Restore) async throws(Box.Failure) -> Box.TrashFileRestored {
        try await self.contract.files.restore(fileId: self.fileId, query, request)
    }

    public func update(
        _ query: BoxContracts1.Files.Request.UpdateQuery,
        _ headers: BoxContracts1.Files.Request.UpdateHeaders,
        _ request: BoxContracts1.Files.Request.Update
    ) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.update(fileId: self.fileId, query, headers, request)
    }

    public func delete(ifMatch: String? = nil) async throws(Box.Failure) { try await self.contract.files.delete(fileId: self.fileId, BoxContracts1.Files.Request.DeleteHeaders(ifMatch: ifMatch)) }

    public func uploadSessions(fileSize: Int64, fileName: String? = nil) async throws(Box.Failure) -> Box.UploadSession {
        try await self.contract.files.uploadSessionsFileId(fileId: self.fileId, BoxContracts1.Files.Request.UploadSessionsFileId(fileSize: fileSize, fileName: fileName))
    }

    public func copy(_ query: BoxContracts1.Files.Request.CopyQuery, _ request: BoxContracts1.Files.Request.Copy) async throws(Box.Failure) -> Box.FileFull {
        try await self.contract.files.copy(fileId: self.fileId, query, request)
    }
}
