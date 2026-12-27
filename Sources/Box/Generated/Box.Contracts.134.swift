public import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct GroupMembership: Sendable {
        package let contract: BoxContracts.API
        package let groupMembershipId: String
    }
}

extension Box.Path {
    public func groupMembership(_ groupMembershipId: String) -> Box.Path.GroupMembership { .init(contract: contract, groupMembershipId: groupMembershipId) }
}

extension Box.Path.GroupMembership {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.GroupMembership {
        try await self.contract.groupMemberships.get(groupMembershipId: self.groupMembershipId, BoxContracts2.GroupMemberships.Request.GetQuery(fields: fields))
    }

    public func update(_ query: BoxContracts2.GroupMemberships.Request.UpdateQuery, _ request: BoxContracts2.GroupMemberships.Request.Update) async throws(Box.Failure) -> Box.GroupMembership {
        try await self.contract.groupMemberships.update(groupMembershipId: self.groupMembershipId, query, request)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.groupMemberships.delete(groupMembershipId: self.groupMembershipId) }
}
