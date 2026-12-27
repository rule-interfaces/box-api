import Box_Contracts_1
public import Box_Types

extension Box.Path.MetadataTemplates.ItemStep.FieldKey {
    public struct Options: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let templateKey: String
        package let fieldKey: String
    }
}

extension Box.Path.MetadataTemplates.ItemStep.FieldKey {
    public var options: Box.Path.MetadataTemplates.ItemStep.FieldKey.Options { .init(contract: contract, namespace: namespace, templateKey: templateKey, fieldKey: fieldKey) }
}

extension Box.Path.MetadataTemplates.ItemStep.FieldKey.Options {
    public func get(
        level: [Int64]? = nil,
        parent: [String]? = nil,
        ancestor: [String]? = nil,
        query: String? = nil,
        includeTotalResultCount: Bool? = nil,
        onlySelectableOptions: Bool? = nil,
        marker: String? = nil,
        limit: Int64? = nil
    ) async throws(Box.Failure) -> Box.MetadataTaxonomyNodes {
        try await self.contract.metadataTemplates.fields.options.get(
            namespace: self.namespace,
            templateKey: self.templateKey,
            fieldKey: self.fieldKey,
            BoxContracts1.MetadataTemplates.Fields.Options.Request.GetQuery(
                level: level,
                parent: parent,
                ancestor: ancestor,
                query: query,
                includeTotalResultCount: includeTotalResultCount,
                onlySelectableOptions: onlySelectableOptions,
                marker: marker,
                limit: limit
            )
        )
    }
}
