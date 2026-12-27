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

extension BoxContracts1.WebLinks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trash: Trash.Interface, Sendable {
        public protocol Interface {
            func get(webLinkId: String, _ query: BoxContracts1.WebLinks.Trash.Request.GetQuery) async throws(Box.Failure) -> Box.TrashWebLink
            func delete(webLinkId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.WebLinks.Trash: HTTP.Interface {}

extension BoxContracts1.WebLinks.Trash.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/web_links"
        \.webLinkId
        "trash"
        HTTP.Query.form(BoxContracts1.WebLinks.Trash.Request.GetQuery.self)
    }
}

extension BoxContracts1.WebLinks.Trash.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/web_links"
        \.webLinkId
        "trash"
    }
}

extension BoxContracts1.WebLinks.Trash {
    public enum Request {}
}

extension BoxContracts1.WebLinks.Trash.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}
