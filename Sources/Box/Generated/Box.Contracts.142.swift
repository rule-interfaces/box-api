import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.RetentionPolicyAssignment {
    public struct FilesUnderRetention: Sendable {
        package let contract: BoxContracts.API
        package let retentionPolicyAssignmentId: String
    }
}

extension Box.Path.RetentionPolicyAssignment {
    public var filesUnderRetention: Box.Path.RetentionPolicyAssignment.FilesUnderRetention { .init(contract: contract, retentionPolicyAssignmentId: retentionPolicyAssignmentId) }
}

extension Box.Path.RetentionPolicyAssignment.FilesUnderRetention {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.FilesUnderRetention {
        try await self.contract.retentionPolicyAssignments.filesUnderRetention.get(
            retentionPolicyAssignmentId: self.retentionPolicyAssignmentId,
            BoxContracts2.RetentionPolicyAssignments.FilesUnderRetention.Request.GetQuery(marker: marker, limit: limit)
        )
    }
}
