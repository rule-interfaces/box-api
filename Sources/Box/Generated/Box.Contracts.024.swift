public import Box_Types

extension Box.Path.MetadataTemplates {
    public struct ItemStep: Sendable {
        package let contract: BoxContracts.API
        package let namespace: String
        package let templateKey: String
    }
}

extension Box.Path.MetadataTemplates {
    public func callAsFunction(_ namespace: String, _ templateKey: String) -> Box.Path.MetadataTemplates.ItemStep { .init(contract: contract, namespace: namespace, templateKey: templateKey) }
}
