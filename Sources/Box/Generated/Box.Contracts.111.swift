public import Box_Types

extension Box.Path {
    public struct TemplateKey: Sendable {
        package let contract: BoxContracts.API
        package let scope: String
        package let templateKey: String
    }
}

extension Box.Path {
    public func templateKey(_ scope: String, _ templateKey: String) -> Box.Path.TemplateKey { .init(contract: contract, scope: scope, templateKey: templateKey) }
}
