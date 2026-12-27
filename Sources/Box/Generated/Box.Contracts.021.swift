import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.MetadataTemplates {
    public struct Enterprise: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.MetadataTemplates {
    public var enterprise: Box.Path.MetadataTemplates.Enterprise { .init(contract: contract) }
}

extension Box.Path.MetadataTemplates.Enterprise {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.MetadataTemplates {
        try await self.contract.metadataTemplates.enterprise.get(BoxContracts1.MetadataTemplates.Enterprise.Request.GetQuery(marker: marker, limit: limit))
    }
}
