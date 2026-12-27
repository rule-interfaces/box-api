public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Enterprise {
    public struct DevicePinners: Sendable {
        package let contract: BoxContracts.API
        package let enterpriseId: String
    }
}

extension Box.Path.Enterprise {
    public var devicePinners: Box.Path.Enterprise.DevicePinners { .init(contract: contract, enterpriseId: enterpriseId) }
}

extension Box.Path.Enterprise.DevicePinners {
    public func get(marker: String? = nil, limit: Int64? = nil, direction: BoxContracts2.Enterprises.DevicePinners.Request.GetQuery.Direction? = nil) async throws(Box.Failure) -> Box.DevicePinners {
        try await self.contract.enterprises.devicePinners.get(
            enterpriseId: self.enterpriseId,
            BoxContracts2.Enterprises.DevicePinners.Request.GetQuery(marker: marker, limit: limit, direction: direction)
        )
    }
}
