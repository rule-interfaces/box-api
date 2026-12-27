public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaskAssignments: TaskAssignments.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BoxContracts1.TaskAssignments.Request.Create) async throws(Box.Failure) -> Box.TaskAssignment
            func get(taskAssignmentId: String) async throws(Box.Failure) -> Box.TaskAssignment
            func update(taskAssignmentId: String, _ request: BoxContracts1.TaskAssignments.Request.Update) async throws(Box.Failure) -> Box.TaskAssignment
            func delete(taskAssignmentId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.TaskAssignments: HTTP.Interface {}

extension BoxContracts1.TaskAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/task_assignments"
        HTTP.Body.json(BoxContracts1.TaskAssignments.Request.Create.self)
    }
}

extension BoxContracts1.TaskAssignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/task_assignments"
        \.taskAssignmentId
    }
}

extension BoxContracts1.TaskAssignments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/task_assignments"
        \.taskAssignmentId
        HTTP.Body.json(BoxContracts1.TaskAssignments.Request.Update.self)
    }
}

extension BoxContracts1.TaskAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/task_assignments"
        \.taskAssignmentId
    }
}

extension BoxContracts1.TaskAssignments {
    public enum Request {}
}

extension BoxContracts1.TaskAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var task: BoxContracts1.TaskAssignments.Request.Create.Task
        public var assignTo: BoxContracts1.TaskAssignments.Request.Create.AssignTo

        public init(task: BoxContracts1.TaskAssignments.Request.Create.Task, assignTo: BoxContracts1.TaskAssignments.Request.Create.AssignTo) {
            self.task = task
            self.assignTo = assignTo
        }
    }
}

extension BoxContracts1.TaskAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var resolutionState: BoxContracts1.TaskAssignments.Request.Update.ResolutionState?

        public init(message: String? = nil, resolutionState: BoxContracts1.TaskAssignments.Request.Update.ResolutionState? = nil) {
            self.message = message
            self.resolutionState = resolutionState
        }
    }
}

extension BoxContracts1.TaskAssignments.Request.Create.Task.TypeValue {
    public var description: String { rawValue }
}

extension BoxContracts1.TaskAssignments.Request.Create.Task {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case task
    }
}

extension BoxContracts1.TaskAssignments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: BoxContracts1.TaskAssignments.Request.Create.Task.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .task
        }

        private init(id: String, type: BoxContracts1.TaskAssignments.Request.Create.Task.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension BoxContracts1.TaskAssignments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignTo: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var login: String?

        public init(id: String? = nil, login: String? = nil) {
            self.id = id
            self.login = login
        }
    }
}

extension BoxContracts1.TaskAssignments.Request.Update.ResolutionState {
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

extension BoxContracts1.TaskAssignments.Request.Update {
    public enum ResolutionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case approved
        case rejected
        case other(String)
    }
}
