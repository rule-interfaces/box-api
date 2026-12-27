public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct CollaborationWhitelistExemptTargets: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var collaborationWhitelistExemptTargets: Box.Path.CollaborationWhitelistExemptTargets { .init(contract: contract) }
}

extension Box.Path.CollaborationWhitelistExemptTargets {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.CollaborationAllowlistExemptTargets {
        try await self.contract.collaborationWhitelistExemptTargets.get(BoxContracts2.CollaborationWhitelistExemptTargets.Request.GetQuery(marker: marker, limit: limit))
    }

    public func create(user: BoxContracts2.CollaborationWhitelistExemptTargets.Request.Create.User) async throws(Box.Failure) -> Box.CollaborationAllowlistExemptTarget {
        try await self.contract.collaborationWhitelistExemptTargets.create(BoxContracts2.CollaborationWhitelistExemptTargets.Request.Create(user: user))
    }
}
