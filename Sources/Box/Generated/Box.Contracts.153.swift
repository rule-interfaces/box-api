import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct ShieldInformationBarrierSegmentMember: Sendable {
        package let contract: BoxContracts.API
        package let shieldInformationBarrierSegmentMemberId: String
    }
}

extension Box.Path {
    public func shieldInformationBarrierSegmentMember(_ shieldInformationBarrierSegmentMemberId: String) -> Box.Path.ShieldInformationBarrierSegmentMember {
        .init(contract: contract, shieldInformationBarrierSegmentMemberId: shieldInformationBarrierSegmentMemberId)
    }
}

extension Box.Path.ShieldInformationBarrierSegmentMember {
    public func get() async throws(Box.Failure) -> Box.ShieldInformationBarrierSegmentMember {
        try await self.contract.shieldInformationBarrierSegmentMembers.get(shieldInformationBarrierSegmentMemberId: self.shieldInformationBarrierSegmentMemberId)
    }

    public func delete() async throws(Box.Failure) {
        try await self.contract.shieldInformationBarrierSegmentMembers.delete(shieldInformationBarrierSegmentMemberId: self.shieldInformationBarrierSegmentMemberId)
    }
}
