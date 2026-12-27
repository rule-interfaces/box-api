import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import Form

extension Box.Path {
    public struct Agent: Sendable {
        package let contract: BoxContracts.API
        package let agentId: String
    }
}

extension Box.Path {
    public func agent(_ agentId: String) -> Box.Path.Agent { .init(contract: contract, agentId: agentId) }
}

extension Box.Path.Agent {
    public func get(fields: Box.Joined<String>? = nil) async throws(Box.Failure) -> Box.AiSingleAgentResponseFull {
        try await self.contract.aiAgents.get(agentId: self.agentId, BoxContracts2.AiAgents.Request.GetAgentIdQuery(fields: fields))
    }

    public func update(
        name: String,
        accessState: String,
        iconReference: String? = nil,
        allowedEntities: [Box.AiAgentAllowedEntity]? = nil,
        ask: Box.AiStudioAgentAsk? = nil,
        textGen: Box.AiStudioAgentTextGen? = nil,
        extract: Box.AiStudioAgentExtract? = nil
    ) async throws(Box.Failure) -> Box.AiSingleAgentResponseFull {
        try await self.contract.aiAgents.update(
            agentId: self.agentId,
            BoxContracts2.AiAgents.Request.Update(name: name, accessState: accessState, iconReference: iconReference, allowedEntities: allowedEntities, ask: ask, textGen: textGen, extract: extract)
        )
    }

    public func delete() async throws(Box.Failure) { try await self.contract.aiAgents.delete(agentId: self.agentId) }
}
