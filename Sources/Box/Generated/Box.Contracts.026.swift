public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct Comments: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var comments: Box.Path.Comments { .init(contract: contract) }
}

extension Box.Path.Comments {
    public func create(_ query: BoxContracts1.Comments.Request.CreateQuery, _ request: BoxContracts1.Comments.Request.Create) async throws(Box.Failure) -> Box.CommentFull {
        try await self.contract.comments.create(query, request)
    }
}
