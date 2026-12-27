import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct Taxonomy: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let taxonomyKey: String
    }
}

extension Box.Path {
    public func taxonomy(_ namespace: String, _ taxonomyKey: String) -> Box.Path.Taxonomy { .init(contract: contract, namespace: namespace, taxonomyKey: taxonomyKey) }
}

extension Box.Path.Taxonomy {
    public func get() async throws(Box.Failure) -> Box.MetadataTaxonomy { try await self.contract.metadataTaxonomies.get(namespace: self.namespace, taxonomyKey: self.taxonomyKey) }

    public func update(displayName: String) async throws(Box.Failure) -> Box.MetadataTaxonomy {
        try await self.contract.metadataTaxonomies.update(namespace: self.namespace, taxonomyKey: self.taxonomyKey, BoxContracts2.MetadataTaxonomies.Request.Update(displayName: displayName))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.metadataTaxonomies.delete(namespace: self.namespace, taxonomyKey: self.taxonomyKey) }

    public func levelsAppend(displayName: String, description: String? = nil) async throws(Box.Failure) -> Box.MetadataTaxonomyLevels {
        try await self.contract.metadataTaxonomies.levelsAppend(
            namespace: self.namespace,
            taxonomyKey: self.taxonomyKey,
            BoxContracts2.MetadataTaxonomies.Request.LevelsAppend(displayName: displayName, description: description)
        )
    }

    public func levelsTrim() async throws(Box.Failure) -> Box.MetadataTaxonomyLevels {
        try await self.contract.metadataTaxonomies.levelsTrim(namespace: self.namespace, taxonomyKey: self.taxonomyKey)
    }
}
