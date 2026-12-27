public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiLlmEndpointParamsAWS: Hashable, Sendable, JSON.Coded {
        public let type: Box.AiLlmEndpointParamsAWS.TypeValue
        public var temperature: Double?
        public var topP: Double?

        public init(temperature: Double? = nil, topP: Double? = nil) {
            self.temperature = temperature
            self.topP = topP
            self.type = .awsParams
        }

        private init(type: Box.AiLlmEndpointParamsAWS.TypeValue, temperature: Double?, topP: Double?) {
            self.type = type
            self.temperature = temperature
            self.topP = topP
        }
    }
}

extension Box.AiLlmEndpointParamsAWS.TypeValue {
    public var description: String { rawValue }
}

extension Box.AiLlmEndpointParamsAWS {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsParams = "aws_params"
    }
}
