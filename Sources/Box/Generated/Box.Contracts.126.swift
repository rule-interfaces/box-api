import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.User {
    public struct Memberships: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
    }
}

extension Box.Path.User {
    public var memberships: Box.Path.User.Memberships { .init(contract: contract, userId: userId) }
}

extension Box.Path.User.Memberships {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Box.Failure) -> Box.GroupMemberships {
        try await self.contract.users.memberships.list(userId: self.userId, BoxContracts1.Users.Memberships.Request.ListQuery(limit: limit, offset: offset))
    }
}
