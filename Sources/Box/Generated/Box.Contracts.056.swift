public import Box_Types

extension Box.Path {
    public struct DevicePinners: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var devicePinners: Box.Path.DevicePinners { .init(contract: contract) }
}
