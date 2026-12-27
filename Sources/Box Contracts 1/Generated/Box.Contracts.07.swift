public import Box_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func list(fileId: String) async throws(Box.Failure) -> Box.Tasks
        }
    }
}

extension BoxContracts1.Files.Tasks: HTTP.Interface {}

extension BoxContracts1.Files.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "tasks"
    }
}
