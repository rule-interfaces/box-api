public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAgentTextGen: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiAgentTextGen.TypeValue
        public var basicGen: Box.AiAgentBasicGenTool?

        public init(basicGen: Box.AiAgentBasicGenTool? = nil) {
            self.basicGen = basicGen
            self.type = .aiAgentTextGen
        }

        private init(type: Box.AiAgentTextGen.TypeValue, basicGen: Box.AiAgentBasicGenTool?) {
            self.type = type
            self.basicGen = basicGen
        }
    }
}

extension Box.AiAgentTextGen.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiAgentTextGen {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiAgentTextGen = "ai_agent_text_gen"
    }
}
