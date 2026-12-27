import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.LegalHoldPolicyAssignment {
    public struct FileVersionsOnHold: Sendable {
        package let contract: BoxContracts.API
        package let legalHoldPolicyAssignmentId: String
    }
}

extension Box.Path.LegalHoldPolicyAssignment {
    public var fileVersionsOnHold: Box.Path.LegalHoldPolicyAssignment.FileVersionsOnHold { .init(contract: contract, legalHoldPolicyAssignmentId: legalHoldPolicyAssignmentId) }
}

extension Box.Path.LegalHoldPolicyAssignment.FileVersionsOnHold {
    public func get(marker: String? = nil, limit: Int64? = nil, fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.FileVersionsOnHold {
        try await self.contract.legalHoldPolicyAssignments.fileVersionsOnHold.get(
            legalHoldPolicyAssignmentId: self.legalHoldPolicyAssignmentId,
            BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold.Request.GetQuery(marker: marker, limit: limit, fields: fields)
        )
    }
}
