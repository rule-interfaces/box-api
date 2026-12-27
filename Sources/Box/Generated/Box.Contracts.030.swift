public import Box_Types

extension Box.Path {
    public struct MetadataQueries: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var metadataQueries: Box.Path.MetadataQueries { .init(contract: contract) }
}
