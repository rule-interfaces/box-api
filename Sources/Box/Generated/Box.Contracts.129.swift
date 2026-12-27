import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct Invite: Sendable {
        package let contract: BoxContracts.API
        package let inviteId: String
    }
}

extension Box.Path {
    public func invite(_ inviteId: String) -> Box.Path.Invite { .init(contract: contract, inviteId: inviteId) }
}

extension Box.Path.Invite {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.Invite {
        try await self.contract.invites.get(inviteId: self.inviteId, BoxContracts2.Invites.Request.GetQuery(fields: fields))
    }
}
