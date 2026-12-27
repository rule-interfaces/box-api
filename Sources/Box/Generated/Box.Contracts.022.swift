public import Box_Types

extension Box.Path.MetadataTemplates {
    public struct Item: Sendable {
        package let contract: BoxContracts.API
        package let scope: String
        package let templateKey: String
    }
}

extension Box.Path.MetadataTemplates {
    public func callAsFunction(_ scope: String, _ templateKey: String) -> Box.Path.MetadataTemplates.Item { .init(contract: contract, scope: scope, templateKey: templateKey) }
}
