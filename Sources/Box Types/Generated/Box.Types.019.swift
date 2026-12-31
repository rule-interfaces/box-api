public import JSON

extension Box {
    public enum SharedLinkOtpWritable: Hashable, Sendable, JSON.Coded {
        indirect case sharedLinkOtpWritableNone(Box.SharedLinkOtpWritableNone)
        indirect case sharedLinkOtpWritableOpen(Box.SharedLinkOtpWritableOpen)
        indirect case sharedLinkOtpWritableAllowlist(Box.SharedLinkOtpWritableAllowlist)
        case other(JSON)
    }
}

extension Box.SharedLinkOtpWritable {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("allowlist") { return .sharedLinkOtpWritableAllowlist(try Box.SharedLinkOtpWritableAllowlist.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("none") { return .sharedLinkOtpWritableNone(try Box.SharedLinkOtpWritableNone.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("open") { return .sharedLinkOtpWritableOpen(try Box.SharedLinkOtpWritableOpen.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sharedLinkOtpWritableNone(let value): try Box.SharedLinkOtpWritableNone.coder.json(value)
                case .sharedLinkOtpWritableOpen(let value): try Box.SharedLinkOtpWritableOpen.coder.json(value)
                case .sharedLinkOtpWritableAllowlist(let value): try Box.SharedLinkOtpWritableAllowlist.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
