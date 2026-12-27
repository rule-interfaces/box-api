import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct ShieldInformationBarrierReport: Sendable {
        package let contract: BoxContracts.API
        package let shieldInformationBarrierReportId: String
    }
}

extension Box.Path {
    public func shieldInformationBarrierReport(_ shieldInformationBarrierReportId: String) -> Box.Path.ShieldInformationBarrierReport {
        .init(contract: contract, shieldInformationBarrierReportId: shieldInformationBarrierReportId)
    }
}

extension Box.Path.ShieldInformationBarrierReport {
    public func get() async throws(Box.Failure) -> Box.ShieldInformationBarrierReport {
        try await self.contract.shieldInformationBarrierReports.get(shieldInformationBarrierReportId: self.shieldInformationBarrierReportId)
    }
}
