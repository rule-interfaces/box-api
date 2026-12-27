public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentBasicGenToolResponse: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var numTokensForCompletion: Int64?
        public var llmEndpointParams: Box.AiLlmEndpointParams?
        public var systemMessage: String?
        public var promptTemplate: String?
        public var embeddings: Box.AiStudioAgentBasicGenToolResponse.Embeddings?
        public var contentTemplate: String?
        public var isCustomInstructionsIncluded: Bool?
        public var warnings: [String]?

        public init(
            model: String? = nil,
            numTokensForCompletion: Int64? = nil,
            llmEndpointParams: Box.AiLlmEndpointParams? = nil,
            systemMessage: String? = nil,
            promptTemplate: String? = nil,
            embeddings: Box.AiStudioAgentBasicGenToolResponse.Embeddings? = nil,
            contentTemplate: String? = nil,
            isCustomInstructionsIncluded: Bool? = nil,
            warnings: [String]? = nil
        ) {
            self.model = model
            self.numTokensForCompletion = numTokensForCompletion
            self.llmEndpointParams = llmEndpointParams
            self.systemMessage = systemMessage
            self.promptTemplate = promptTemplate
            self.embeddings = embeddings
            self.contentTemplate = contentTemplate
            self.isCustomInstructionsIncluded = isCustomInstructionsIncluded
            self.warnings = warnings
        }
    }
}

extension Box.AiStudioAgentBasicGenToolResponse.Embeddings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Strategy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var numTokensPerChunk: Int64?

        public init(id: String? = nil, numTokensPerChunk: Int64? = nil) {
            self.id = id
            self.numTokensPerChunk = numTokensPerChunk
        }
    }
}

extension Box.AiStudioAgentBasicGenToolResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embeddings: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var strategy: Box.AiStudioAgentBasicGenToolResponse.Embeddings.Strategy?

        public init(model: String? = nil, strategy: Box.AiStudioAgentBasicGenToolResponse.Embeddings.Strategy? = nil) {
            self.model = model
            self.strategy = strategy
        }
    }
}
