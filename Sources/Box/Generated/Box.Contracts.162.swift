import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct StoragePolicy: Sendable {
        package let contract: BoxContracts.API
        package let storagePolicyId: String
    }
}

extension Box.Path {
    public func storagePolicy(_ storagePolicyId: String) -> Box.Path.StoragePolicy { .init(contract: contract, storagePolicyId: storagePolicyId) }
}

extension Box.Path.StoragePolicy {
    public func get() async throws(Box.Failure) -> Box.StoragePolicy { try await self.contract.storagePolicies.get(storagePolicyId: self.storagePolicyId) }
}
