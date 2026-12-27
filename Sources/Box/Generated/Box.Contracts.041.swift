public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct Invites: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var invites: Box.Path.Invites { .init(contract: contract) }
}

extension Box.Path.Invites {
    public func create(_ query: BoxContracts2.Invites.Request.CreateQuery, _ request: BoxContracts2.Invites.Request.Create) async throws(Box.Failure) -> Box.Invite {
        try await self.contract.invites.create(query, request)
    }
}
