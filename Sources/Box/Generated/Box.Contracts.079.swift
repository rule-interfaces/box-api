public import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct AiAgentDefault: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var aiAgentDefault: Box.Path.AiAgentDefault { .init(contract: contract) }
}

extension Box.Path.AiAgentDefault {
    public func get(mode: BoxContracts2.AiAgentDefault.Request.GetQuery.Mode, language: String? = nil, model: String? = nil) async throws(Box.Failure) -> Box.AiAgent {
        try await self.contract.aiAgentDefault.get(BoxContracts2.AiAgentDefault.Request.GetQuery(mode: mode, language: language, model: model))
    }
}
