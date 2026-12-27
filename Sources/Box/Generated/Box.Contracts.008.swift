public import Box_Contracts_1
public import Box_Types

extension Box.Path {
    public struct Folders: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var folders: Box.Path.Folders { .init(contract: contract) }
}

extension Box.Path.Folders {
    public func create(_ query: BoxContracts1.Folders.Request.CreateQuery, _ request: BoxContracts1.Folders.Request.Create) async throws(Box.Failure) -> Box.FolderFull {
        try await self.contract.folders.create(query, request)
    }
}
