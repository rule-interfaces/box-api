public import Box_Contracts_2
public import Form

extension Box.Path {
    public struct GroupMemberships: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var groupMemberships: Box.Path.GroupMemberships { .init(contract: contract) }
}

extension Box.Path.GroupMemberships {
    public func create(
        user: BoxContracts2.GroupMemberships.Request.Create.User,
        group: BoxContracts2.GroupMemberships.Request.Create.Group,
        fields: Box.Joined<String>? = nil,
        role: BoxContracts2.GroupMemberships.Request.Create.Role? = nil,
        configurablePermissions: [String: Bool]? = nil
    ) async throws(Box.Failure) -> Box.GroupMembership {
        try await self.contract.groupMemberships.create(
            BoxContracts2.GroupMemberships.Request.CreateQuery(fields: fields),
            BoxContracts2.GroupMemberships.Request.Create(user: user, group: group, role: role, configurablePermissions: configurablePermissions)
        )
    }
}
