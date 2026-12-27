import Box_Contracts_2
public import Box_Types
public import Form

extension Box.Path.Collection {
    public struct Items: Sendable {
        package let contract: BoxContracts.API
        package let collectionId: String
    }
}

extension Box.Path.Collection {
    public var items: Box.Path.Collection.Items { .init(contract: contract, collectionId: collectionId) }
}

extension Box.Path.Collection.Items {
    public func list(fields: Box.Joined<String>? = nil, offset: Int64? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.ItemsOffsetPaginated {
        try await self.contract.collections.items.list(collectionId: self.collectionId, BoxContracts2.Collections.Items.Request.ListQuery(fields: fields, offset: offset, limit: limit))
    }
}
