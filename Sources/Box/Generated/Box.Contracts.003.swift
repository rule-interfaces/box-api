public import Box_Types

extension Box.Path {
    public struct Files: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var files: Box.Path.Files { .init(contract: contract) }
}
