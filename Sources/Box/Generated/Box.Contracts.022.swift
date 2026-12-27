import Box_Contracts_1
public import Box_Types
public import Box_Types_1

extension Box.Path.MetadataTemplates {
    public struct Item: Sendable {
        package let contract: BoxContracts.API
        package let templateId: String
    }
}

extension Box.Path.MetadataTemplates {
    public func callAsFunction(_ templateId: String) -> Box.Path.MetadataTemplates.Item { .init(contract: contract, templateId: templateId) }
}

extension Box.Path.MetadataTemplates.Item {
    public func get() async throws(Box.Failure) -> Box.MetadataTemplate { try await self.contract.metadataTemplates.get(templateId: self.templateId) }
}
