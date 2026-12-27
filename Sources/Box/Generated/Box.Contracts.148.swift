import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct FileVersionRetention: Sendable {
        package let contract: BoxContracts.API
        package let fileVersionRetentionId: String
    }
}

extension Box.Path {
    public func fileVersionRetention(_ fileVersionRetentionId: String) -> Box.Path.FileVersionRetention { .init(contract: contract, fileVersionRetentionId: fileVersionRetentionId) }
}

extension Box.Path.FileVersionRetention {
    public func get() async throws(Box.Failure) -> Box.FileVersionRetention { try await self.contract.fileVersionRetentions.get(fileVersionRetentionId: self.fileVersionRetentionId) }
}
