public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentBasicTextToolResponse: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var numTokensForCompletion: Int64?
        public var llmEndpointParams: Box.AiLlmEndpointParams?
        public var systemMessage: String?
        public var promptTemplate: String?
        public var isCustomInstructionsIncluded: Bool?
        public var warnings: [String]?

        public init(
            model: String? = nil,
            numTokensForCompletion: Int64? = nil,
            llmEndpointParams: Box.AiLlmEndpointParams? = nil,
            systemMessage: String? = nil,
            promptTemplate: String? = nil,
            isCustomInstructionsIncluded: Bool? = nil,
            warnings: [String]? = nil
        ) {
            self.model = model
            self.numTokensForCompletion = numTokensForCompletion
            self.llmEndpointParams = llmEndpointParams
            self.systemMessage = systemMessage
            self.promptTemplate = promptTemplate
            self.isCustomInstructionsIncluded = isCustomInstructionsIncluded
            self.warnings = warnings
        }
    }
}
