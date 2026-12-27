public import Box_Types

extension Box.Path.User {
    public struct Folders: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
    }
}

extension Box.Path.User {
    public var folders: Box.Path.User.Folders { .init(contract: contract, userId: userId) }
}
