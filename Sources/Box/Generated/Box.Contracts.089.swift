import Box_Contracts_1
public import Box_Types

extension Box.Path.File {
    public struct AppItemAssociations: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var appItemAssociations: Box.Path.File.AppItemAssociations { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.AppItemAssociations {
    public func get(limit: Int64? = nil, marker: String? = nil, applicationType: String? = nil) async throws(Box.Failure) -> Box.AppItemAssociations {
        try await self.contract.files.appItemAssociations.get(
            fileId: self.fileId,
            BoxContracts1.Files.AppItemAssociations.Request.GetQuery(limit: limit, marker: marker, applicationType: applicationType)
        )
    }
}
