import Box_Contracts_1
public import Box_Types

extension Box.Path.Oauth2 {
    public struct Revoke: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Oauth2 {
    public var revoke: Box.Path.Oauth2.Revoke { .init(contract: contract) }
}

extension Box.Path.Oauth2.Revoke {
    public func create(clientId: String? = nil, clientSecret: String? = nil, token: String? = nil) async throws(Box.Failure) {
        try await self.contract.oauth2.revoke.create(BoxContracts1.Oauth2.Revoke.Request.Create(clientId: clientId, clientSecret: clientSecret, token: token))
    }
}
