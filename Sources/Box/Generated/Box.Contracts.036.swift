public import Box_Contracts_2
public import Form

extension Box.Path {
    public struct Groups: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var groups: Box.Path.Groups { .init(contract: contract) }
}

extension Box.Path.Groups {
    public func list(filterTerm: String? = nil, fields: Box.Joined<String>? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Box.Failure) -> Box.Groups {
        try await self.contract.groups.list(BoxContracts2.Groups.Request.ListQuery(filterTerm: filterTerm, fields: fields, limit: limit, offset: offset))
    }

    public func create(
        name: String,
        fields: Box.Joined<String>? = nil,
        provenance: String? = nil,
        externalSyncIdentifier: String? = nil,
        description: String? = nil,
        invitabilityLevel: BoxContracts2.Groups.Request.Create.InvitabilityLevel? = nil,
        memberViewabilityLevel: BoxContracts2.Groups.Request.Create.MemberViewabilityLevel? = nil
    ) async throws(Box.Failure) -> Box.GroupFull {
        try await self.contract.groups.create(
            BoxContracts2.Groups.Request.CreateQuery(fields: fields),
            BoxContracts2.Groups.Request.Create(
                name: name,
                provenance: provenance,
                externalSyncIdentifier: externalSyncIdentifier,
                description: description,
                invitabilityLevel: invitabilityLevel,
                memberViewabilityLevel: memberViewabilityLevel
            )
        )
    }
}
