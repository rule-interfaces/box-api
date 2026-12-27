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
public import JSON
public import JSON_Macros

extension BoxContracts1.Files.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            func create(
                fileId: String,
                _ query: BoxContracts1.Files.Versions.Current.Request.CreateQuery,
                _ request: BoxContracts1.Files.Versions.Current.Request.Create
            ) async throws(Box.Failure) -> Box.FileVersionFull
        }
    }
}

extension BoxContracts1.Files.Versions.Current: HTTP.Interface {}

extension BoxContracts1.Files.Versions.Current.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/files"
        \.fileId
        "versions/current"
        HTTP.Query.form(BoxContracts1.Files.Versions.Current.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts1.Files.Versions.Current.Request.Create.self)
    }
}

extension BoxContracts1.Files.Versions.Current {
    public enum Request {}
}

extension BoxContracts1.Files.Versions.Current.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Versions.Current.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}
