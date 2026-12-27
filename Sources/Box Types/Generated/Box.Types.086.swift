public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentLongTextTool: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var numTokensForCompletion: Int64?
        public var llmEndpointParams: Box.AiLlmEndpointParams?
        public var systemMessage: String?
        public var promptTemplate: String?
        public var embeddings: Box.AiStudioAgentLongTextTool.Embeddings?
        public var isCustomInstructionsIncluded: Bool?

        public init(
            model: String? = nil,
            numTokensForCompletion: Int64? = nil,
            llmEndpointParams: Box.AiLlmEndpointParams? = nil,
            systemMessage: String? = nil,
            promptTemplate: String? = nil,
            embeddings: Box.AiStudioAgentLongTextTool.Embeddings? = nil,
            isCustomInstructionsIncluded: Bool? = nil
        ) {
            self.model = model
            self.numTokensForCompletion = numTokensForCompletion
            self.llmEndpointParams = llmEndpointParams
            self.systemMessage = systemMessage
            self.promptTemplate = promptTemplate
            self.embeddings = embeddings
            self.isCustomInstructionsIncluded = isCustomInstructionsIncluded
        }
    }
}

extension Box.AiStudioAgentLongTextTool.Embeddings {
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

extension Box.AiStudioAgentLongTextTool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embeddings: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var strategy: Box.AiStudioAgentLongTextTool.Embeddings.Strategy?

        public init(model: String? = nil, strategy: Box.AiStudioAgentLongTextTool.Embeddings.Strategy? = nil) {
            self.model = model
            self.strategy = strategy
        }
    }
}
