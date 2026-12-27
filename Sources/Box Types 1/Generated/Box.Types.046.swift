public import JSON

extension Box {
    public enum RetentionPolicyMaxExtensionLengthRequest: Hashable, Sendable, JSON.Coded {
        indirect case none(String)
        indirect case int32(String)
        indirect case integer(Int32)
        case other(JSON)
    }
}

extension Box.RetentionPolicyMaxExtensionLengthRequest {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none")].contains(json) { return .none(try String.coder.parse(json: json)) }
                if json.isString { return .int32(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int32.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .none(let value): try String.coder.json(value)
                case .int32(let value): try String.coder.json(value)
                case .integer(let value): try Int32.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
