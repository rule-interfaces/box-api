public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var item: Box.FileMini?
        public var assignedTo: Box.UserMini?
        public var message: String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var remindedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resolutionState: Box.TaskAssignment.ResolutionState?
        public var assignedBy: Box.UserMini?

        public init(
            id: String? = nil,
            type: String? = nil,
            item: Box.FileMini? = nil,
            assignedTo: Box.UserMini? = nil,
            message: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            remindedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolutionState: Box.TaskAssignment.ResolutionState? = nil,
            assignedBy: Box.UserMini? = nil
        ) {
            self.id = id
            self.type = type
            self.item = item
            self.assignedTo = assignedTo
            self.message = message
            self.completedAt = completedAt
            self.assignedAt = assignedAt
            self.remindedAt = remindedAt
            self.resolutionState = resolutionState
            self.assignedBy = assignedBy
        }
    }
}

extension Box.TaskAssignment.ResolutionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "incomplete": .incomplete
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Box.TaskAssignment {
    public enum ResolutionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case approved
        case rejected
        case other(String)
    }
}
