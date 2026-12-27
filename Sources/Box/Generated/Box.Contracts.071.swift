import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.IntegrationMappings.Slack {
    public struct Item: Sendable {
        package let contract: BoxContracts.API
        package let integrationMappingId: String
    }
}

extension Box.Path.IntegrationMappings.Slack {
    public func callAsFunction(_ integrationMappingId: String) -> Box.Path.IntegrationMappings.Slack.Item { .init(contract: contract, integrationMappingId: integrationMappingId) }
}

extension Box.Path.IntegrationMappings.Slack.Item {
    public func update(boxItem: Box.IntegrationMappingBoxItemSlack? = nil, options: Box.IntegrationMappingSlackOptions? = nil) async throws(Box.Failure) -> Box.IntegrationMapping {
        try await self.contract.integrationMappings.slack.update(
            integrationMappingId: self.integrationMappingId,
            BoxContracts2.IntegrationMappings.Slack.Request.Update(boxItem: boxItem, options: options)
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.integrationMappings.slack.delete(integrationMappingId: self.integrationMappingId) }
}
