import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct ShieldInformationBarriers: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var shieldInformationBarriers: Box.Path.ShieldInformationBarriers { .init(contract: contract) }
}

extension Box.Path.ShieldInformationBarriers {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarriers {
        try await self.contract.shieldInformationBarriers.get(BoxContracts2.ShieldInformationBarriers.Request.GetQuery(marker: marker, limit: limit))
    }

    public func create(enterprise: Box.EnterpriseBase) async throws(Box.Failure) -> Box.ShieldInformationBarrier {
        try await self.contract.shieldInformationBarriers.create(BoxContracts2.ShieldInformationBarriers.Request.Create(enterprise: enterprise))
    }
}
