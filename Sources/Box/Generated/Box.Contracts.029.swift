public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct MetadataCascadePolicies: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var metadataCascadePolicies: Box.Path.MetadataCascadePolicies { .init(contract: contract) }
}

extension Box.Path.MetadataCascadePolicies {
    public func get(folderId: String, ownerEnterpriseId: String? = nil, marker: String? = nil, offset: Int64? = nil) async throws(Box.Failure) -> Box.MetadataCascadePolicies {
        try await self.contract.metadataCascadePolicies.get(
            BoxContracts1.MetadataCascadePolicies.Request.GetQuery(folderId: folderId, ownerEnterpriseId: ownerEnterpriseId, marker: marker, offset: offset)
        )
    }

    public func create(folderId: String, scope: BoxContracts1.MetadataCascadePolicies.Request.Create.Scope, templateKey: String) async throws(Box.Failure) -> Box.MetadataCascadePolicy {
        try await self.contract.metadataCascadePolicies.create(BoxContracts1.MetadataCascadePolicies.Request.Create(folderId: folderId, scope: scope, templateKey: templateKey))
    }
}
