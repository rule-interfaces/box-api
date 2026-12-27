public import Box_Contracts_1
public import Box_Types
public import Form

extension Box.Path {
    public struct User: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
    }
}

extension Box.Path {
    public func user(_ userId: String) -> Box.Path.User { .init(contract: contract, userId: userId) }
}

extension Box.Path.User {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.UserFull {
        try await self.contract.users.get(userId: self.userId, BoxContracts1.Users.Request.GetQuery(fields: fields))
    }

    public func update(_ query: BoxContracts1.Users.Request.UpdateQuery, _ request: BoxContracts1.Users.Request.Update) async throws(Box.Failure) -> Box.UserFull {
        try await self.contract.users.update(userId: self.userId, query, request)
    }

    public func delete(notify: Bool? = nil, force: Bool? = nil) async throws(Box.Failure) {
        try await self.contract.users.delete(userId: self.userId, BoxContracts1.Users.Request.DeleteQuery(notify: notify, force: force))
    }
}
