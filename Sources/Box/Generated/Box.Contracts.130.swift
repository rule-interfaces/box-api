public import Box_Contracts_2
public import Form

extension Box.Path {
    public struct Group: Sendable {
        package let contract: BoxContracts.API
        package let groupId: String
    }
}

extension Box.Path {
    public func group(_ groupId: String) -> Box.Path.Group { .init(contract: contract, groupId: groupId) }
}

extension Box.Path.Group {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.GroupFull {
        try await self.contract.groups.get(groupId: self.groupId, BoxContracts2.Groups.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: Box.Joined<String>? = nil,
        name: String? = nil,
        provenance: String? = nil,
        externalSyncIdentifier: String? = nil,
        description: String? = nil,
        invitabilityLevel: BoxContracts2.Groups.Request.Update.InvitabilityLevel? = nil,
        memberViewabilityLevel: BoxContracts2.Groups.Request.Update.MemberViewabilityLevel? = nil
    ) async throws(Box.Failure) -> Box.GroupFull {
        try await self.contract.groups.update(
            groupId: self.groupId,
            BoxContracts2.Groups.Request.UpdateQuery(fields: fields),
            BoxContracts2.Groups.Request.Update(
                name: name,
                provenance: provenance,
                externalSyncIdentifier: externalSyncIdentifier,
                description: description,
                invitabilityLevel: invitabilityLevel,
                memberViewabilityLevel: memberViewabilityLevel
            )
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.groups.delete(groupId: self.groupId) }
}
