public import Box_Contracts_1
public import Form

extension Box.Path {
    public struct Comments: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var comments: Box.Path.Comments { .init(contract: contract) }
}

extension Box.Path.Comments {
    public func create(
        message: String,
        item: BoxContracts1.Comments.Request.Create.Item,
        fields: Box.Joined<String>? = nil,
        taggedMessage: String? = nil
    ) async throws(Box.Failure) -> Box.CommentFull {
        try await self.contract.comments.create(
            BoxContracts1.Comments.Request.CreateQuery(fields: fields),
            BoxContracts1.Comments.Request.Create(message: message, item: item, taggedMessage: taggedMessage)
        )
    }
}
