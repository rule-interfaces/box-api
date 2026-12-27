public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Ai {
    public struct TextGen: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Ai {
    public var textGen: Box.Path.Ai.TextGen { .init(contract: contract) }
}

extension Box.Path.Ai.TextGen {
    public func create(
        prompt: String,
        items: [BoxContracts2.Ai.TextGen.Request.Create.Items],
        dialogueHistory: [Box.AiDialogueHistory]? = nil,
        aiAgent: BoxContracts2.Ai.TextGen.Request.Create.AiAgent? = nil
    ) async throws(Box.Failure) -> Box.AiResponse {
        try await self.contract.ai.textGen.create(BoxContracts2.Ai.TextGen.Request.Create(prompt: prompt, items: items, dialogueHistory: dialogueHistory, aiAgent: aiAgent))
    }
}
