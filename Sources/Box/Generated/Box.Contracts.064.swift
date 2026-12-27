public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct ZipDownloads: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var zipDownloads: Box.Path.ZipDownloads { .init(contract: contract) }
}

extension Box.Path.ZipDownloads {
    public func create(items: [BoxContracts2.ZipDownloads.Request.Create.Items], downloadFileName: String? = nil) async throws(Box.Failure) -> Box.ZipDownload {
        try await self.contract.zipDownloads.create(BoxContracts2.ZipDownloads.Request.Create(items: items, downloadFileName: downloadFileName))
    }
}
