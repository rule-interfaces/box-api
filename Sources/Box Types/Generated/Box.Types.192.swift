public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSigner: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var role: Box.SignRequestSigner.Role?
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
        public var verificationMethod: Box.SignRequestSigner.VerificationMethod?
        public var hasViewedDocument: Bool?
        public var signerDecision: Box.SignRequestSigner.SignerDecision?
        public var inputs: [Box.SignRequestSignerInput]?
        public var embedUrl: String?
        public var iframeableEmbedUrl: String?
        public var attachments: [Box.SignRequestSignerAttachment]?

        public init(
            email: String? = nil,
            role: Box.SignRequestSigner.Role? = nil,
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
            verificationMethod: Box.SignRequestSigner.VerificationMethod? = nil,
            hasViewedDocument: Bool? = nil,
            signerDecision: Box.SignRequestSigner.SignerDecision? = nil,
            inputs: [Box.SignRequestSignerInput]? = nil,
            embedUrl: String? = nil,
            iframeableEmbedUrl: String? = nil,
            attachments: [Box.SignRequestSignerAttachment]? = nil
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
            self.hasViewedDocument = hasViewedDocument
            self.signerDecision = signerDecision
            self.inputs = inputs
            self.embedUrl = embedUrl
            self.iframeableEmbedUrl = iframeableEmbedUrl
            self.attachments = attachments
        }
    }
}

extension Box.SignRequestSigner.Role {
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

extension Box.SignRequestSigner.VerificationMethod {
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

extension Box.SignRequestSigner.SignerDecision.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signed": .signed
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signed: "signed"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension Box.SignRequestSigner.SignerDecision {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signed
        case declined
        case other(String)
    }
}

extension Box.SignRequestSigner {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signer
        case approver
        case finalCopyReader
        case other(String)
    }
}

extension Box.SignRequestSigner {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded {
        indirect case any(Box.SignRequestSignerVerificationMethod)
        indirect case openApi30NullSchemaType(JSON)
        case other(JSON)
    }
}

extension Box.SignRequestSigner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignerDecision: Hashable, Sendable, JSON.Coded {
        public var type: Box.SignRequestSigner.SignerDecision.TypeValue?
        public var finalizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var additionalInfo: String?

        public init(type: Box.SignRequestSigner.SignerDecision.TypeValue? = nil, finalizedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, additionalInfo: String? = nil) {
            self.type = type
            self.finalizedAt = finalizedAt
            self.additionalInfo = additionalInfo
        }
    }
}
