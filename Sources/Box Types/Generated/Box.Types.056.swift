public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMembership: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var user: Box.UserMini?
        public var group: Box.GroupMini?
        public var role: Box.GroupMembership.Role?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            user: Box.UserMini? = nil,
            group: Box.GroupMini? = nil,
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
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case admin
        case other(String)
    }
}
