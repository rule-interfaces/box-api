public import Box_Contracts_2
public import Box_Types
public import Byte
public import HTTP
public import HTTP_Router_Reply

extension Box.Path.ZipDownload {
    public struct Content: Sendable {
        package let contract: BoxContracts.API
        package let zipDownloadId: String
    }
}

extension Box.Path.ZipDownload {
    public var content: Box.Path.ZipDownload.Content { .init(contract: contract, zipDownloadId: zipDownloadId) }
}

extension Box.Path.ZipDownload.Content {
    public func get() async throws(Box.Failure) -> [Byte] { try await self.contract.zipDownloads.content.get(zipDownloadId: self.zipDownloadId).body }

    public func getReply() async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts2.ZipDownloads.Content.Reply.GetHeaders, [Byte]> {
        try await self.contract.zipDownloads.content.get(zipDownloadId: self.zipDownloadId)
    }
}
