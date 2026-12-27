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

extension BoxContracts1.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trash: Trash.Interface, Sendable {
        public protocol Interface {
            var items: BoxContracts1.Folders.Trash.Items { get }
            func get(folderId: String, _ query: BoxContracts1.Folders.Trash.Request.GetQuery) async throws(Box.Failure) -> Box.TrashFolder
            func delete(folderId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Folders.Trash: HTTP.Interface {}

extension BoxContracts1.Folders.Trash.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/folders"
        \.folderId
        "trash"
        HTTP.Query.form(BoxContracts1.Folders.Trash.Request.GetQuery.self)
    }
}

extension BoxContracts1.Folders.Trash.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/folders"
        \.folderId
        "trash"
    }
}

extension BoxContracts1.Folders.Trash {
    public enum Request {}
}

extension BoxContracts1.Folders.Trash.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}
