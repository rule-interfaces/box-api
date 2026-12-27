import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct FileVersionLegalHolds: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var fileVersionLegalHolds: Box.Path.FileVersionLegalHolds { .init(contract: contract) }
}

extension Box.Path.FileVersionLegalHolds {
    public func get(policyId: String, marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.FileVersionLegalHolds {
        try await self.contract.fileVersionLegalHolds.get(BoxContracts2.FileVersionLegalHolds.Request.GetQuery(policyId: policyId, marker: marker, limit: limit))
    }
}
