public import Box_Contracts_1
public import Form

extension Box.Path {
    public struct WebLink: Sendable {
        package let contract: BoxContracts.API
        package let webLinkId: String
    }
}

extension Box.Path {
    public func webLink(_ webLinkId: String) -> Box.Path.WebLink { .init(contract: contract, webLinkId: webLinkId) }
}

extension Box.Path.WebLink {
    public func getSharedLink() async throws(Box.Failure) -> Box.WebLink { try await self.contract.webLinks.getSharedLink(webLinkId: self.webLinkId) }

    public func updateSharedLink(sharedLink: BoxContracts1.WebLinks.Request.UpdateSharedLink.SharedLink? = nil) async throws(Box.Failure) -> Box.WebLink {
        try await self.contract.webLinks.updateSharedLink(webLinkId: self.webLinkId, BoxContracts1.WebLinks.Request.UpdateSharedLink(sharedLink: sharedLink))
    }

    public func get(boxapi: String? = nil) async throws(Box.Failure) -> Box.WebLink {
        try await self.contract.webLinks.get(webLinkId: self.webLinkId, BoxContracts1.WebLinks.Request.GetHeaders(boxapi: boxapi))
    }

    public func restore(fields: Box.Joined<String>? = nil, name: String? = nil, parent: BoxContracts1.WebLinks.Request.Restore.Parent? = nil) async throws(Box.Failure) -> Box.TrashWebLinkRestored {
        try await self.contract.webLinks.restore(
            webLinkId: self.webLinkId,
            BoxContracts1.WebLinks.Request.RestoreQuery(fields: fields),
            BoxContracts1.WebLinks.Request.Restore(name: name, parent: parent)
        )
    }

    public func update(
        url: String? = nil,
        parent: BoxContracts1.WebLinks.Request.Update.Parent? = nil,
        name: String? = nil,
        description: String? = nil,
        sharedLink: BoxContracts1.WebLinks.Request.Update.SharedLink? = nil
    ) async throws(Box.Failure) -> Box.WebLink {
        try await self.contract.webLinks.update(
            webLinkId: self.webLinkId,
            BoxContracts1.WebLinks.Request.Update(url: url, parent: parent, name: name, description: description, sharedLink: sharedLink)
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.webLinks.delete(webLinkId: self.webLinkId) }
}
