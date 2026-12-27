public import Box_Contracts_1
public import Box_Types
public import HTTP
public import HTTP_Router_Reply

extension Box.Path.File {
    public struct ThumbnailPng: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var thumbnailPng: Box.Path.File.ThumbnailPng { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.ThumbnailPng {
    public func get(minHeight: Int64? = nil, minWidth: Int64? = nil, maxHeight: Int64? = nil, maxWidth: Int64? = nil) async throws(Box.Failure) -> BoxContracts1.Files.ThumbnailPng.Reply.GetReply {
        try await self.contract.files.thumbnailPng.get(
            fileId: self.fileId,
            BoxContracts1.Files.ThumbnailPng.Request.GetQuery(minHeight: minHeight, minWidth: minWidth, maxHeight: maxHeight, maxWidth: maxWidth)
        ).body
    }

    public func getReply(
        minHeight: Int64? = nil,
        minWidth: Int64? = nil,
        maxHeight: Int64? = nil,
        maxWidth: Int64? = nil
    ) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts1.Files.ThumbnailPng.Reply.GetHeaders, BoxContracts1.Files.ThumbnailPng.Reply.GetReply> {
        try await self.contract.files.thumbnailPng.get(
            fileId: self.fileId,
            BoxContracts1.Files.ThumbnailPng.Request.GetQuery(minHeight: minHeight, minWidth: minWidth, maxHeight: maxHeight, maxWidth: maxWidth)
        )
    }
}
