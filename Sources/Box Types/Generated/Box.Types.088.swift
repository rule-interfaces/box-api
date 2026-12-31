public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierReport: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var shieldInformationBarrier: Box.ShieldInformationBarrierReference?
        public var status: Box.ShieldInformationBarrierReport.Status?
        public var details: Box.ShieldInformationBarrierReportDetails?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Box.UserBase?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            shieldInformationBarrier: Box.ShieldInformationBarrierReference? = nil,
            status: Box.ShieldInformationBarrierReport.Status? = nil,
            details: Box.ShieldInformationBarrierReportDetails? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Box.UserBase? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.shieldInformationBarrier = shieldInformationBarrier
            self.status = status
            self.details = details
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.updatedAt = updatedAt
        }
    }
}

extension Box.ShieldInformationBarrierReport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "error": .error
            case "done": .done
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .error: "error"
        case .done: "done"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Box.ShieldInformationBarrierReport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case error
        case done
        case cancelled
        case other(String)
    }
}
