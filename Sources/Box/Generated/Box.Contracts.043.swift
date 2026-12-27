import Box_Contracts_2
public import Box_Types
public import Form

extension Box.Path {
    public struct RecentItems: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var recentItems: Box.Path.RecentItems { .init(contract: contract) }
}

extension Box.Path.RecentItems {
    public func get(fields: Box.Joined<String>? = nil, limit: Int64? = nil, marker: String? = nil) async throws(Box.Failure) -> Box.RecentItems {
        try await self.contract.recentItems.get(BoxContracts2.RecentItems.Request.GetQuery(fields: fields, limit: limit, marker: marker))
    }
}
