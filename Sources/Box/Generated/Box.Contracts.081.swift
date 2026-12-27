public import Box_Contracts_2
public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Reply

extension Box.Path.Ai {
    public struct Ask: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Ai {
    public var ask: Box.Path.Ai.Ask { .init(contract: contract) }
}

extension Box.Path.Ai.Ask {
    public func create(
        mode: BoxContracts2.Ai.Ask.Request.Create.Mode,
        prompt: String,
        items: [Box.AiItemAsk],
        dialogueHistory: [Box.AiDialogueHistory]? = nil,
        includeCitations: Bool? = nil,
        aiAgent: BoxContracts2.Ai.Ask.Request.Create.AiAgent? = nil
    ) async throws(Box.Failure) -> Box.AiResponseFull? {
        try await self.contract.ai.ask.create(
            BoxContracts2.Ai.Ask.Request.Create(mode: mode, prompt: prompt, items: items, dialogueHistory: dialogueHistory, includeCitations: includeCitations, aiAgent: aiAgent)
        ).body
    }

    public func createReply(
        mode: BoxContracts2.Ai.Ask.Request.Create.Mode,
        prompt: String,
        items: [Box.AiItemAsk],
        dialogueHistory: [Box.AiDialogueHistory]? = nil,
        includeCitations: Bool? = nil,
        aiAgent: BoxContracts2.Ai.Ask.Request.Create.AiAgent? = nil
    ) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.AiResponseFull?> {
        try await self.contract.ai.ask.create(
            BoxContracts2.Ai.Ask.Request.Create(mode: mode, prompt: prompt, items: items, dialogueHistory: dialogueHistory, includeCitations: includeCitations, aiAgent: aiAgent)
        )
    }
}
