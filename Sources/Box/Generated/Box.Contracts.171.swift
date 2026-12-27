import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Taxonomy {
    public struct Levels: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let taxonomyKey: String
    }
}

extension Box.Path.Taxonomy {
    public var levels: Box.Path.Taxonomy.Levels { .init(contract: contract, namespace: namespace, taxonomyKey: taxonomyKey) }
}

extension Box.Path.Taxonomy.Levels {
    public func create(_ request: [Box.MetadataTaxonomyLevel]) async throws(Box.Failure) -> Box.MetadataTaxonomyLevels {
        try await self.contract.metadataTaxonomies.levels.create(namespace: self.namespace, taxonomyKey: self.taxonomyKey, request)
    }
}
