import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct RetentionPolicyAssignment: Sendable {
        package let contract: BoxContracts.API
        package let retentionPolicyAssignmentId: String
    }
}

extension Box.Path {
    public func retentionPolicyAssignment(_ retentionPolicyAssignmentId: String) -> Box.Path.RetentionPolicyAssignment {
        .init(contract: contract, retentionPolicyAssignmentId: retentionPolicyAssignmentId)
    }
}

extension Box.Path.RetentionPolicyAssignment {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.RetentionPolicyAssignment {
        try await self.contract.retentionPolicyAssignments.get(retentionPolicyAssignmentId: self.retentionPolicyAssignmentId, BoxContracts2.RetentionPolicyAssignments.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.retentionPolicyAssignments.delete(retentionPolicyAssignmentId: self.retentionPolicyAssignmentId) }
}
