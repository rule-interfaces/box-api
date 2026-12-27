public import Box_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Files.UploadSessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parts: Parts.Interface, Sendable {
        public protocol Interface {
            func list(uploadSessionId: String, _ query: BoxContracts1.Files.UploadSessions.Parts.Request.ListQuery) async throws(Box.Failure) -> Box.UploadParts
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Parts: HTTP.Interface {}

extension BoxContracts1.Files.UploadSessions.Parts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/2.0/files/upload_sessions"
        \.uploadSessionId
        "parts"
        HTTP.Query.form(BoxContracts1.Files.UploadSessions.Parts.Request.ListQuery.self)
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.UploadSessions.Parts {
    public enum Request {}
}

extension BoxContracts1.Files.UploadSessions.Parts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}
