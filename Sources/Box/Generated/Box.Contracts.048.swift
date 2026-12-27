public import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct FileVersionRetentions: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var fileVersionRetentions: Box.Path.FileVersionRetentions { .init(contract: contract) }
}

extension Box.Path.FileVersionRetentions {
    public func get(
        fileId: String? = nil,
        fileVersionId: String? = nil,
        policyId: String? = nil,
        dispositionAction: BoxContracts2.FileVersionRetentions.Request.GetQuery.DispositionAction? = nil,
        dispositionBefore: String? = nil,
        dispositionAfter: String? = nil,
        limit: Int64? = nil,
        marker: String? = nil
    ) async throws(Box.Failure) -> Box.FileVersionRetentions {
        try await self.contract.fileVersionRetentions.get(
            BoxContracts2.FileVersionRetentions.Request.GetQuery(
                fileId: fileId,
                fileVersionId: fileVersionId,
                policyId: policyId,
                dispositionAction: dispositionAction,
                dispositionBefore: dispositionBefore,
                dispositionAfter: dispositionAfter,
                limit: limit,
                marker: marker
            )
        )
    }
}
