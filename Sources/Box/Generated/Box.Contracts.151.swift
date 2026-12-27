import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct ShieldInformationBarrierSegment: Sendable {
        package let contract: BoxContracts.API
        package let shieldInformationBarrierSegmentId: String
    }
}

extension Box.Path {
    public func shieldInformationBarrierSegment(_ shieldInformationBarrierSegmentId: String) -> Box.Path.ShieldInformationBarrierSegment {
        .init(contract: contract, shieldInformationBarrierSegmentId: shieldInformationBarrierSegmentId)
    }
}

extension Box.Path.ShieldInformationBarrierSegment {
    public func get() async throws(Box.Failure) -> Box.ShieldInformationBarrierSegment {
        try await self.contract.shieldInformationBarrierSegments.get(shieldInformationBarrierSegmentId: self.shieldInformationBarrierSegmentId)
    }

    public func update(name: String? = nil, description: String? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarrierSegment {
        try await self.contract.shieldInformationBarrierSegments.update(
            shieldInformationBarrierSegmentId: self.shieldInformationBarrierSegmentId,
            BoxContracts2.ShieldInformationBarrierSegments.Request.Update(name: name, description: description)
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.shieldInformationBarrierSegments.delete(shieldInformationBarrierSegmentId: self.shieldInformationBarrierSegmentId) }
}
