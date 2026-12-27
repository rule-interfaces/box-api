public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct RetentionPolicyAssignments: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var retentionPolicyAssignments: Box.Path.RetentionPolicyAssignments { .init(contract: contract) }
}

extension Box.Path.RetentionPolicyAssignments {
    public func create(
        policyId: String,
        assignTo: BoxContracts2.RetentionPolicyAssignments.Request.Create.AssignTo,
        filterFields: [BoxContracts2.RetentionPolicyAssignments.Request.Create.FilterFields]? = nil,
        startDateField: String? = nil
    ) async throws(Box.Failure) -> Box.RetentionPolicyAssignment {
        try await self.contract.retentionPolicyAssignments.create(
            BoxContracts2.RetentionPolicyAssignments.Request.Create(policyId: policyId, assignTo: assignTo, filterFields: filterFields, startDateField: startDateField)
        )
    }
}
