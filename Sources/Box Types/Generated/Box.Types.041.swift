public import Box_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierSegment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?
        public var name: String?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.ShieldInformationBarrierSegment.CreatedBy?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Box.ShieldInformationBarrierSegment.UpdatedBy?

        public init(
            id: String? = nil,
            type: String? = nil,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil,
            name: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.ShieldInformationBarrierSegment.CreatedBy? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Box.ShieldInformationBarrierSegment.UpdatedBy? = nil
        ) {
            self.id = id
            self.type = type
            self.shieldInformationBarrier = shieldInformationBarrier
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Box.ShieldInformationBarrierSegment.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrierSegment.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrierSegment.UpdatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.ShieldInformationBarrierSegment.UpdatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.ShieldInformationBarrierSegment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrierSegment.CreatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrierSegment.CreatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.ShieldInformationBarrierSegment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.ShieldInformationBarrierSegment.UpdatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.ShieldInformationBarrierSegment.UpdatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}
