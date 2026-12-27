import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.IntegrationMappings {
    public struct Slack: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.IntegrationMappings {
    public var slack: Box.Path.IntegrationMappings.Slack { .init(contract: contract) }
}

extension Box.Path.IntegrationMappings.Slack {
    public func get(
        marker: String? = nil,
        limit: Int64? = nil,
        partnerItemType: String? = nil,
        partnerItemId: String? = nil,
        boxItemId: String? = nil,
        boxItemType: String? = nil,
        isManuallyCreated: Bool? = nil
    ) async throws(Box.Failure) -> Box.IntegrationMappings {
        try await self.contract.integrationMappings.slack.get(
            BoxContracts2.IntegrationMappings.Slack.Request.GetQuery(
                marker: marker,
                limit: limit,
                partnerItemType: partnerItemType,
                partnerItemId: partnerItemId,
                boxItemId: boxItemId,
                boxItemType: boxItemType,
                isManuallyCreated: isManuallyCreated
            )
        )
    }

    public func create(
        partnerItem: Box.IntegrationMappingPartnerItemSlack,
        boxItem: Box.IntegrationMappingBoxItemSlack,
        options: Box.IntegrationMappingSlackOptions? = nil
    ) async throws(Box.Failure) -> Box.IntegrationMapping {
        try await self.contract.integrationMappings.slack.create(BoxContracts2.IntegrationMappings.Slack.Request.Create(partnerItem: partnerItem, boxItem: boxItem, options: options))
    }
}
