public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct StoragePolicyAssignment: Sendable {
        package let contract: BoxContracts.API
        package let storagePolicyAssignmentId: String
    }
}

extension Box.Path {
    public func storagePolicyAssignment(_ storagePolicyAssignmentId: String) -> Box.Path.StoragePolicyAssignment { .init(contract: contract, storagePolicyAssignmentId: storagePolicyAssignmentId) }
}

extension Box.Path.StoragePolicyAssignment {
    public func get() async throws(Box.Failure) -> Box.StoragePolicyAssignment { try await self.contract.storagePolicyAssignments.get(storagePolicyAssignmentId: self.storagePolicyAssignmentId) }

    public func update(storagePolicy: BoxContracts2.StoragePolicyAssignments.Request.Update.StoragePolicy) async throws(Box.Failure) -> Box.StoragePolicyAssignment {
        try await self.contract.storagePolicyAssignments.update(
            storagePolicyAssignmentId: self.storagePolicyAssignmentId,
            BoxContracts2.StoragePolicyAssignments.Request.Update(storagePolicy: storagePolicy)
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.storagePolicyAssignments.delete(storagePolicyAssignmentId: self.storagePolicyAssignmentId) }
}
