import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.User {
    public struct EmailAliases: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
    }
}

extension Box.Path.User {
    public var emailAliases: Box.Path.User.EmailAliases { .init(contract: contract, userId: userId) }
}

extension Box.Path.User.EmailAliases {
    public func list() async throws(Box.Failure) -> Box.EmailAliases { try await self.contract.users.emailAliases.list(userId: self.userId) }

    public func create(email: String) async throws(Box.Failure) -> Box.EmailAlias {
        try await self.contract.users.emailAliases.create(userId: self.userId, BoxContracts1.Users.EmailAliases.Request.Create(email: email))
    }
}
