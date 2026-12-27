import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct MetadataTaxonomies: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var metadataTaxonomies: Box.Path.MetadataTaxonomies { .init(contract: contract) }
}

extension Box.Path.MetadataTaxonomies {
    public func create(displayName: String, namespace: String, key: String? = nil) async throws(Box.Failure) -> Box.MetadataTaxonomy {
        try await self.contract.metadataTaxonomies.create(BoxContracts2.MetadataTaxonomies.Request.Create(displayName: displayName, namespace: namespace, key: key))
    }
}
