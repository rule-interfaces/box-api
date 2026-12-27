import Box_Contracts_1
public import Box_Types

extension Box.Path.User {
    public struct EmailAlias: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
        package let emailAliasId: String
    }
}

extension Box.Path.User {
    public func emailAlias(_ emailAliasId: String) -> Box.Path.User.EmailAlias { .init(contract: contract, userId: userId, emailAliasId: emailAliasId) }
}

extension Box.Path.User.EmailAlias {
    public func delete() async throws(Box.Failure) { try await self.contract.users.emailAliases.delete(userId: self.userId, emailAliasId: self.emailAliasId) }
}
