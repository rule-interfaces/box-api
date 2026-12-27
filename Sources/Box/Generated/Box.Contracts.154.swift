import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct ShieldInformationBarrierSegmentRestriction: Sendable {
        package let contract: BoxContracts.API
        package let shieldInformationBarrierSegmentRestrictionId: String
    }
}

extension Box.Path {
    public func shieldInformationBarrierSegmentRestriction(_ shieldInformationBarrierSegmentRestrictionId: String) -> Box.Path.ShieldInformationBarrierSegmentRestriction {
        .init(contract: contract, shieldInformationBarrierSegmentRestrictionId: shieldInformationBarrierSegmentRestrictionId)
    }
}

extension Box.Path.ShieldInformationBarrierSegmentRestriction {
    public func get() async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentRestriction {
        try await self.contract.shieldInformationBarrierSegmentRestrictions.get(shieldInformationBarrierSegmentRestrictionId: self.shieldInformationBarrierSegmentRestrictionId)
    }

    public func delete() async throws(Box.Failure) {
        try await self.contract.shieldInformationBarrierSegmentRestrictions.delete(shieldInformationBarrierSegmentRestrictionId: self.shieldInformationBarrierSegmentRestrictionId)
    }
}
