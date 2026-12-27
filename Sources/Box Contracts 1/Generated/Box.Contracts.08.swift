public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trash: Trash.Interface, Sendable {
        public protocol Interface {
            func get(fileId: String, _ query: BoxContracts1.Files.Trash.Request.GetQuery) async throws(Box.Failure) -> Box.TrashFile
            func delete(fileId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Files.Trash: HTTP.Interface {}

extension BoxContracts1.Files.Trash.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "trash"
        HTTP.Query.form(BoxContracts1.Files.Trash.Request.GetQuery.self)
    }
}

extension BoxContracts1.Files.Trash.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/files"
        \.fileId
        "trash"
    }
}

extension BoxContracts1.Files.Trash {
    public enum Request {}
}

extension BoxContracts1.Files.Trash.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}
