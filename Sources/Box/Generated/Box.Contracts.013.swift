public import Box_Types

extension Box.Path {
    public struct Oauth2: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var oauth2: Box.Path.Oauth2 { .init(contract: contract) }
}
