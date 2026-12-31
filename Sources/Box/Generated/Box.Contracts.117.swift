import Box_Contracts_1
public import Box_Types
public import Form

extension Box.Path {
    public struct Comment: Sendable {
        package let contract: BoxContracts.API
        package let commentId: String
    }
}

extension Box.Path {
    public func comment(_ commentId: String) -> Box.Path.Comment { .init(contract: contract, commentId: commentId) }
}

extension Box.Path.Comment {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.CommentFull {
        try await self.contract.comments.get(commentId: self.commentId, BoxContracts1.Comments.Request.GetQuery(fields: fields))
    }

    public func update(fields: Box.Joined<String>? = nil, message: String? = nil) async throws(Box.Failure) -> Box.CommentFull {
        try await self.contract.comments.update(commentId: self.commentId, BoxContracts1.Comments.Request.UpdateQuery(fields: fields), BoxContracts1.Comments.Request.Update(message: message))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.comments.delete(commentId: self.commentId) }
}
