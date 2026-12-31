public import Box_Contracts_1
public import Form
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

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
        file: HTTP.Body.Multipart.File,
        attributes: Box.Encoded<BoxContracts1.Files.Content.Request.Upload.Values.Attributes>,
        fields: Box.Joined<String>? = nil,
        contentMd5: String? = nil
    ) async throws(Box.Failure) -> Box.Files {
        try await self.contract.files.content.upload(
            BoxContracts1.Files.Content.Request.UploadQuery(fields: fields),
            BoxContracts1.Files.Content.Request.UploadHeaders(contentMd5: contentMd5),
            BoxContracts1.Files.Content.Request.Upload(file: file, attributes: attributes)
        )
    }

    public func options(name: String? = nil, size: Int32? = nil, parent: BoxContracts1.Files.Content.Request.Options.Parent? = nil) async throws(Box.Failure) -> Box.UploadUrl {
        try await self.contract.files.content.options(BoxContracts1.Files.Content.Request.Options(name: name, size: size, parent: parent))
    }
}
