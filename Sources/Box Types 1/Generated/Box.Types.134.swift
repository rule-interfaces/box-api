public import JSON

extension Box {
    public enum AiLlmEndpointParams: Hashable, Sendable, JSON.Coded {
        indirect case aiLlmEndpointParamsOpenAi(Box.AiLlmEndpointParamsOpenAi)
        indirect case aiLlmEndpointParamsGoogle(Box.AiLlmEndpointParamsGoogle)
        indirect case aiLlmEndpointParamsAws(Box.AiLlmEndpointParamsAWS)
        indirect case aiLlmEndpointParamsIbm(Box.AiLlmEndpointParamsIBM)
        case other(JSON)
    }
}

extension Box.AiLlmEndpointParams {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("openai_params") { return .aiLlmEndpointParamsOpenAi(try Box.AiLlmEndpointParamsOpenAi.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("google_params") { return .aiLlmEndpointParamsGoogle(try Box.AiLlmEndpointParamsGoogle.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("aws_params") { return .aiLlmEndpointParamsAws(try Box.AiLlmEndpointParamsAWS.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ibm_params") { return .aiLlmEndpointParamsIbm(try Box.AiLlmEndpointParamsIBM.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiLlmEndpointParamsOpenAi(let value): try Box.AiLlmEndpointParamsOpenAi.coder.json(value)
                case .aiLlmEndpointParamsGoogle(let value): try Box.AiLlmEndpointParamsGoogle.coder.json(value)
                case .aiLlmEndpointParamsAws(let value): try Box.AiLlmEndpointParamsAWS.coder.json(value)
                case .aiLlmEndpointParamsIbm(let value): try Box.AiLlmEndpointParamsIBM.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
