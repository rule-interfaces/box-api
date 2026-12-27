public import Box_Types

extension Box.Path.TemplateKey {
    public struct FieldKey: Sendable {
        package let contract: BoxContracts.API
        package let scope: String
        package let templateKey: String
        package let fieldKey: String
    }
}

extension Box.Path.TemplateKey {
    public func fieldKey(_ fieldKey: String) -> Box.Path.TemplateKey.FieldKey { .init(contract: contract, scope: scope, templateKey: templateKey, fieldKey: fieldKey) }
}
