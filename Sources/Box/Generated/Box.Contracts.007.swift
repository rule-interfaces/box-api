import Box_Contracts_1
public import Box_Types

extension Box.Path.Files.UploadSession {
    public struct Parts: Sendable {
        package let contract: BoxContracts.API
        package let uploadSessionId: String
    }
}

extension Box.Path.Files.UploadSession {
    public var parts: Box.Path.Files.UploadSession.Parts { .init(contract: contract, uploadSessionId: uploadSessionId) }
}

extension Box.Path.Files.UploadSession.Parts {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.UploadParts {
        try await self.contract.files.uploadSessions.parts.list(uploadSessionId: self.uploadSessionId, BoxContracts1.Files.UploadSessions.Parts.Request.ListQuery(offset: offset, limit: limit))
    }
}
