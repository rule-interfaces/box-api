public import Box_Types

extension Box.Path.TemplateKey {
    public struct Fields: Sendable {
        package let contract: BoxContracts.API
        package let scope: String
        package let templateKey: String
    }
}

extension Box.Path.TemplateKey {
    public var fields: Box.Path.TemplateKey.Fields { .init(contract: contract, scope: scope, templateKey: templateKey) }
}
