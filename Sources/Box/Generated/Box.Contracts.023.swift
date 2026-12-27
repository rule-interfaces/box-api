public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.MetadataTemplates.Item {
    public struct Schema: Sendable {
        package let contract: BoxContracts.API
        package let scope: String
        package let templateKey: String
    }
}

extension Box.Path.MetadataTemplates.Item {
    public var schema: Box.Path.MetadataTemplates.Item.Schema { .init(contract: contract, scope: scope, templateKey: templateKey) }
}

extension Box.Path.MetadataTemplates.Item.Schema {
    public func get() async throws(Box.Failure) -> Box.MetadataTemplate { try await self.contract.metadataTemplates.schema.get(scope: self.scope, templateKey: self.templateKey) }

    public func update(_ request: [BoxContracts1.MetadataTemplates.Schema.Request.UpdateBody]) async throws(Box.Failure) -> Box.MetadataTemplate {
        try await self.contract.metadataTemplates.schema.update(scope: self.scope, templateKey: self.templateKey, request)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.metadataTemplates.schema.delete(scope: self.scope, templateKey: self.templateKey) }
}
