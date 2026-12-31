public import Box_Contracts_1
public import Byte
public import HTTP
public import HTTP_Router_Reply

extension Box.Path.Files {
    public struct UploadSession: Sendable {
        package let contract: BoxContracts.API
        package let uploadSessionId: String
    }
}

extension Box.Path.Files {
    public func uploadSession(_ uploadSessionId: String) -> Box.Path.Files.UploadSession { .init(contract: contract, uploadSessionId: uploadSessionId) }
}

extension Box.Path.Files.UploadSession {
    public func get() async throws(Box.Failure) -> Box.UploadSession { try await self.contract.files.uploadSessions.get(uploadSessionId: self.uploadSessionId) }

    public func uploadPart(_ headers: BoxContracts1.Files.UploadSessions.Request.UploadPartHeaders, _ request: [Byte]) async throws(Box.Failure) -> Box.UploadedPart {
        try await self.contract.files.uploadSessions.uploadPart(uploadSessionId: self.uploadSessionId, headers, request)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.files.uploadSessions.delete(uploadSessionId: self.uploadSessionId) }

    public func plan(parts: [Box.UploadPartPlan]) async throws(Box.Failure) -> Box.UploadSessionPlanResponse {
        try await self.contract.files.uploadSessions.plan(uploadSessionId: self.uploadSessionId, BoxContracts1.Files.UploadSessions.Request.Plan(parts: parts))
    }

    public func commit(parts: [Box.UploadPart], digest: String, ifMatch: String? = nil, ifNoneMatch: String? = nil) async throws(Box.Failure) -> BoxContracts1.Files.UploadSessions.Reply.CommitReply {
        try await self.contract.files.uploadSessions.commit(
            uploadSessionId: self.uploadSessionId,
            BoxContracts1.Files.UploadSessions.Request.CommitHeaders(digest: digest, ifMatch: ifMatch, ifNoneMatch: ifNoneMatch),
            BoxContracts1.Files.UploadSessions.Request.Commit(parts: parts)
        ).body
    }

    public func commitReply(
        parts: [Box.UploadPart],
        digest: String,
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil
    ) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts1.Files.UploadSessions.Reply.CommitHeaders, BoxContracts1.Files.UploadSessions.Reply.CommitReply> {
        try await self.contract.files.uploadSessions.commit(
            uploadSessionId: self.uploadSessionId,
            BoxContracts1.Files.UploadSessions.Request.CommitHeaders(digest: digest, ifMatch: ifMatch, ifNoneMatch: ifNoneMatch),
            BoxContracts1.Files.UploadSessions.Request.Commit(parts: parts)
        )
    }
}
