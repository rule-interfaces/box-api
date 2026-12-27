import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.File {
    public struct FileVersion: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
        package let fileVersionId: String
    }
}

extension Box.Path.File {
    public func fileVersion(_ fileVersionId: String) -> Box.Path.File.FileVersion { .init(contract: contract, fileId: fileId, fileVersionId: fileVersionId) }
}

extension Box.Path.File.FileVersion {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.FileVersionFull {
        try await self.contract.files.versions.get(fileId: self.fileId, fileVersionId: self.fileVersionId, BoxContracts1.Files.Versions.Request.GetQuery(fields: fields))
    }

    public func update(trashedAt: String? = nil) async throws(Box.Failure) -> Box.FileVersionFull {
        try await self.contract.files.versions.update(fileId: self.fileId, fileVersionId: self.fileVersionId, BoxContracts1.Files.Versions.Request.Update(trashedAt: trashedAt))
    }

    public func delete(ifMatch: String? = nil) async throws(Box.Failure) {
        try await self.contract.files.versions.delete(fileId: self.fileId, fileVersionId: self.fileVersionId, BoxContracts1.Files.Versions.Request.DeleteHeaders(ifMatch: ifMatch))
    }
}
