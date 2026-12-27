public import Box_Contracts_1
public import Box_Types

extension Box.Path {
    public struct SharedItems: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var sharedItems: Box.Path.SharedItems { .init(contract: contract) }
}

extension Box.Path.SharedItems {
    public func get(_ query: BoxContracts1.SharedItems.Request.GetQuery, _ headers: BoxContracts1.SharedItems.Request.GetHeaders) async throws(Box.Failure) -> BoxContracts1.SharedItems.Reply.Get {
        try await self.contract.sharedItems.get(query, headers)
    }
}
