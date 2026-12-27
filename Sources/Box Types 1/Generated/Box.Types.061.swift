public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevicePinner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var ownedBy: Box.DevicePinner.OwnedBy?
        public var productName: String?

        public init(id: String? = nil, type: String? = nil, ownedBy: Box.DevicePinner.OwnedBy? = nil, productName: String? = nil) {
            self.id = id
            self.type = type
            self.ownedBy = ownedBy
            self.productName = productName
        }
    }
}

extension Box.DevicePinner.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.DevicePinner.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.DevicePinner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.DevicePinner.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.DevicePinner.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
