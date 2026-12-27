public import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct LegalHoldPolicyAssignments: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var legalHoldPolicyAssignments: Box.Path.LegalHoldPolicyAssignments { .init(contract: contract) }
}

extension Box.Path.LegalHoldPolicyAssignments {
    public func get(
        policyId: String,
        assignToType: BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery.AssignToType? = nil,
        assignToId: String? = nil,
        marker: String? = nil,
        limit: Int64? = nil,
        fields: Box.Joined<String>? = nil
    ) async throws(Box.Failure) -> Box.LegalHoldPolicyAssignments {
        try await self.contract.legalHoldPolicyAssignments.get(
            BoxContracts2.LegalHoldPolicyAssignments.Request.GetQuery(policyId: policyId, assignToType: assignToType, assignToId: assignToId, marker: marker, limit: limit, fields: fields)
        )
    }

    public func create(
        policyId: String,
        assignTo: BoxContracts2.LegalHoldPolicyAssignments.Request.Create.AssignTo,
        filterFields: [Box.LegalHoldPolicyAssignmentFilterField]? = nil
    ) async throws(Box.Failure) -> Box.LegalHoldPolicyAssignment {
        try await self.contract.legalHoldPolicyAssignments.create(BoxContracts2.LegalHoldPolicyAssignments.Request.Create(policyId: policyId, assignTo: assignTo, filterFields: filterFields))
    }
}
