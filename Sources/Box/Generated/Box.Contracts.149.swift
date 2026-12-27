import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct ShieldInformationBarrier: Sendable {
        package let contract: BoxContracts.API
        package let shieldInformationBarrierId: String
    }
}

extension Box.Path {
    public func shieldInformationBarrier(_ shieldInformationBarrierId: String) -> Box.Path.ShieldInformationBarrier {
        .init(contract: contract, shieldInformationBarrierId: shieldInformationBarrierId)
    }
}

extension Box.Path.ShieldInformationBarrier {
    public func get() async throws(Box.Failure) -> Box.ShieldInformationBarrier { try await self.contract.shieldInformationBarriers.get(shieldInformationBarrierId: self.shieldInformationBarrierId) }
}
