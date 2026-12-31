public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var item: Box.FileMini?
        public var dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var action: Box.Task.Action?
        public var message: String?
        public var taskAssignmentCollection: Box.TaskAssignments?
        public var isCompleted: Bool?
        public var createdBy: Box.UserMini?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completionRule: Box.Task.CompletionRule?

        public init(
            id: String? = nil,
            type: String? = nil,
            item: Box.FileMini? = nil,
            dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            action: Box.Task.Action? = nil,
            message: String? = nil,
            taskAssignmentCollection: Box.TaskAssignments? = nil,
            isCompleted: Bool? = nil,
            createdBy: Box.UserMini? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completionRule: Box.Task.CompletionRule? = nil
        ) {
            self.id = id
            self.type = type
            self.item = item
            self.dueAt = dueAt
            self.action = action
            self.message = message
            self.taskAssignmentCollection = taskAssignmentCollection
            self.isCompleted = isCompleted
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.completionRule = completionRule
        }
    }
}

extension Box.Task.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "review": .review
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .review: "review"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Box.Task.CompletionRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all_assignees": .allAssignees
            case "any_assignee": .anyAssignee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAssignees: "all_assignees"
        case .anyAssignee: "any_assignee"
        case .other(let value): value
        }
    }
}

extension Box.Task {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case complete
        case other(String)
    }
}

extension Box.Task {
    public enum CompletionRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAssignees
        case anyAssignee
        case other(String)
    }
}
