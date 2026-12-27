import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct FileVersionLegalHold: Sendable {
        package let contract: BoxContracts.API
        package let fileVersionLegalHoldId: String
    }
}

extension Box.Path {
    public func fileVersionLegalHold(_ fileVersionLegalHoldId: String) -> Box.Path.FileVersionLegalHold { .init(contract: contract, fileVersionLegalHoldId: fileVersionLegalHoldId) }
}

extension Box.Path.FileVersionLegalHold {
    public func get() async throws(Box.Failure) -> Box.FileVersionLegalHold { try await self.contract.fileVersionLegalHolds.get(fileVersionLegalHoldId: self.fileVersionLegalHoldId) }
}
