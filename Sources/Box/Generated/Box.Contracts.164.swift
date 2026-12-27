public import Box_Types

extension Box.Path {
    public struct ZipDownload: Sendable {
        package let contract: BoxContracts.API
        package let zipDownloadId: String
    }
}

extension Box.Path {
    public func zipDownload(_ zipDownloadId: String) -> Box.Path.ZipDownload { .init(contract: contract, zipDownloadId: zipDownloadId) }
}
