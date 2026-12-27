import Box_Contracts_1
public import Box_Types

extension Box.Path {
    public struct Authorize: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var authorize: Box.Path.Authorize { .init(contract: contract) }
}

extension Box.Path.Authorize {
    public func get(clientId: String, redirectUri: String? = nil, state: String? = nil, scope: String? = nil) async throws(Box.Failure) -> String {
        try await self.contract.authorize.get(BoxContracts1.Authorize.Request.GetQuery(clientId: clientId, redirectUri: redirectUri, state: state, scope: scope))
    }
}
