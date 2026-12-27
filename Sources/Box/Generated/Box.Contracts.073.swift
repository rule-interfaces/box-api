public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.IntegrationMappings.Teams {
    public struct Item: Sendable {
        package let contract: BoxContracts.API
        package let integrationMappingId: String
    }
}

extension Box.Path.IntegrationMappings.Teams {
    public func callAsFunction(_ integrationMappingId: String) -> Box.Path.IntegrationMappings.Teams.Item { .init(contract: contract, integrationMappingId: integrationMappingId) }
}

extension Box.Path.IntegrationMappings.Teams.Item {
    public func update(boxItem: BoxContracts2.IntegrationMappings.Teams.Request.Update.BoxItem? = nil) async throws(Box.Failure) -> Box.IntegrationMappingTeams {
        try await self.contract.integrationMappings.teams.update(integrationMappingId: self.integrationMappingId, BoxContracts2.IntegrationMappings.Teams.Request.Update(boxItem: boxItem))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.integrationMappings.teams.delete(integrationMappingId: self.integrationMappingId) }
}
