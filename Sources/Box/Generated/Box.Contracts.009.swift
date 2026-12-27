public import Box_Types

extension Box.Path.Folders {
    public struct Trash: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Folders {
    public var trash: Box.Path.Folders.Trash { .init(contract: contract) }
}
