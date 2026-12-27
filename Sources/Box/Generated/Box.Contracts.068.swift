import Box_Contracts_2
public import Box_Types

extension Box.Path.SignTemplates {
    public struct Item: Sendable {
        package let contract: BoxContracts.API
        package let templateId: String
    }
}

extension Box.Path.SignTemplates {
    public func callAsFunction(_ templateId: String) -> Box.Path.SignTemplates.Item { .init(contract: contract, templateId: templateId) }
}

extension Box.Path.SignTemplates.Item {
    public func get() async throws(Box.Failure) -> Box.SignTemplate { try await self.contract.signTemplates.get(templateId: self.templateId) }
}
