import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Taxonomy {
    public struct LevelIndex: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let taxonomyKey: String
        package let levelIndex: Int64
    }
}

extension Box.Path.Taxonomy {
    public func levelIndex(_ levelIndex: Int64) -> Box.Path.Taxonomy.LevelIndex { .init(contract: contract, namespace: namespace, taxonomyKey: taxonomyKey, levelIndex: levelIndex) }
}

extension Box.Path.Taxonomy.LevelIndex {
    public func update(displayName: String, description: String? = nil) async throws(Box.Failure) -> Box.MetadataTaxonomyLevel {
        try await self.contract.metadataTaxonomies.levels.update(
            namespace: self.namespace,
            taxonomyKey: self.taxonomyKey,
            levelIndex: self.levelIndex,
            BoxContracts2.MetadataTaxonomies.Levels.Request.Update(displayName: displayName, description: description)
        )
    }
}
