import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct CollaborationWhitelistEntry: Sendable {
        package let contract: BoxContracts.API
        package let collaborationWhitelistEntryId: String
    }
}

extension Box.Path {
    public func collaborationWhitelistEntry(_ collaborationWhitelistEntryId: String) -> Box.Path.CollaborationWhitelistEntry {
        .init(contract: contract, collaborationWhitelistEntryId: collaborationWhitelistEntryId)
    }
}

extension Box.Path.CollaborationWhitelistEntry {
    public func get() async throws(Box.Failure) -> Box.CollaborationAllowlistEntry {
        try await self.contract.collaborationWhitelistEntries.get(collaborationWhitelistEntryId: self.collaborationWhitelistEntryId)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.collaborationWhitelistEntries.delete(collaborationWhitelistEntryId: self.collaborationWhitelistEntryId) }
}
