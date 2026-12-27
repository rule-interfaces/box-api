public import Box_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            func list(taskId: String) async throws(Box.Failure) -> Box.TaskAssignments
        }
    }
}

extension BoxContracts1.Tasks.Assignments: HTTP.Interface {}

extension BoxContracts1.Tasks.Assignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/tasks"
        \.taskId
        "assignments"
    }
}
