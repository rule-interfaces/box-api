public import Box_Types_1
public import JSON

extension Box {
    public enum SignRequestSignerVerificationMethod: Hashable, Sendable, JSON.Coded {
        indirect case signRequestSignerVerificationMethodLogin(Box.SignRequestSignerVerificationMethodLogin)
        indirect case signRequestSignerVerificationMethodPhoneSms(Box.SignRequestSignerVerificationMethodPhoneSMS)
        indirect case signRequestSignerVerificationMethodCacPiv(Box.SignRequestSignerVerificationMethodCacPiv)
        case other(JSON)
    }
}

extension Box.SignRequestSignerVerificationMethod {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") {
                    return .signRequestSignerVerificationMethodPhoneSms(try Box.SignRequestSignerVerificationMethodPhoneSMS.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("login") { return .signRequestSignerVerificationMethodLogin(try Box.SignRequestSignerVerificationMethodLogin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cac_piv") { return .signRequestSignerVerificationMethodCacPiv(try Box.SignRequestSignerVerificationMethodCacPiv.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .signRequestSignerVerificationMethodLogin(let value): try Box.SignRequestSignerVerificationMethodLogin.coder.json(value)
                case .signRequestSignerVerificationMethodPhoneSms(let value): try Box.SignRequestSignerVerificationMethodPhoneSMS.coder.json(value)
                case .signRequestSignerVerificationMethodCacPiv(let value): try Box.SignRequestSignerVerificationMethodCacPiv.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
