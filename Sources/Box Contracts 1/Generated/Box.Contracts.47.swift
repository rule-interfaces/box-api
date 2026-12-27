public import Box_Types
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var assignments: BoxContracts1.Tasks.Assignments { get }
            func create(_ request: BoxContracts1.Tasks.Request.Create) async throws(Box.Failure) -> Box.Task
            func get(taskId: String) async throws(Box.Failure) -> Box.Task
            func update(taskId: String, _ request: BoxContracts1.Tasks.Request.Update) async throws(Box.Failure) -> Box.Task
            func delete(taskId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Tasks: HTTP.Interface {}

extension BoxContracts1.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/tasks"
        HTTP.Body.json(BoxContracts1.Tasks.Request.Create.self)
    }
}

extension BoxContracts1.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/tasks"
        \.taskId
    }
}

extension BoxContracts1.Tasks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/tasks"
        \.taskId
        HTTP.Body.json(BoxContracts1.Tasks.Request.Update.self)
    }
}

extension BoxContracts1.Tasks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/tasks"
        \.taskId
    }
}

extension BoxContracts1.Tasks {
    public enum Request {}
}

extension BoxContracts1.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var item: BoxContracts1.Tasks.Request.Create.Item
        public var action: BoxContracts1.Tasks.Request.Create.Action?
        public var message: String?
        public var dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completionRule: BoxContracts1.Tasks.Request.Create.CompletionRule?

        public init(
            item: BoxContracts1.Tasks.Request.Create.Item,
            action: BoxContracts1.Tasks.Request.Create.Action? = nil,
            message: String? = nil,
            dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completionRule: BoxContracts1.Tasks.Request.Create.CompletionRule? = nil
        ) {
            self.item = item
            self.action = action
            self.message = message
            self.dueAt = dueAt
            self.completionRule = completionRule
        }
    }
}

extension BoxContracts1.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: BoxContracts1.Tasks.Request.Update.Action?
        public var message: String?
        public var dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completionRule: BoxContracts1.Tasks.Request.Update.CompletionRule?

        public init(
            action: BoxContracts1.Tasks.Request.Update.Action? = nil,
            message: String? = nil,
            dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completionRule: BoxContracts1.Tasks.Request.Update.CompletionRule? = nil
        ) {
            self.action = action
            self.message = message
            self.dueAt = dueAt
            self.completionRule = completionRule
        }
    }
}

extension BoxContracts1.Tasks.Request.Create.Action {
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

extension BoxContracts1.Tasks.Request.Create.CompletionRule {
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

extension BoxContracts1.Tasks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension BoxContracts1.Tasks.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case complete
        case other(String)
    }
}

extension BoxContracts1.Tasks.Request.Create {
    public enum CompletionRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAssignees
        case anyAssignee
        case other(String)
    }
}

extension BoxContracts1.Tasks.Request.Update.Action {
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

extension BoxContracts1.Tasks.Request.Update.CompletionRule {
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

extension BoxContracts1.Tasks.Request.Update {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case complete
        case other(String)
    }
}

extension BoxContracts1.Tasks.Request.Update {
    public enum CompletionRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAssignees
        case anyAssignee
        case other(String)
    }
}
