import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path.WebLink {
    public struct Trash: Sendable {
        package let contract: BoxContracts.API
        package let webLinkId: String
    }
}

extension Box.Path.WebLink {
    public var trash: Box.Path.WebLink.Trash { .init(contract: contract, webLinkId: webLinkId) }
}

extension Box.Path.WebLink.Trash {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.TrashWebLink {
        try await self.contract.webLinks.trash.get(webLinkId: self.webLinkId, BoxContracts1.WebLinks.Trash.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.webLinks.trash.delete(webLinkId: self.webLinkId) }
}
