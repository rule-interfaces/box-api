import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.MetadataTemplates {
    public struct Global: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.MetadataTemplates {
    public var global: Box.Path.MetadataTemplates.Global { .init(contract: contract) }
}

extension Box.Path.MetadataTemplates.Global {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.MetadataTemplates {
        try await self.contract.metadataTemplates.global.get(BoxContracts1.MetadataTemplates.Global.Request.GetQuery(marker: marker, limit: limit))
    }
}
