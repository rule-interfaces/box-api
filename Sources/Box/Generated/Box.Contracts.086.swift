import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct AiAgents: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var aiAgents: Box.Path.AiAgents { .init(contract: contract) }
}

extension Box.Path.AiAgents {
    public func get(
        mode: Box.Joined<String>? = nil,
        fields: Box.Joined<String>? = nil,
        agentState: Box.Joined<String>? = nil,
        includeBoxDefault: Bool? = nil,
        marker: String? = nil,
        limit: Int64? = nil
    ) async throws(Box.Failure) -> Box.AiMultipleAgentResponse {
        try await self.contract.aiAgents.get(
            BoxContracts2.AiAgents.Request.GetQuery(mode: mode, fields: fields, agentState: agentState, includeBoxDefault: includeBoxDefault, marker: marker, limit: limit)
        )
    }

    public func create(
        name: String,
        accessState: String,
        iconReference: String? = nil,
        allowedEntities: [Box.AiAgentAllowedEntity]? = nil,
        ask: Box.AiStudioAgentAsk? = nil,
        textGen: Box.AiStudioAgentTextGen? = nil,
        extract: Box.AiStudioAgentExtract? = nil
    ) async throws(Box.Failure) -> Box.AiSingleAgentResponseFull {
        try await self.contract.aiAgents.create(
            BoxContracts2.AiAgents.Request.Create(name: name, accessState: accessState, iconReference: iconReference, allowedEntities: allowedEntities, ask: ask, textGen: textGen, extract: extract)
        )
    }
}
