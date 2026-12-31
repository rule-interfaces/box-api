public import Box_Contracts_1
public import Form
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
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
    public func get(version: String? = nil, accessToken: String? = nil, range: String? = nil, boxapi: String? = nil) async throws(Box.Failure) -> BoxContracts1.Files.Content.Reply.GetReply {
        try await self.contract.files.content.get(
            fileId: self.fileId,
            BoxContracts1.Files.Content.Request.GetQuery(version: version, accessToken: accessToken),
            BoxContracts1.Files.Content.Request.GetHeaders(range: range, boxapi: boxapi)
        ).body
    }

    public func uploadVersion(
        file: HTTP.Body.Multipart.File,
        attributes: Box.Encoded<BoxContracts1.Files.Content.Request.UploadVersion.Values.Attributes>,
        fields: Box.Joined<String>? = nil,
        ifMatch: String? = nil,
        contentMd5: String? = nil
    ) async throws(Box.Failure) -> Box.Files {
        try await self.contract.files.content.uploadVersion(
            fileId: self.fileId,
            BoxContracts1.Files.Content.Request.UploadVersionQuery(fields: fields),
            BoxContracts1.Files.Content.Request.UploadVersionHeaders(ifMatch: ifMatch, contentMd5: contentMd5),
            BoxContracts1.Files.Content.Request.UploadVersion(file: file, attributes: attributes)
        )
    }

    public func getReply(
        version: String? = nil,
        accessToken: String? = nil,
        range: String? = nil,
        boxapi: String? = nil
    ) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts1.Files.Content.Reply.GetHeaders, BoxContracts1.Files.Content.Reply.GetReply> {
        try await self.contract.files.content.get(
            fileId: self.fileId,
            BoxContracts1.Files.Content.Request.GetQuery(version: version, accessToken: accessToken),
            BoxContracts1.Files.Content.Request.GetHeaders(range: range, boxapi: boxapi)
        )
    }
}
