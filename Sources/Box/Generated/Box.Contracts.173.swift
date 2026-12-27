import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Taxonomy {
    public struct Node: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let taxonomyKey: String
        package let nodeId: String
    }
}

extension Box.Path.Taxonomy {
    public func node(_ nodeId: String) -> Box.Path.Taxonomy.Node { .init(contract: contract, namespace: namespace, taxonomyKey: taxonomyKey, nodeId: nodeId) }
}

extension Box.Path.Taxonomy.Node {
    public func get() async throws(Box.Failure) -> Box.MetadataTaxonomyNode {
        try await self.contract.metadataTaxonomies.nodes.get(namespace: self.namespace, taxonomyKey: self.taxonomyKey, nodeId: self.nodeId)
    }

    public func update(displayName: String? = nil) async throws(Box.Failure) -> Box.MetadataTaxonomyNode {
        try await self.contract.metadataTaxonomies.nodes.update(
            namespace: self.namespace,
            taxonomyKey: self.taxonomyKey,
            nodeId: self.nodeId,
            BoxContracts2.MetadataTaxonomies.Nodes.Request.Update(displayName: displayName)
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.metadataTaxonomies.nodes.delete(namespace: self.namespace, taxonomyKey: self.taxonomyKey, nodeId: self.nodeId) }
}
