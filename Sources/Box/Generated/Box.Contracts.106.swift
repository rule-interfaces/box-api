import Box_Contracts_1
public import Box_Types

extension Box.Path.Folder {
    public struct AppItemAssociations: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path.Folder {
    public var appItemAssociations: Box.Path.Folder.AppItemAssociations { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder.AppItemAssociations {
    public func get(limit: Int64? = nil, marker: String? = nil, applicationType: String? = nil) async throws(Box.Failure) -> Box.AppItemAssociations {
        try await self.contract.folders.appItemAssociations.get(
            folderId: self.folderId,
            BoxContracts1.Folders.AppItemAssociations.Request.GetQuery(limit: limit, marker: marker, applicationType: applicationType)
        )
    }
}
