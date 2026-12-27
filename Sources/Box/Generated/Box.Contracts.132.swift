import Box_Contracts_2
public import Box_Types

extension Box.Path.Group {
    public struct Collaborations: Sendable {
        package let contract: BoxContracts.API
        package let groupId: String
    }
}

extension Box.Path.Group {
    public var collaborations: Box.Path.Group.Collaborations { .init(contract: contract, groupId: groupId) }
}

extension Box.Path.Group.Collaborations {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Box.Failure) -> Box.CollaborationsOffsetPaginated {
        try await self.contract.groups.collaborations.list(groupId: self.groupId, BoxContracts2.Groups.Collaborations.Request.ListQuery(limit: limit, offset: offset))
    }
}
