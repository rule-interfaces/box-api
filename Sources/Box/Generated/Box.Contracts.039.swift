import Box_Contracts_1
public import Box_Types
public import Form

extension Box.Path.Users {
    public struct Me: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Users {
    public var me: Box.Path.Users.Me { .init(contract: contract) }
}

extension Box.Path.Users.Me {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.UserFull { try await self.contract.users.me.get(BoxContracts1.Users.Me.Request.GetQuery(fields: fields)) }
}
