public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollaborationAllowlistExemptTarget: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var enterprise: Box.CollaborationAllowlistExemptTarget.Enterprise?
        public var user: Box.CollaborationAllowlistExemptTarget.User?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            enterprise: Box.CollaborationAllowlistExemptTarget.Enterprise? = nil,
            user: Box.CollaborationAllowlistExemptTarget.User? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.enterprise = enterprise
            self.user = user
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.CollaborationAllowlistExemptTarget.User.TypeValue {
    public var description: String { rawValue }
}

extension Box.CollaborationAllowlistExemptTarget.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.CollaborationAllowlistExemptTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?

        public init(id: String? = nil, type: String? = nil, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension Box.CollaborationAllowlistExemptTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.CollaborationAllowlistExemptTarget.User.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.CollaborationAllowlistExemptTarget.User.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
