public import Box_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierSegmentRestriction: Hashable, Sendable, JSON.Coded {
        public var shieldInformationBarrierSegment: Box.ShieldInformationBarrierSegmentRestriction.ShieldInformationBarrierSegment
        public var restrictedSegment: Box.ShieldInformationBarrierSegmentRestriction.RestrictedSegment
        public var type: String?
        public var id: String?
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.ShieldInformationBarrierSegmentRestriction.CreatedBy?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Box.ShieldInformationBarrierSegmentRestriction.UpdatedBy?

        public init(
            shieldInformationBarrierSegment: Box.ShieldInformationBarrierSegmentRestriction.ShieldInformationBarrierSegment,
            restrictedSegment: Box.ShieldInformationBarrierSegmentRestriction.RestrictedSegment,
            type: String? = nil,
            id: String? = nil,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.ShieldInformationBarrierSegmentRestriction.CreatedBy? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Box.ShieldInformationBarrierSegmentRestriction.UpdatedBy? = nil
        ) {
            self.shieldInformationBarrierSegment = shieldInformationBarrierSegment
            self.restrictedSegment = restrictedSegment
            self.type = type
            self.id = id
            self.shieldInformationBarrier = shieldInformationBarrier
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Box.ShieldInformationBarrierSegmentRestriction.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrierSegmentRestriction.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrierSegmentRestriction.UpdatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrierSegmentRestriction.UpdatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrierSegmentRestriction {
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

extension Box.ShieldInformationBarrierSegmentRestriction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictedSegment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.ShieldInformationBarrierSegmentRestriction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrierSegmentRestriction.CreatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrierSegmentRestriction.CreatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.ShieldInformationBarrierSegmentRestriction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrierSegmentRestriction.UpdatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrierSegmentRestriction.UpdatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}
