public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct ShieldInformationBarrierSegmentMembers: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var shieldInformationBarrierSegmentMembers: Box.Path.ShieldInformationBarrierSegmentMembers { .init(contract: contract) }
}

extension Box.Path.ShieldInformationBarrierSegmentMembers {
    public func get(shieldInformationBarrierSegmentId: String, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentMembers {
        try await self.contract.shieldInformationBarrierSegmentMembers.get(
            BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.GetQuery(shieldInformationBarrierSegmentId: shieldInformationBarrierSegmentId, marker: marker, limit: limit)
        )
    }

    public func create(
        shieldInformationBarrierSegment: BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.Create.ShieldInformationBarrierSegment,
        user: Box.UserBase,
        type: String? = nil,
        shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil
    ) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentMember {
        try await self.contract.shieldInformationBarrierSegmentMembers.create(
            BoxContracts2.ShieldInformationBarrierSegmentMembers.Request.Create(
                shieldInformationBarrierSegment: shieldInformationBarrierSegment,
                user: user,
                type: type,
                shieldInformationBarrier: shieldInformationBarrier
            )
        )
    }
}
