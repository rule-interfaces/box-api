public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.Files {
    public struct Content: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Files {
    public var content: Box.Path.Files.Content { .init(contract: contract) }
}

extension Box.Path.Files.Content {
    public func upload(
        _ query: BoxContracts1.Files.Content.Request.UploadQuery,
        _ headers: BoxContracts1.Files.Content.Request.UploadHeaders,
        _ request: BoxContracts1.Files.Content.Request.Upload
    ) async throws(Box.Failure) -> Box.Files {
        try await self.contract.files.content.upload(query, headers, request)
    }

    public func options(name: String? = nil, size: Int32? = nil, parent: BoxContracts1.Files.Content.Request.Options.Parent? = nil) async throws(Box.Failure) -> Box.UploadUrl {
        try await self.contract.files.content.options(BoxContracts1.Files.Content.Request.Options(name: name, size: size, parent: parent))
    }
}
