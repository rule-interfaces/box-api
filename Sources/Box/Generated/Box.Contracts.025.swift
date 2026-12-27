public import Box_Types

extension Box.Path.MetadataTemplates.ItemStep {
    public struct Fields: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let templateKey: String
    }
}

extension Box.Path.MetadataTemplates.ItemStep {
    public var fields: Box.Path.MetadataTemplates.ItemStep.Fields { .init(contract: contract, namespace: namespace, templateKey: templateKey) }
}
