public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSigner: Hashable, Sendable, JSON.Coded {
        public var inputs: [Box.TemplateSignerInput]?
        public var email: String?
        public var role: Box.TemplateSigner.Role?
        public var isInPerson: Bool?
        public var order: Int64?
        public var signerGroupId: String?
        public var label: String?
        public var publicId: String?
        public var isPasswordRequired: Bool?
        public var isPhoneNumberRequired: Bool?
        public var loginRequired: Bool?
        public var verificationMethod: Box.TemplateSigner.VerificationMethod?

        public init(
            inputs: [Box.TemplateSignerInput]? = nil,
            email: String? = nil,
            role: Box.TemplateSigner.Role? = nil,
            isInPerson: Bool? = nil,
            order: Int64? = nil,
            signerGroupId: String? = nil,
            label: String? = nil,
            publicId: String? = nil,
            isPasswordRequired: Bool? = nil,
            isPhoneNumberRequired: Bool? = nil,
            loginRequired: Bool? = nil,
            verificationMethod: Box.TemplateSigner.VerificationMethod? = nil
        ) {
            self.inputs = inputs
            self.email = email
            self.role = role
            self.isInPerson = isInPerson
            self.order = order
            self.signerGroupId = signerGroupId
            self.label = label
            self.publicId = publicId
            self.isPasswordRequired = isPasswordRequired
            self.isPhoneNumberRequired = isPhoneNumberRequired
            self.loginRequired = loginRequired
            self.verificationMethod = verificationMethod
        }
    }
}

extension Box.TemplateSigner.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signer": .signer
            case "approver": .approver
            case "final_copy_reader": .finalCopyReader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signer: "signer"
        case .approver: "approver"
        case .finalCopyReader: "final_copy_reader"
        case .other(let value): value
        }
    }
}

extension Box.TemplateSigner.VerificationMethod {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Box.TemplateSignerVerificationMethod.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .openApi30NullSchemaType(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Box.TemplateSignerVerificationMethod.coder.json(value)
                case .openApi30NullSchemaType(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Box.TemplateSigner {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signer
        case approver
        case finalCopyReader
        case other(String)
    }
}

extension Box.TemplateSigner {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded {
        indirect case any(Box.TemplateSignerVerificationMethod)
        indirect case openApi30NullSchemaType(JSON)
        case other(JSON)
    }
}
