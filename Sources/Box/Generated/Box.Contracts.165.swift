import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.ZipDownload {
    public struct Status: Sendable {
        package let contract: BoxContracts.API
        package let zipDownloadId: String
    }
}

extension Box.Path.ZipDownload {
    public var status: Box.Path.ZipDownload.Status { .init(contract: contract, zipDownloadId: zipDownloadId) }
}

extension Box.Path.ZipDownload.Status {
    public func get() async throws(Box.Failure) -> Box.ZipDownloadStatus { try await self.contract.zipDownloads.status.get(zipDownloadId: self.zipDownloadId) }
}
