public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct ShieldInformationBarrierSegmentRestrictions: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var shieldInformationBarrierSegmentRestrictions: Box.Path.ShieldInformationBarrierSegmentRestrictions { .init(contract: contract) }
}

extension Box.Path.ShieldInformationBarrierSegmentRestrictions {
    public func get(shieldInformationBarrierSegmentId: String, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentRestrictions {
        try await self.contract.shieldInformationBarrierSegmentRestrictions.get(
            BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.GetQuery(shieldInformationBarrierSegmentId: shieldInformationBarrierSegmentId, marker: marker, limit: limit)
        )
    }

    public func create(
        shieldInformationBarrierSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.ShieldInformationBarrierSegment,
        restrictedSegment: BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create.RestrictedSegment,
        shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil
    ) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentRestriction {
        try await self.contract.shieldInformationBarrierSegmentRestrictions.create(
            BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Request.Create(
                shieldInformationBarrierSegment: shieldInformationBarrierSegment,
                restrictedSegment: restrictedSegment,
                shieldInformationBarrier: shieldInformationBarrier
            )
        )
    }
}
