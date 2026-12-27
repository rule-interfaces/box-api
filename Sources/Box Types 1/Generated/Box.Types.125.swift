public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMini: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.GroupMini.TypeValue
        public var name: String?
        public var groupType: Box.GroupMini.GroupType?

        public init(id: String, name: String? = nil, groupType: Box.GroupMini.GroupType? = nil) {
            self.id = id
            self.name = name
            self.groupType = groupType
            self.type = .group
        }

        private init(id: String, type: Box.GroupMini.TypeValue, name: String?, groupType: Box.GroupMini.GroupType?) {
            self.id = id
            self.type = type
            self.name = name
            self.groupType = groupType
        }
    }
}

extension Box.GroupMini.TypeValue {
    public var description: String { rawValue }
}

extension Box.GroupMini.GroupType {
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

extension Box.GroupMini {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}

extension Box.GroupMini {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedGroup
        case allUsersGroup
        case other(String)
    }
}
