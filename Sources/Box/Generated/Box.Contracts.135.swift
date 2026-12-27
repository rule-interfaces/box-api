public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct Webhook: Sendable {
        package let contract: BoxContracts.API
        package let webhookId: String
    }
}

extension Box.Path {
    public func webhook(_ webhookId: String) -> Box.Path.Webhook { .init(contract: contract, webhookId: webhookId) }
}

extension Box.Path.Webhook {
    public func get() async throws(Box.Failure) -> Box.Webhook { try await self.contract.webhooks.get(webhookId: self.webhookId) }

    public func update(
        target: BoxContracts2.Webhooks.Request.Update.Target? = nil,
        address: String? = nil,
        triggers: [BoxContracts2.Webhooks.Request.Update.Triggers]? = nil
    ) async throws(Box.Failure) -> Box.Webhook {
        try await self.contract.webhooks.update(webhookId: self.webhookId, BoxContracts2.Webhooks.Request.Update(target: target, address: address, triggers: triggers))
    }

    public func delete() async throws(Box.Failure) { try await self.contract.webhooks.delete(webhookId: self.webhookId) }
}
