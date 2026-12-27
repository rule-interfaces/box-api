public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct GroupMemberships: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var groupMemberships: Box.Path.GroupMemberships { .init(contract: contract) }
}

extension Box.Path.GroupMemberships {
    public func create(_ query: BoxContracts2.GroupMemberships.Request.CreateQuery, _ request: BoxContracts2.GroupMemberships.Request.Create) async throws(Box.Failure) -> Box.GroupMembership {
        try await self.contract.groupMemberships.create(query, request)
    }
}
