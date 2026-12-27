import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct DevicePinner: Sendable {
        package let contract: BoxContracts.API
        package let devicePinnerId: String
    }
}

extension Box.Path {
    public func devicePinner(_ devicePinnerId: String) -> Box.Path.DevicePinner { .init(contract: contract, devicePinnerId: devicePinnerId) }
}

extension Box.Path.DevicePinner {
    public func get() async throws(Box.Failure) -> Box.DevicePinner { try await self.contract.devicePinners.get(devicePinnerId: self.devicePinnerId) }

    public func delete() async throws(Box.Failure) { try await self.contract.devicePinners.delete(devicePinnerId: self.devicePinnerId) }
}
