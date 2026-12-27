public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAgentAsk: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiAgentAsk.TypeValue
        public var longText: Box.AiAgentLongTextTool?
        public var basicText: Box.AiAgentBasicTextTool?
        public var spreadsheet: Box.AiAgentSpreadsheetTool?
        public var longTextMulti: Box.AiAgentLongTextTool?
        public var basicTextMulti: Box.AiAgentBasicTextTool?
        public var basicImage: Box.AiAgentBasicTextTool?
        public var basicImageMulti: Box.AiAgentBasicTextTool?

        public init(
            longText: Box.AiAgentLongTextTool? = nil,
            basicText: Box.AiAgentBasicTextTool? = nil,
            spreadsheet: Box.AiAgentSpreadsheetTool? = nil,
            longTextMulti: Box.AiAgentLongTextTool? = nil,
            basicTextMulti: Box.AiAgentBasicTextTool? = nil,
            basicImage: Box.AiAgentBasicTextTool? = nil,
            basicImageMulti: Box.AiAgentBasicTextTool? = nil
        ) {
            self.longText = longText
            self.basicText = basicText
            self.spreadsheet = spreadsheet
            self.longTextMulti = longTextMulti
            self.basicTextMulti = basicTextMulti
            self.basicImage = basicImage
            self.basicImageMulti = basicImageMulti
            self.type = .aiAgentAsk
        }

        private init(
            type: Box.AiAgentAsk.TypeValue,
            longText: Box.AiAgentLongTextTool?,
            basicText: Box.AiAgentBasicTextTool?,
            spreadsheet: Box.AiAgentSpreadsheetTool?,
            longTextMulti: Box.AiAgentLongTextTool?,
            basicTextMulti: Box.AiAgentBasicTextTool?,
            basicImage: Box.AiAgentBasicTextTool?,
            basicImageMulti: Box.AiAgentBasicTextTool?
        ) {
            self.type = type
            self.longText = longText
            self.basicText = basicText
            self.spreadsheet = spreadsheet
            self.longTextMulti = longTextMulti
            self.basicTextMulti = basicTextMulti
            self.basicImage = basicImage
            self.basicImageMulti = basicImageMulti
        }
    }
}

extension Box.AiAgentAsk.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiAgentAsk {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentAsk = "ai_agent_ask"
    }
}
