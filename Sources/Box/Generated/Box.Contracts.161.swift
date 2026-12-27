import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct CollaborationWhitelistExemptTarget: Sendable {
        package let contract: BoxContracts.API
        package let collaborationWhitelistExemptTargetId: String
    }
}

extension Box.Path {
    public func collaborationWhitelistExemptTarget(_ collaborationWhitelistExemptTargetId: String) -> Box.Path.CollaborationWhitelistExemptTarget {
        .init(contract: contract, collaborationWhitelistExemptTargetId: collaborationWhitelistExemptTargetId)
    }
}

extension Box.Path.CollaborationWhitelistExemptTarget {
    public func get() async throws(Box.Failure) -> Box.CollaborationAllowlistExemptTarget {
        try await self.contract.collaborationWhitelistExemptTargets.get(collaborationWhitelistExemptTargetId: self.collaborationWhitelistExemptTargetId)
    }

    public func delete() async throws(Box.Failure) {
        try await self.contract.collaborationWhitelistExemptTargets.delete(collaborationWhitelistExemptTargetId: self.collaborationWhitelistExemptTargetId)
    }
}
