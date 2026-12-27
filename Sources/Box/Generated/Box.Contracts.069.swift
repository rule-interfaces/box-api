public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct StoragePolicyAssignments: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var storagePolicyAssignments: Box.Path.StoragePolicyAssignments { .init(contract: contract) }
}

extension Box.Path.StoragePolicyAssignments {
    public func get(
        resolvedForType: BoxContracts2.StoragePolicyAssignments.Request.GetQuery.ResolvedForType,
        resolvedForId: String,
        marker: String? = nil
    ) async throws(Box.Failure) -> Box.StoragePolicyAssignments {
        try await self.contract.storagePolicyAssignments.get(BoxContracts2.StoragePolicyAssignments.Request.GetQuery(resolvedForType: resolvedForType, resolvedForId: resolvedForId, marker: marker))
    }

    public func create(
        storagePolicy: BoxContracts2.StoragePolicyAssignments.Request.Create.StoragePolicy,
        assignedTo: BoxContracts2.StoragePolicyAssignments.Request.Create.AssignedTo
    ) async throws(Box.Failure) -> Box.StoragePolicyAssignment {
        try await self.contract.storagePolicyAssignments.create(BoxContracts2.StoragePolicyAssignments.Request.Create(storagePolicy: storagePolicy, assignedTo: assignedTo))
    }
}
