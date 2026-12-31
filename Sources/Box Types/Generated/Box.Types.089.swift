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
        public var createdBy: Box.UserBase?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Box.UserBase?

        public init(
            id: String? = nil,
            type: String? = nil,
            shieldInformationBarrier: Box.ShieldInformationBarrierBase? = nil,
            name: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.UserBase? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Box.UserBase? = nil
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
