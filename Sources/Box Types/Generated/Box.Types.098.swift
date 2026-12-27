public import Box_Types_1
public import JSON

extension Box {
    public enum TemplateSignerVerificationMethod: Hashable, Sendable, JSON.Coded {
        indirect case templateSignerVerificationMethodLogin(Box.TemplateSignerVerificationMethodLogin)
        indirect case templateSignerVerificationMethodPhoneSms(Box.TemplateSignerVerificationMethodPhoneSMS)
        indirect case templateSignerVerificationMethodCacPiv(Box.TemplateSignerVerificationMethodCacPiv)
        case other(JSON)
    }
}

extension Box.TemplateSignerVerificationMethod {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("login") { return .templateSignerVerificationMethodLogin(try Box.TemplateSignerVerificationMethodLogin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone") { return .templateSignerVerificationMethodPhoneSms(try Box.TemplateSignerVerificationMethodPhoneSMS.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cac_piv") { return .templateSignerVerificationMethodCacPiv(try Box.TemplateSignerVerificationMethodCacPiv.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .templateSignerVerificationMethodLogin(let value): try Box.TemplateSignerVerificationMethodLogin.coder.json(value)
                case .templateSignerVerificationMethodPhoneSms(let value): try Box.TemplateSignerVerificationMethodPhoneSMS.coder.json(value)
                case .templateSignerVerificationMethodCacPiv(let value): try Box.TemplateSignerVerificationMethodCacPiv.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
