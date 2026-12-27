public import Box_Contracts_1
public import Box_Types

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
    public func list(_ query: BoxContracts1.Folders.Items.Request.ListQuery, _ headers: BoxContracts1.Folders.Items.Request.ListHeaders) async throws(Box.Failure) -> Box.Items {
        try await self.contract.folders.items.list(folderId: self.folderId, query, headers)
    }
}
