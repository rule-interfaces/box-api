public import Box_Types

extension Box.Path.MetadataTemplates.ItemStep {
    public struct FieldKey: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let templateKey: String
        package let fieldKey: String
    }
}

extension Box.Path.MetadataTemplates.ItemStep {
    public func fieldKey(_ fieldKey: String) -> Box.Path.MetadataTemplates.ItemStep.FieldKey { .init(contract: contract, namespace: namespace, templateKey: templateKey, fieldKey: fieldKey) }
}
