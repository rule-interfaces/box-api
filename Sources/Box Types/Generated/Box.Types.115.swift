public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestCreateSigner: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var role: Box.SignRequestCreateSigner.Role?
        public var isInPerson: Bool?
        public var order: Int64?
        public var embedUrlExternalUserId: String?
        public var redirectUrl: String?
        public var declinedRedirectUrl: String?
        public var loginRequired: Bool?
        public var verificationPhoneNumber: String?
        public var password: String?
        public var signerGroupId: String?
        public var suppressNotifications: Bool?
        public var language: String?
        public var verificationMethod: Box.SignRequestCreateSigner.VerificationMethod?

        public init(
            email: String? = nil,
            role: Box.SignRequestCreateSigner.Role? = nil,
            isInPerson: Bool? = nil,
            order: Int64? = nil,
            embedUrlExternalUserId: String? = nil,
            redirectUrl: String? = nil,
            declinedRedirectUrl: String? = nil,
            loginRequired: Bool? = nil,
            verificationPhoneNumber: String? = nil,
            password: String? = nil,
            signerGroupId: String? = nil,
            suppressNotifications: Bool? = nil,
            language: String? = nil,
            verificationMethod: Box.SignRequestCreateSigner.VerificationMethod? = nil
        ) {
            self.email = email
            self.role = role
            self.isInPerson = isInPerson
            self.order = order
            self.embedUrlExternalUserId = embedUrlExternalUserId
            self.redirectUrl = redirectUrl
            self.declinedRedirectUrl = declinedRedirectUrl
            self.loginRequired = loginRequired
            self.verificationPhoneNumber = verificationPhoneNumber
            self.password = password
            self.signerGroupId = signerGroupId
            self.suppressNotifications = suppressNotifications
            self.language = language
            self.verificationMethod = verificationMethod
        }
    }
}

extension Box.SignRequestCreateSigner.Role {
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

extension Box.SignRequestCreateSigner.VerificationMethod {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Box.SignRequestSignerVerificationMethod.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .openApi30NullSchemaType(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Box.SignRequestSignerVerificationMethod.coder.json(value)
                case .openApi30NullSchemaType(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Box.SignRequestCreateSigner {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signer
        case approver
        case finalCopyReader
        case other(String)
    }
}

extension Box.SignRequestCreateSigner {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded {
        indirect case any(Box.SignRequestSignerVerificationMethod)
        indirect case openApi30NullSchemaType(JSON)
        case other(JSON)
    }
}
