public import Box_Contracts_1
public import Form

extension Box.Path.Folder {
    public struct Items: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
    }
}

extension Box.Path.Folder {
    public var items: Box.Path.Folder.Items { .init(contract: contract, folderId: folderId) }
}

extension Box.Path.Folder.Items {
    public func list(
        fields: Box.Joined<String>? = nil,
        usemarker: Bool? = nil,
        marker: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        sort: BoxContracts1.Folders.Items.Request.ListQuery.Sort? = nil,
        direction: BoxContracts1.Folders.Items.Request.ListQuery.Direction? = nil,
        boxapi: String? = nil
    ) async throws(Box.Failure) -> Box.Items {
        try await self.contract.folders.items.list(
            folderId: self.folderId,
            BoxContracts1.Folders.Items.Request.ListQuery(fields: fields, usemarker: usemarker, marker: marker, offset: offset, limit: limit, sort: sort, direction: direction),
            BoxContracts1.Folders.Items.Request.ListHeaders(boxapi: boxapi)
        )
    }
}
