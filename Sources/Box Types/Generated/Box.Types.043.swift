public import Box_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierSegmentMember: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var user: Box.ShieldInformationBarrierSegmentMember.User?
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?
        public var shieldInformationBarrierSegment: Box.ShieldInformationBarrierSegmentMember.ShieldInformationBarrierSegment?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.ShieldInformationBarrierSegmentMember.CreatedBy?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Box.ShieldInformationBarrierSegmentMember.UpdatedBy?

        public init(
            id: String? = nil,
            type: String? = nil,
            user: Box.ShieldInformationBarrierSegmentMember.User? = nil,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil,
            shieldInformationBarrierSegment: Box.ShieldInformationBarrierSegmentMember.ShieldInformationBarrierSegment? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.ShieldInformationBarrierSegmentMember.CreatedBy? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Box.ShieldInformationBarrierSegmentMember.UpdatedBy? = nil
        ) {
            self.id = id
            self.type = type
            self.user = user
            self.shieldInformationBarrier = shieldInformationBarrier
            self.shieldInformationBarrierSegment = shieldInformationBarrierSegment
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Box.ShieldInformationBarrierSegmentMember.User.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrierSegmentMember.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrierSegmentMember.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrierSegmentMember.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrierSegmentMember.UpdatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrierSegmentMember.UpdatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrierSegmentMember {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrierSegmentMember.User.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrierSegmentMember.User.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.ShieldInformationBarrierSegmentMember {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierSegment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.ShieldInformationBarrierSegmentMember {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrierSegmentMember.CreatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrierSegmentMember.CreatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.ShieldInformationBarrierSegmentMember {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrierSegmentMember.UpdatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrierSegmentMember.UpdatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}
