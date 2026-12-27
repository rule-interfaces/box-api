public import Box_Types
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
    public struct Collaborations: Collaborations.Interface, Sendable {
        public protocol Interface {
            func get(folderId: String, _ query: BoxContracts1.Folders.Collaborations.Request.GetQuery) async throws(Box.Failure) -> Box.Collaborations
        }
    }
}

extension BoxContracts1.Folders.Collaborations: HTTP.Interface {}

extension BoxContracts1.Folders.Collaborations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/folders"
        \.folderId
        "collaborations"
        HTTP.Query.form(BoxContracts1.Folders.Collaborations.Request.GetQuery.self)
    }
}

extension BoxContracts1.Folders.Collaborations {
    public enum Request {}
}

extension BoxContracts1.Folders.Collaborations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?
        public var limit: Int64?
        public var marker: String?

        public init(fields: Box.Joined<String>? = nil, limit: Int64? = nil, marker: String? = nil) {
            self.fields = fields
            self.limit = limit
            self.marker = marker
        }
    }
}
