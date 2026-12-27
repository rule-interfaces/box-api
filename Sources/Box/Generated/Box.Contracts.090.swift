public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.File.Versions {
    public struct Current: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File.Versions {
    public var current: Box.Path.File.Versions.Current { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Versions.Current {
    public func create(
        _ query: BoxContracts1.Files.Versions.Current.Request.CreateQuery,
        _ request: BoxContracts1.Files.Versions.Current.Request.Create
    ) async throws(Box.Failure) -> Box.FileVersionFull {
        try await self.contract.files.versions.current.create(fileId: self.fileId, query, request)
    }
}
