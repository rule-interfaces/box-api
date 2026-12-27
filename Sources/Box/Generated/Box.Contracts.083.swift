public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Ai {
    public struct Extract: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Ai {
    public var extract: Box.Path.Ai.Extract { .init(contract: contract) }
}

extension Box.Path.Ai.Extract {
    public func create(prompt: String, items: [Box.AiItemBase], aiAgent: BoxContracts2.Ai.Extract.Request.Create.AiAgent? = nil) async throws(Box.Failure) -> Box.AiResponse {
        try await self.contract.ai.extract.create(BoxContracts2.Ai.Extract.Request.Create(prompt: prompt, items: items, aiAgent: aiAgent))
    }
}
