import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.LegalHoldPolicyAssignment {
    public struct FilesOnHold: Sendable {
        package let contract: BoxContracts.API
        package let legalHoldPolicyAssignmentId: String
    }
}

extension Box.Path.LegalHoldPolicyAssignment {
    public var filesOnHold: Box.Path.LegalHoldPolicyAssignment.FilesOnHold { .init(contract: contract, legalHoldPolicyAssignmentId: legalHoldPolicyAssignmentId) }
}

extension Box.Path.LegalHoldPolicyAssignment.FilesOnHold {
    public func get(marker: String? = nil, limit: Int64? = nil, fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.FilesOnHold {
        try await self.contract.legalHoldPolicyAssignments.filesOnHold.get(
            legalHoldPolicyAssignmentId: self.legalHoldPolicyAssignmentId,
            BoxContracts2.LegalHoldPolicyAssignments.FilesOnHold.Request.GetQuery(marker: marker, limit: limit, fields: fields)
        )
    }
}
