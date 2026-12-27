import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Taxonomy {
    public struct Nodes: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let taxonomyKey: String
    }
}

extension Box.Path.Taxonomy {
    public var nodes: Box.Path.Taxonomy.Nodes { .init(contract: contract, namespace: namespace, taxonomyKey: taxonomyKey) }
}

extension Box.Path.Taxonomy.Nodes {
    public func get(
        level: [Int64]? = nil,
        parent: [String]? = nil,
        ancestor: [String]? = nil,
        query: String? = nil,
        includeTotalResultCount: Bool? = nil,
        marker: String? = nil,
        limit: Int64? = nil
    ) async throws(Box.Failure) -> Box.MetadataTaxonomyNodes {
        try await self.contract.metadataTaxonomies.nodes.get(
            namespace: self.namespace,
            taxonomyKey: self.taxonomyKey,
            BoxContracts2.MetadataTaxonomies.Nodes.Request.GetNamespaceTaxonomyKeyQuery(
                level: level,
                parent: parent,
                ancestor: ancestor,
                query: query,
                includeTotalResultCount: includeTotalResultCount,
                marker: marker,
                limit: limit
            )
        )
    }

    public func create(displayName: String, level: Int64, parentId: String? = nil) async throws(Box.Failure) -> Box.MetadataTaxonomyNode {
        try await self.contract.metadataTaxonomies.nodes.create(
            namespace: self.namespace,
            taxonomyKey: self.taxonomyKey,
            BoxContracts2.MetadataTaxonomies.Nodes.Request.Create(displayName: displayName, level: level, parentId: parentId)
        )
    }
}
