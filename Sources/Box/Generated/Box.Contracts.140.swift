public import Box_Contracts_2
public import Box_Types
public import Form

extension Box.Path.RetentionPolicy {
    public struct Assignments: Sendable {
        package let contract: BoxContracts.API
        package let retentionPolicyId: String
    }
}

extension Box.Path.RetentionPolicy {
    public var assignments: Box.Path.RetentionPolicy.Assignments { .init(contract: contract, retentionPolicyId: retentionPolicyId) }
}

extension Box.Path.RetentionPolicy.Assignments {
    public func get(
        type: BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery.TypeValue? = nil,
        fields: Box.Joined<String>? = nil,
        marker: String? = nil,
        limit: Int64? = nil
    ) async throws(Box.Failure) -> Box.RetentionPolicyAssignments {
        try await self.contract.retentionPolicies.assignments.get(
            retentionPolicyId: self.retentionPolicyId,
            BoxContracts2.RetentionPolicies.Assignments.Request.GetQuery(type: type, fields: fields, marker: marker, limit: limit)
        )
    }
}
