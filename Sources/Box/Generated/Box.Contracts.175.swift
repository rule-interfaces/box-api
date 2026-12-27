import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct Namespace: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
    }
}

extension Box.Path {
    public func namespace(_ namespace: String) -> Box.Path.Namespace { .init(contract: contract, namespace: namespace) }
}

extension Box.Path.Namespace {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.MetadataTaxonomies {
        try await self.contract.metadataTaxonomies.get(namespace: self.namespace, BoxContracts2.MetadataTaxonomies.Request.GetNamespaceQuery(marker: marker, limit: limit))
    }
}
