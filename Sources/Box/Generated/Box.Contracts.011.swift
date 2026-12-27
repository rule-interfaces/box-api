public import Box_Contracts_1
public import Box_Types

extension Box.Path {
    public struct WebLinks: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var webLinks: Box.Path.WebLinks { .init(contract: contract) }
}

extension Box.Path.WebLinks {
    public func create(url: String, parent: BoxContracts1.WebLinks.Request.Create.Parent, name: String? = nil, description: String? = nil) async throws(Box.Failure) -> Box.WebLink {
        try await self.contract.webLinks.create(BoxContracts1.WebLinks.Request.Create(url: url, parent: parent, name: name, description: description))
    }
}
