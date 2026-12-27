public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupFull: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.GroupFull.TypeValue
        public var name: String?
        public var groupType: Box.GroupFull.GroupType?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var provenance: String?
        public var externalSyncIdentifier: String?
        public var description: String?
        public var invitabilityLevel: Box.GroupFull.InvitabilityLevel?
        public var memberViewabilityLevel: Box.GroupFull.MemberViewabilityLevel?
        public var permissions: Box.GroupFull.Permissions?

        public init(
            id: String,
            name: String? = nil,
            groupType: Box.GroupFull.GroupType? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            provenance: String? = nil,
            externalSyncIdentifier: String? = nil,
            description: String? = nil,
            invitabilityLevel: Box.GroupFull.InvitabilityLevel? = nil,
            memberViewabilityLevel: Box.GroupFull.MemberViewabilityLevel? = nil,
            permissions: Box.GroupFull.Permissions? = nil
        ) {
            self.id = id
            self.name = name
            self.groupType = groupType
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.provenance = provenance
            self.externalSyncIdentifier = externalSyncIdentifier
            self.description = description
            self.invitabilityLevel = invitabilityLevel
            self.memberViewabilityLevel = memberViewabilityLevel
            self.permissions = permissions
            self.type = .group
        }

        private init(
            id: String,
            type: Box.GroupFull.TypeValue,
            name: String?,
            groupType: Box.GroupFull.GroupType?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            provenance: String?,
            externalSyncIdentifier: String?,
            description: String?,
            invitabilityLevel: Box.GroupFull.InvitabilityLevel?,
            memberViewabilityLevel: Box.GroupFull.MemberViewabilityLevel?,
            permissions: Box.GroupFull.Permissions?
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.groupType = groupType
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.provenance = provenance
            self.externalSyncIdentifier = externalSyncIdentifier
            self.description = description
            self.invitabilityLevel = invitabilityLevel
            self.memberViewabilityLevel = memberViewabilityLevel
            self.permissions = permissions
        }
    }
}

extension Box.GroupFull.TypeValue {
    public var description: String { rawValue }
}

extension Box.GroupFull.GroupType {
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

extension Box.GroupFull.InvitabilityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admins_only": .adminsOnly
            case "admins_and_members": .adminsAndMembers
            case "all_managed_users": .allManagedUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminsOnly: "admins_only"
        case .adminsAndMembers: "admins_and_members"
        case .allManagedUsers: "all_managed_users"
        case .other(let value): value
        }
    }
}

extension Box.GroupFull.MemberViewabilityLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admins_only": .adminsOnly
            case "admins_and_members": .adminsAndMembers
            case "all_managed_users": .allManagedUsers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adminsOnly: "admins_only"
        case .adminsAndMembers: "admins_and_members"
        case .allManagedUsers: "all_managed_users"
        case .other(let value): value
        }
    }
}

extension Box.GroupFull {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}

extension Box.GroupFull {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedGroup
        case allUsersGroup
        case other(String)
    }
}

extension Box.GroupFull {
    public enum InvitabilityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminsOnly
        case adminsAndMembers
        case allManagedUsers
        case other(String)
    }
}

extension Box.GroupFull {
    public enum MemberViewabilityLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adminsOnly
        case adminsAndMembers
        case allManagedUsers
        case other(String)
    }
}

extension Box.GroupFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var canInviteAsCollaborator: Bool?

        public init(canInviteAsCollaborator: Bool? = nil) {
            self.canInviteAsCollaborator = canInviteAsCollaborator
        }
    }
}
