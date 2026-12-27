public import Box_Types

extension Box.Path {
    public struct Ai: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var ai: Box.Path.Ai { .init(contract: contract) }
}
