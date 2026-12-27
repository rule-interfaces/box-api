import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.File {
    public struct Versions: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var versions: Box.Path.File.Versions { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Versions {
    public func list(fields: Box.Joined<String>? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Box.Failure) -> Box.FileVersions {
        try await self.contract.files.versions.list(fileId: self.fileId, BoxContracts1.Files.Versions.Request.ListQuery(fields: fields, limit: limit, offset: offset))
    }
}
