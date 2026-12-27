public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct MetadataCascadePolicy: Sendable {
        package let contract: BoxContracts.API
        package let metadataCascadePolicyId: String
    }
}

extension Box.Path {
    public func metadataCascadePolicy(_ metadataCascadePolicyId: String) -> Box.Path.MetadataCascadePolicy { .init(contract: contract, metadataCascadePolicyId: metadataCascadePolicyId) }
}

extension Box.Path.MetadataCascadePolicy {
    public func get() async throws(Box.Failure) -> Box.MetadataCascadePolicy { try await self.contract.metadataCascadePolicies.get(metadataCascadePolicyId: self.metadataCascadePolicyId) }

    public func delete() async throws(Box.Failure) { try await self.contract.metadataCascadePolicies.delete(metadataCascadePolicyId: self.metadataCascadePolicyId) }

    public func apply(conflictResolution: BoxContracts1.MetadataCascadePolicies.Request.Apply.ConflictResolution) async throws(Box.Failure) {
        try await self.contract.metadataCascadePolicies.apply(
            metadataCascadePolicyId: self.metadataCascadePolicyId,
            BoxContracts1.MetadataCascadePolicies.Request.Apply(conflictResolution: conflictResolution)
        )
    }
}
