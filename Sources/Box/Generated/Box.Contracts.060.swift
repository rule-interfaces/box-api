public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct CollaborationWhitelistEntries: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var collaborationWhitelistEntries: Box.Path.CollaborationWhitelistEntries { .init(contract: contract) }
}

extension Box.Path.CollaborationWhitelistEntries {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.CollaborationAllowlistEntries {
        try await self.contract.collaborationWhitelistEntries.get(BoxContracts2.CollaborationWhitelistEntries.Request.GetQuery(marker: marker, limit: limit))
    }

    public func create(domain: String, direction: BoxContracts2.CollaborationWhitelistEntries.Request.Create.Direction) async throws(Box.Failure) -> Box.CollaborationAllowlistEntry {
        try await self.contract.collaborationWhitelistEntries.create(BoxContracts2.CollaborationWhitelistEntries.Request.Create(domain: domain, direction: direction))
    }
}
