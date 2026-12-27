import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct ShieldInformationBarrierSegments: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var shieldInformationBarrierSegments: Box.Path.ShieldInformationBarrierSegments { .init(contract: contract) }
}

extension Box.Path.ShieldInformationBarrierSegments {
    public func get(shieldInformationBarrierId: String, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegments {
        try await self.contract.shieldInformationBarrierSegments.get(
            BoxContracts2.ShieldInformationBarrierSegments.Request.GetQuery(shieldInformationBarrierId: shieldInformationBarrierId, marker: marker, limit: limit)
        )
    }

    public func create(shieldInformationBarrier: Box.ShieldInformationBarrierBase, name: String, description: String? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegment {
        try await self.contract.shieldInformationBarrierSegments.create(
            BoxContracts2.ShieldInformationBarrierSegments.Request.Create(shieldInformationBarrier: shieldInformationBarrier, name: name, description: description)
        )
    }
}
