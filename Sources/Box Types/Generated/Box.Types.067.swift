public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiStudioAgentExtract: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiStudioAgentExtract.TypeValue
        public var accessState: String
        public var description: String
        public var customInstructions: String?
        public var longText: Box.AiStudioAgentLongTextTool?
        public var basicText: Box.AiStudioAgentBasicTextTool?
        public var basicImage: Box.AiStudioAgentBasicTextTool?

        public init(
            accessState: String,
            description: String,
            customInstructions: String? = nil,
            longText: Box.AiStudioAgentLongTextTool? = nil,
            basicText: Box.AiStudioAgentBasicTextTool? = nil,
            basicImage: Box.AiStudioAgentBasicTextTool? = nil
        ) {
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
            self.type = .aiAgentExtract
        }

        private init(
            type: Box.AiStudioAgentExtract.TypeValue,
            accessState: String,
            description: String,
            customInstructions: String?,
            longText: Box.AiStudioAgentLongTextTool?,
            basicText: Box.AiStudioAgentBasicTextTool?,
            basicImage: Box.AiStudioAgentBasicTextTool?
        ) {
            self.type = type
            self.accessState = accessState
            self.description = description
            self.customInstructions = customInstructions
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
        }
    }
}

extension Box.AiStudioAgentExtract.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiStudioAgentExtract {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentExtract = "ai_agent_extract"
    }
}
