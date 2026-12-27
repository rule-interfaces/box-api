public import Box_Contracts_2
public import Box_Types

extension Box.Path.ShieldInformationBarriers {
    public struct ChangeStatus: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.ShieldInformationBarriers {
    public var changeStatus: Box.Path.ShieldInformationBarriers.ChangeStatus { .init(contract: contract) }
}

extension Box.Path.ShieldInformationBarriers.ChangeStatus {
    public func create(id: String, status: BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create.Status) async throws(Box.Failure) -> Box.ShieldInformationBarrier {
        try await self.contract.shieldInformationBarriers.changeStatus.create(BoxContracts2.ShieldInformationBarriers.ChangeStatus.Request.Create(id: id, status: status))
    }
}
