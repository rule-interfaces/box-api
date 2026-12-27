public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMembership: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var user: Box.GroupMembership.User?
        public var group: Box.GroupMembership.Group?
        public var role: Box.GroupMembership.Role?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            user: Box.GroupMembership.User? = nil,
            group: Box.GroupMembership.Group? = nil,
            role: Box.GroupMembership.Role? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.user = user
            self.group = group
            self.role = role
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.GroupMembership.User.TypeValue {
    public var description: String { rawValue }
}

extension Box.GroupMembership.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.GroupMembership.Group.TypeValue {
    public var description: String { rawValue }
}

extension Box.GroupMembership.Group.GroupType {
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

extension Box.GroupMembership.Group {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}

extension Box.GroupMembership.Group {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedGroup
        case allUsersGroup
        case other(String)
    }
}

extension Box.GroupMembership.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "admin": .admin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .admin: "admin"
        case .other(let value): value
        }
    }
}

extension Box.GroupMembership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.GroupMembership.User.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.GroupMembership.User.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.GroupMembership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.GroupMembership.Group.TypeValue
        public var name: String?
        public var groupType: Box.GroupMembership.Group.GroupType?

        public init(id: String, name: String? = nil, groupType: Box.GroupMembership.Group.GroupType? = nil) {
            self.id = id
            self.name = name
            self.groupType = groupType
            self.type = .group
        }

        private init(id: String, type: Box.GroupMembership.Group.TypeValue, name: String?, groupType: Box.GroupMembership.Group.GroupType?) {
            self.id = id
            self.type = type
            self.name = name
            self.groupType = groupType
        }
    }
}

extension Box.GroupMembership {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case admin
        case other(String)
    }
}
