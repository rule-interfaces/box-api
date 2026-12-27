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
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func list(fileId: String, _ query: BoxContracts1.Files.Comments.Request.ListQuery) async throws(Box.Failure) -> Box.Comments
        }
    }
}

extension BoxContracts1.Files.Comments: HTTP.Interface {}

extension BoxContracts1.Files.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "comments"
        HTTP.Query.form(BoxContracts1.Files.Comments.Request.ListQuery.self)
    }
}

extension BoxContracts1.Files.Comments {
    public enum Request {}
}

extension BoxContracts1.Files.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var limit: Int64?
        public var offset: Int64?

        public init(fields: Box.Joined<String>? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.fields = fields
            self.limit = limit
            self.offset = offset
        }
    }
}
