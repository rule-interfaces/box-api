public import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import JSON

extension Box.Path.File {
    public struct Template: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
        package let scope: String
        package let templateKey: String
    }
}

extension Box.Path.File {
    public func template(_ scope: String, _ templateKey: String) -> Box.Path.File.Template { .init(contract: contract, fileId: fileId, scope: scope, templateKey: templateKey) }
}

extension Box.Path.File.Template {
    public func get(view: String? = nil) async throws(Box.Failure) -> Box.MetadataFull {
        try await self.contract.files.metadata.get(fileId: self.fileId, scope: self.scope, templateKey: self.templateKey, BoxContracts1.Files.Metadata.Request.GetFileIdScopeQuery(view: view))
    }

    public func create(_ request: [String: JSON]) async throws(Box.Failure) -> Box.MetadataFull {
        try await self.contract.files.metadata.create(fileId: self.fileId, scope: self.scope, templateKey: self.templateKey, request)
    }

    public func update(_ request: [BoxContracts1.Files.Metadata.Request.UpdateBody]) async throws(Box.Failure) -> Box.MetadataFull {
        try await self.contract.files.metadata.update(fileId: self.fileId, scope: self.scope, templateKey: self.templateKey, request)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.files.metadata.delete(fileId: self.fileId, scope: self.scope, templateKey: self.templateKey) }
}
