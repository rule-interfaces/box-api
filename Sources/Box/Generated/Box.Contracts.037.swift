import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Groups {
    public struct TerminateSessions: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Groups {
    public var terminateSessions: Box.Path.Groups.TerminateSessions { .init(contract: contract) }
}

extension Box.Path.Groups.TerminateSessions {
    public func create(groupIds: [String]) async throws(Box.Failure) -> Box.SessionTerminationMessage {
        try await self.contract.groups.terminateSessions.create(BoxContracts2.Groups.TerminateSessions.Request.Create(groupIds: groupIds))
    }
}
