import Box_Contracts_1
public import Box_Types
public import Form

extension Box.Path.File {
    public struct Collaborations: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var collaborations: Box.Path.File.Collaborations { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Collaborations {
    public func get(fields: Box.Joined<String>? = nil, limit: Int64? = nil, marker: String? = nil) async throws(Box.Failure) -> Box.Collaborations {
        try await self.contract.files.collaborations.get(fileId: self.fileId, BoxContracts1.Files.Collaborations.Request.GetQuery(fields: fields, limit: limit, marker: marker))
    }
}
