public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Invite.TypeValue
        public var invitedTo: Box.Invite.InvitedTo?
        public var actionableBy: Box.UserMini?
        public var invitedBy: Box.UserMini?
        public var status: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var autoRollInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isAutoRollIn: Bool?

        public init(
            id: String,
            invitedTo: Box.Invite.InvitedTo? = nil,
            actionableBy: Box.UserMini? = nil,
            invitedBy: Box.UserMini? = nil,
            status: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            autoRollInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isAutoRollIn: Bool? = nil
        ) {
            self.id = id
            self.invitedTo = invitedTo
            self.actionableBy = actionableBy
            self.invitedBy = invitedBy
            self.status = status
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.autoRollInAt = autoRollInAt
            self.isAutoRollIn = isAutoRollIn
            self.type = .invite
        }

        private init(
            id: String,
            type: Box.Invite.TypeValue,
            invitedTo: Box.Invite.InvitedTo?,
            actionableBy: Box.UserMini?,
            invitedBy: Box.UserMini?,
            status: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            autoRollInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            isAutoRollIn: Bool?
        ) {
            self.id = id
            self.type = type
            self.invitedTo = invitedTo
            self.actionableBy = actionableBy
            self.invitedBy = invitedBy
            self.status = status
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.autoRollInAt = autoRollInAt
            self.isAutoRollIn = isAutoRollIn
        }
    }
}

extension Box.Invite.TypeValue {
    public var description: String { rawValue }
}

extension Box.Invite {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invite
    }
}

extension Box.Invite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvitedTo: Hashable, Sendable, JSON.Coded {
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
