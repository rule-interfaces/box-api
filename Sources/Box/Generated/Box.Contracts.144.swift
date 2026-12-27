import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct LegalHoldPolicyAssignment: Sendable {
        package let contract: BoxContracts.API
        package let legalHoldPolicyAssignmentId: String
    }
}

extension Box.Path {
    public func legalHoldPolicyAssignment(_ legalHoldPolicyAssignmentId: String) -> Box.Path.LegalHoldPolicyAssignment {
        .init(contract: contract, legalHoldPolicyAssignmentId: legalHoldPolicyAssignmentId)
    }
}

extension Box.Path.LegalHoldPolicyAssignment {
    public func get() async throws(Box.Failure) -> Box.LegalHoldPolicyAssignment {
        try await self.contract.legalHoldPolicyAssignments.get(legalHoldPolicyAssignmentId: self.legalHoldPolicyAssignmentId)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.legalHoldPolicyAssignments.delete(legalHoldPolicyAssignmentId: self.legalHoldPolicyAssignmentId) }
}
