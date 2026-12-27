public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfServiceUserStatus: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TermsOfServiceUserStatus.TypeValue
        public var tos: Box.TermsOfServiceUserStatus.Tos?
        public var user: Box.TermsOfServiceUserStatus.User?
        public var isAccepted: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            tos: Box.TermsOfServiceUserStatus.Tos? = nil,
            user: Box.TermsOfServiceUserStatus.User? = nil,
            isAccepted: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.tos = tos
            self.user = user
            self.isAccepted = isAccepted
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.type = .termsOfServiceUserStatus
        }

        private init(
            id: String,
            type: Box.TermsOfServiceUserStatus.TypeValue,
            tos: Box.TermsOfServiceUserStatus.Tos?,
            user: Box.TermsOfServiceUserStatus.User?,
            isAccepted: Bool?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.type = type
            self.tos = tos
            self.user = user
            self.isAccepted = isAccepted
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.TermsOfServiceUserStatus.TypeValue {
    public var description: String { rawValue }
}

extension Box.TermsOfServiceUserStatus.Tos.TypeValue {
    public var description: String { rawValue }
}

extension Box.TermsOfServiceUserStatus.Tos {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termsOfService = "terms_of_service"
    }
}

extension Box.TermsOfServiceUserStatus.User.TypeValue {
    public var description: String { rawValue }
}

extension Box.TermsOfServiceUserStatus.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TermsOfServiceUserStatus {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termsOfServiceUserStatus = "terms_of_service_user_status"
    }
}

extension Box.TermsOfServiceUserStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tos: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TermsOfServiceUserStatus.Tos.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .termsOfService
        }

        private init(id: String, type: Box.TermsOfServiceUserStatus.Tos.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.TermsOfServiceUserStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TermsOfServiceUserStatus.User.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TermsOfServiceUserStatus.User.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
