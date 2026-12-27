public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct Webhooks: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var webhooks: Box.Path.Webhooks { .init(contract: contract) }
}

extension Box.Path.Webhooks {
    public func get(marker: String? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.Webhooks {
        try await self.contract.webhooks.get(BoxContracts2.Webhooks.Request.GetQuery(marker: marker, limit: limit))
    }

    public func create(target: BoxContracts2.Webhooks.Request.Create.Target, address: String, triggers: [BoxContracts2.Webhooks.Request.Create.Triggers]) async throws(Box.Failure) -> Box.Webhook {
        try await self.contract.webhooks.create(BoxContracts2.Webhooks.Request.Create(target: target, address: address, triggers: triggers))
    }
}
