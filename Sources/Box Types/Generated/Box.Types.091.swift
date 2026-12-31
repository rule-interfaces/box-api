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
        public var user: Box.UserBase?
        public var shieldInformationBarrier: Box.ShieldInformationBarrierBase?
        public var shieldInformationBarrierSegment: Box.ShieldInformationBarrierSegmentMember.ShieldInformationBarrierSegment?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.UserBase?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Box.UserBase?

        public init(
            id: String? = nil,
            type: String? = nil,
            user: Box.UserBase? = nil,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil,
            shieldInformationBarrierSegment: Box.ShieldInformationBarrierSegmentMember.ShieldInformationBarrierSegment? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.UserBase? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Box.UserBase? = nil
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
