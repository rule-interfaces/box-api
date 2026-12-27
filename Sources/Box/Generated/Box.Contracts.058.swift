import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct ShieldInformationBarrierReports: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var shieldInformationBarrierReports: Box.Path.ShieldInformationBarrierReports { .init(contract: contract) }
}

extension Box.Path.ShieldInformationBarrierReports {
    public func get(shieldInformationBarrierId: String, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarrierReports {
        try await self.contract.shieldInformationBarrierReports.get(
            BoxContracts2.ShieldInformationBarrierReports.Request.GetQuery(shieldInformationBarrierId: shieldInformationBarrierId, marker: marker, limit: limit)
        )
    }

    public func create(shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil) async throws(Box.Failure) -> Box.ShieldInformationBarrierReport {
        try await self.contract.shieldInformationBarrierReports.create(BoxContracts2.ShieldInformationBarrierReports.Request.Create(shieldInformationBarrier: shieldInformationBarrier))
    }
}
