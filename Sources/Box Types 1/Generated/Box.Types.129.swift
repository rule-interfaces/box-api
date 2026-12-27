public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppItemEventSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AppItemEventSource.TypeValue
        public var appItemType: String
        public var user: Box.AppItemEventSource.User?
        public var group: Box.AppItemEventSource.Group?

        public init(id: String, appItemType: String, user: Box.AppItemEventSource.User? = nil, group: Box.AppItemEventSource.Group? = nil) {
            self.id = id
            self.appItemType = appItemType
            self.user = user
            self.group = group
            self.type = .appItem
        }

        private init(id: String, type: Box.AppItemEventSource.TypeValue, appItemType: String, user: Box.AppItemEventSource.User?, group: Box.AppItemEventSource.Group?) {
            self.id = id
            self.type = type
            self.appItemType = appItemType
            self.user = user
            self.group = group
        }
    }
}

extension Box.AppItemEventSource.TypeValue {
    public var description: String { rawValue }
}

extension Box.AppItemEventSource.User.TypeValue {
    public var description: String { rawValue }
}

extension Box.AppItemEventSource.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.AppItemEventSource.Group.TypeValue {
    public var description: String { rawValue }
}

extension Box.AppItemEventSource.Group.GroupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "managed_group": .managedGroup
            case "all_users_group": .allUsersGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managedGroup: "managed_group"
        case .allUsersGroup: "all_users_group"
        case .other(let value): value
        }
    }
}

extension Box.AppItemEventSource.Group {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}

extension Box.AppItemEventSource.Group {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedGroup
        case allUsersGroup
        case other(String)
    }
}

extension Box.AppItemEventSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appItem = "app_item"
    }
}

extension Box.AppItemEventSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AppItemEventSource.User.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.AppItemEventSource.User.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.AppItemEventSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AppItemEventSource.Group.TypeValue
        public var name: String?
        public var groupType: Box.AppItemEventSource.Group.GroupType?

        public init(id: String, name: String? = nil, groupType: Box.AppItemEventSource.Group.GroupType? = nil) {
            self.id = id
            self.name = name
            self.groupType = groupType
            self.type = .group
        }

        private init(id: String, type: Box.AppItemEventSource.Group.TypeValue, name: String?, groupType: Box.AppItemEventSource.Group.GroupType?) {
            self.id = id
            self.type = type
            self.name = name
            self.groupType = groupType
        }
    }
}
