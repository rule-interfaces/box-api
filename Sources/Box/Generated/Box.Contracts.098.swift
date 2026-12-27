public import Box_Types

extension Box.Path.File.Metadata {
    public struct Global: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File.Metadata {
    public var global: Box.Path.File.Metadata.Global { .init(contract: contract, fileId: fileId) }
}
