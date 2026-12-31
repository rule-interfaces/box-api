public import JSON

extension Box {
    public enum CollaborationAccessGrantee: Hashable, Sendable, JSON.Coded {
        indirect case userCollaborations(Box.UserCollaborations)
        indirect case groupMini(Box.GroupMini)
        case other(JSON)
    }
}

extension Box.CollaborationAccessGrantee {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .userCollaborations(try Box.UserCollaborations.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("group") { return .groupMini(try Box.GroupMini.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userCollaborations(let value): try Box.UserCollaborations.coder.json(value)
                case .groupMini(let value): try Box.GroupMini.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
