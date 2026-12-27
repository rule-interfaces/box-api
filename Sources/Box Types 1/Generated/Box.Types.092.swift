public import JSON

extension Box {
    public enum AiAgentAllowedEntity: Hashable, Sendable, JSON.Coded {
        indirect case userBase(Box.UserBase)
        indirect case groupBase(Box.GroupBase)
        case other(JSON)
    }
}

extension Box.AiAgentAllowedEntity {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .userBase(try Box.UserBase.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("group") { return .groupBase(try Box.GroupBase.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userBase(let value): try Box.UserBase.coder.json(value)
                case .groupBase(let value): try Box.GroupBase.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
