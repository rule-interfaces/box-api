import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Group {
    public struct Memberships: Sendable {
        package let contract: BoxContracts.API
        package let groupId: String
    }
}

extension Box.Path.Group {
    public var memberships: Box.Path.Group.Memberships { .init(contract: contract, groupId: groupId) }
}

extension Box.Path.Group.Memberships {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Box.Failure) -> Box.GroupMemberships {
        try await self.contract.groups.memberships.list(groupId: self.groupId, BoxContracts2.Groups.Memberships.Request.ListQuery(limit: limit, offset: offset))
    }
}
