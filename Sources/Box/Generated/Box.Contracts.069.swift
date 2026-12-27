public import Box_Types

extension Box.Path {
    public struct IntegrationMappings: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var integrationMappings: Box.Path.IntegrationMappings { .init(contract: contract) }
}
