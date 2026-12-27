public import Box_Contracts_1
public import Box_Types
public import Form

extension Box.Path.Folders.Trash {
    public struct Items: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Folders.Trash {
    public var items: Box.Path.Folders.Trash.Items { .init(contract: contract) }
}

extension Box.Path.Folders.Trash.Items {
    public func list(
        fields: Box.Joined<String>? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        usemarker: Bool? = nil,
        marker: String? = nil,
        direction: BoxContracts1.Folders.Trash.Items.Request.ListQuery.Direction? = nil,
        sort: BoxContracts1.Folders.Trash.Items.Request.ListQuery.Sort? = nil
    ) async throws(Box.Failure) -> Box.Items {
        try await self.contract.folders.trash.items.list(
            BoxContracts1.Folders.Trash.Items.Request.ListQuery(fields: fields, limit: limit, offset: offset, usemarker: usemarker, marker: marker, direction: direction, sort: sort)
        )
    }
}
