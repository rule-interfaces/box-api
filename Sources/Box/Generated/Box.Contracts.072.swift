public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.IntegrationMappings {
    public struct Teams: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.IntegrationMappings {
    public var teams: Box.Path.IntegrationMappings.Teams { .init(contract: contract) }
}

extension Box.Path.IntegrationMappings.Teams {
    public func get(
        partnerItemType: BoxContracts2.IntegrationMappings.Teams.Request.GetQuery.PartnerItemType? = nil,
        partnerItemId: String? = nil,
        boxItemId: String? = nil,
        boxItemType: String? = nil
    ) async throws(Box.Failure) -> Box.IntegrationMappingsTeams {
        try await self.contract.integrationMappings.teams.get(
            BoxContracts2.IntegrationMappings.Teams.Request.GetQuery(partnerItemType: partnerItemType, partnerItemId: partnerItemId, boxItemId: boxItemId, boxItemType: boxItemType)
        )
    }

    public func create(
        partnerItem: Box.IntegrationMappingPartnerItemTeamsCreateRequest,
        boxItem: BoxContracts2.IntegrationMappings.Teams.Request.Create.BoxItem
    ) async throws(Box.Failure) -> Box.IntegrationMappingTeams {
        try await self.contract.integrationMappings.teams.create(BoxContracts2.IntegrationMappings.Teams.Request.Create(partnerItem: partnerItem, boxItem: boxItem))
    }
}
