public import Box_Types

extension Box.Path {
    public struct FileRequests: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var fileRequests: Box.Path.FileRequests { .init(contract: contract) }
}
