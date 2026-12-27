public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAgentExtractStructured: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiAgentExtractStructured.TypeValue
        public var longText: Box.AiAgentLongTextTool?
        public var basicText: Box.AiAgentBasicTextTool?
        public var basicImage: Box.AiAgentBasicTextTool?

        public init(longText: Box.AiAgentLongTextTool? = nil, basicText: Box.AiAgentBasicTextTool? = nil, basicImage: Box.AiAgentBasicTextTool? = nil) {
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
            self.type = .aiAgentExtractStructured
        }

        private init(type: Box.AiAgentExtractStructured.TypeValue, longText: Box.AiAgentLongTextTool?, basicText: Box.AiAgentBasicTextTool?, basicImage: Box.AiAgentBasicTextTool?) {
            self.type = type
            self.longText = longText
            self.basicText = basicText
            self.basicImage = basicImage
        }
    }
}

extension Box.AiAgentExtractStructured.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiAgentExtractStructured {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentExtractStructured = "ai_agent_extract_structured"
    }
}
