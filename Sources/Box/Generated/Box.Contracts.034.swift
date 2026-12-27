import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.Users {
    public struct TerminateSessions: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Users {
    public var terminateSessions: Box.Path.Users.TerminateSessions { .init(contract: contract) }
}

extension Box.Path.Users.TerminateSessions {
    public func create(userIds: [String], userLogins: [String]) async throws(Box.Failure) -> Box.SessionTerminationMessage {
        try await self.contract.users.terminateSessions.create(BoxContracts1.Users.TerminateSessions.Request.Create(userIds: userIds, userLogins: userLogins))
    }
}
