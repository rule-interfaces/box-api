import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct LegalHoldPolicy: Sendable {
        package let contract: BoxContracts.API
        package let legalHoldPolicyId: String
    }
}

extension Box.Path {
    public func legalHoldPolicy(_ legalHoldPolicyId: String) -> Box.Path.LegalHoldPolicy { .init(contract: contract, legalHoldPolicyId: legalHoldPolicyId) }
}

extension Box.Path.LegalHoldPolicy {
    public func get() async throws(Box.Failure) -> Box.LegalHoldPolicy { try await self.contract.legalHoldPolicies.get(legalHoldPolicyId: self.legalHoldPolicyId) }

    public func update(policyName: String? = nil, description: String? = nil, releaseNotes: String? = nil) async throws(Box.Failure) -> Box.LegalHoldPolicy {
        try await self.contract.legalHoldPolicies.update(
            legalHoldPolicyId: self.legalHoldPolicyId,
            BoxContracts2.LegalHoldPolicies.Request.Update(policyName: policyName, description: description, releaseNotes: releaseNotes)
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.legalHoldPolicies.delete(legalHoldPolicyId: self.legalHoldPolicyId) }
}
