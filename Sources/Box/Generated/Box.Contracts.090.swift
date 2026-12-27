public import Box_Contracts_1
public import Box_Types
public import HTTP
public import HTTP_Router_Reply

extension Box.Path.File {
    public struct Content: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var content: Box.Path.File.Content { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Content {
    public func get(
        _ query: BoxContracts1.Files.Content.Request.GetQuery,
        _ headers: BoxContracts1.Files.Content.Request.GetHeaders
    ) async throws(Box.Failure) -> BoxContracts1.Files.Content.Reply.GetReply {
        try await self.contract.files.content.get(fileId: self.fileId, query, headers).body
    }

    public func uploadVersion(
        _ query: BoxContracts1.Files.Content.Request.UploadVersionQuery,
        _ headers: BoxContracts1.Files.Content.Request.UploadVersionHeaders,
        _ request: BoxContracts1.Files.Content.Request.UploadVersion
    ) async throws(Box.Failure) -> Box.Files {
        try await self.contract.files.content.uploadVersion(fileId: self.fileId, query, headers, request)
    }

    public func getReply(
        _ query: BoxContracts1.Files.Content.Request.GetQuery,
        _ headers: BoxContracts1.Files.Content.Request.GetHeaders
    ) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts1.Files.Content.Reply.GetHeaders, BoxContracts1.Files.Content.Reply.GetReply> {
        try await self.contract.files.content.get(fileId: self.fileId, query, headers)
    }
}
