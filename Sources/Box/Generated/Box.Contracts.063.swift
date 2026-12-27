public import Box_Types

extension Box.Path {
    public struct Enterprises: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var enterprises: Box.Path.Enterprises { .init(contract: contract) }
}
