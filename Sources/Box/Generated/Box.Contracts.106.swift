public import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import JSON

extension Box.Path.Folder {
    public struct Template: Sendable {
        package let contract: BoxContracts.API
        package let folderId: String
        package let scope: String
        package let templateKey: String
    }
}

extension Box.Path.Folder {
    public func template(_ scope: String, _ templateKey: String) -> Box.Path.Folder.Template { .init(contract: contract, folderId: folderId, scope: scope, templateKey: templateKey) }
}

extension Box.Path.Folder.Template {
    public func get() async throws(Box.Failure) -> Box.MetadataFull { try await self.contract.folders.metadata.get(folderId: self.folderId, scope: self.scope, templateKey: self.templateKey) }

    public func create(_ request: [String: JSON]) async throws(Box.Failure) -> Box.MetadataFull {
        try await self.contract.folders.metadata.create(folderId: self.folderId, scope: self.scope, templateKey: self.templateKey, request)
    }

    public func update(_ request: [BoxContracts1.Folders.Metadata.Request.UpdateBody]) async throws(Box.Failure) -> Box.MetadataFull {
        try await self.contract.folders.metadata.update(folderId: self.folderId, scope: self.scope, templateKey: self.templateKey, request)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.folders.metadata.delete(folderId: self.folderId, scope: self.scope, templateKey: self.templateKey) }
}
