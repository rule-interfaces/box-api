public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path.Ai {
    public struct ExtractStructured: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path.Ai {
    public var extractStructured: Box.Path.Ai.ExtractStructured { .init(contract: contract) }
}

extension Box.Path.Ai.ExtractStructured {
    public func create(
        items: [Box.AiItemBase],
        metadataTemplate: BoxContracts2.Ai.ExtractStructured.Request.Create.MetadataTemplate? = nil,
        fields: [BoxContracts2.Ai.ExtractStructured.Request.Create.Fields]? = nil,
        aiAgent: BoxContracts2.Ai.ExtractStructured.Request.Create.AiAgent? = nil,
        includeConfidenceScore: Bool? = nil,
        includeReference: Bool? = nil,
        taxonomySources: [Box.AiTaxonomySource]? = nil
    ) async throws(Box.Failure) -> Box.AiExtractStructuredResponse {
        try await self.contract.ai.extractStructured.create(
            BoxContracts2.Ai.ExtractStructured.Request.Create(
                items: items,
                metadataTemplate: metadataTemplate,
                fields: fields,
                aiAgent: aiAgent,
                includeConfidenceScore: includeConfidenceScore,
                includeReference: includeReference,
                taxonomySources: taxonomySources
            )
        )
    }
}
