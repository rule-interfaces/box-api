public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCollaborations: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.UserCollaborations.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?
        public var isActive: Bool?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil, isActive: Bool? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.isActive = isActive
            self.type = .user
        }

        private init(id: String, type: Box.UserCollaborations.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?, isActive: Bool?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
            self.isActive = isActive
        }
    }
}

extension Box.UserCollaborations.TypeValue {
    public var description: String { rawValue }
}

extension Box.UserCollaborations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
