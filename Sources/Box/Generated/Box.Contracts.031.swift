public import Box_Contracts_1
public import Form

extension Box.Path {
    public struct SharedItems: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var sharedItems: Box.Path.SharedItems { .init(contract: contract) }
}

extension Box.Path.SharedItems {
    public func get(boxapi: String, fields: Box.Joined<String>? = nil, ifNoneMatch: String? = nil) async throws(Box.Failure) -> BoxContracts1.SharedItems.Reply.Get {
        try await self.contract.sharedItems.get(BoxContracts1.SharedItems.Request.GetQuery(fields: fields), BoxContracts1.SharedItems.Request.GetHeaders(boxapi: boxapi, ifNoneMatch: ifNoneMatch))
    }
}
