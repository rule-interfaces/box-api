import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.File {
    public struct Metadata: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File {
    public var metadata: Box.Path.File.Metadata { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Metadata {
    public func get(view: String? = nil) async throws(Box.Failure) -> Box.Metadatas {
        try await self.contract.files.metadata.get(fileId: self.fileId, BoxContracts1.Files.Metadata.Request.GetFileIdQuery(view: view))
    }
}
