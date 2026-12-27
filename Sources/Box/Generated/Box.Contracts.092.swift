import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.File {
    public struct Comments: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var comments: Box.Path.File.Comments { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Comments {
    public func list(fields: Box.Joined<String>? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Box.Failure) -> Box.Comments {
        try await self.contract.files.comments.list(fileId: self.fileId, BoxContracts1.Files.Comments.Request.ListQuery(fields: fields, limit: limit, offset: offset))
    }
}
