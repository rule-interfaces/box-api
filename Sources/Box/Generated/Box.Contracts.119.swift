public import Box_Contracts_1
public import Box_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Box.Path {
    public struct Collaboration: Sendable {
        package let contract: BoxContracts.API
        package let collaborationId: String
    }
}

extension Box.Path {
    public func collaboration(_ collaborationId: String) -> Box.Path.Collaboration { .init(contract: contract, collaborationId: collaborationId) }
}

extension Box.Path.Collaboration {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.Collaboration {
        try await self.contract.collaborations.get(collaborationId: self.collaborationId, BoxContracts1.Collaborations.Request.GetQuery(fields: fields))
    }

    public func update(
        role: BoxContracts1.Collaborations.Request.Update.Role? = nil,
        status: BoxContracts1.Collaborations.Request.Update.Status? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        canViewPath: Bool? = nil
    ) async throws(Box.Failure) -> Box.Collaboration? {
        try await self.contract.collaborations.update(
            collaborationId: self.collaborationId,
            BoxContracts1.Collaborations.Request.Update(role: role, status: status, expiresAt: expiresAt, canViewPath: canViewPath)
        ).body
    }

    public func delete() async throws(Box.Failure) { try await self.contract.collaborations.delete(collaborationId: self.collaborationId) }

    public func updateReply(
        role: BoxContracts1.Collaborations.Request.Update.Role? = nil,
        status: BoxContracts1.Collaborations.Request.Update.Status? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        canViewPath: Bool? = nil
    ) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.Collaboration?> {
        try await self.contract.collaborations.update(
            collaborationId: self.collaborationId,
            BoxContracts1.Collaborations.Request.Update(role: role, status: status, expiresAt: expiresAt, canViewPath: canViewPath)
        )
    }
}
