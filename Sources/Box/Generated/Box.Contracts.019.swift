public import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.MetadataTemplates {
    public struct Schema: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.MetadataTemplates {
    public var schema: Box.Path.MetadataTemplates.Schema { .init(contract: contract) }
}

extension Box.Path.MetadataTemplates.Schema {
    public func create(
        scope: String,
        displayName: String,
        templateKey: String? = nil,
        hidden: Bool? = nil,
        fields: [BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields]? = nil,
        copyInstanceOnItemCopy: Bool? = nil
    ) async throws(Box.Failure) -> Box.MetadataTemplate {
        try await self.contract.metadataTemplates.schema.create(
            BoxContracts1.MetadataTemplates.Schema.Request.Create(
                scope: scope,
                displayName: displayName,
                templateKey: templateKey,
                hidden: hidden,
                fields: fields,
                copyInstanceOnItemCopy: copyInstanceOnItemCopy
            )
        )
    }
}
