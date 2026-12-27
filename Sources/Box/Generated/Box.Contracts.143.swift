import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.RetentionPolicyAssignment {
    public struct FileVersionsUnderRetention: Sendable {
        package let contract: BoxContracts.API
        package let retentionPolicyAssignmentId: String
    }
}

extension Box.Path.RetentionPolicyAssignment {
    public var fileVersionsUnderRetention: Box.Path.RetentionPolicyAssignment.FileVersionsUnderRetention { .init(contract: contract, retentionPolicyAssignmentId: retentionPolicyAssignmentId) }
}

extension Box.Path.RetentionPolicyAssignment.FileVersionsUnderRetention {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.FilesUnderRetention {
        try await self.contract.retentionPolicyAssignments.fileVersionsUnderRetention.get(
            retentionPolicyAssignmentId: self.retentionPolicyAssignmentId,
            BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention.Request.GetQuery(marker: marker, limit: limit)
        )
    }
}
