public import Box_Types
public import Box_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var current: BoxContracts1.Files.Versions.Current { get }
            func list(fileId: String, _ query: BoxContracts1.Files.Versions.Request.ListQuery) async throws(Box.Failure) -> Box.FileVersions
            func get(fileId: String, fileVersionId: String, _ query: BoxContracts1.Files.Versions.Request.GetQuery) async throws(Box.Failure) -> Box.FileVersionFull
            func update(fileId: String, fileVersionId: String, _ request: BoxContracts1.Files.Versions.Request.Update) async throws(Box.Failure) -> Box.FileVersionFull
            func delete(fileId: String, fileVersionId: String, _ headers: BoxContracts1.Files.Versions.Request.DeleteHeaders) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Files.Versions: HTTP.Interface {}

extension BoxContracts1.Files.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "versions"
        HTTP.Query.form(BoxContracts1.Files.Versions.Request.ListQuery.self)
    }
}

extension BoxContracts1.Files.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "versions"
        \.fileVersionId
        HTTP.Query.form(BoxContracts1.Files.Versions.Request.GetQuery.self)
    }
}

extension BoxContracts1.Files.Versions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/files"
        \.fileId
        "versions"
        \.fileVersionId
        HTTP.Body.json(BoxContracts1.Files.Versions.Request.Update.self)
    }
}

extension BoxContracts1.Files.Versions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/files"
        \.fileId
        "versions"
        \.fileVersionId
        HTTP.Header.record(BoxContracts1.Files.Versions.Request.DeleteHeaders.self)
    }
}

extension BoxContracts1.Files.Versions {
    public enum Request {}
}

extension BoxContracts1.Files.Versions.Request {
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

extension BoxContracts1.Files.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var trashedAt: String?

        public init(trashedAt: String? = nil) {
            self.trashedAt = trashedAt
        }
    }
}

extension BoxContracts1.Files.Versions.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension BoxContracts1.Files.Versions.Request.DeleteHeaders {
    public static var names: [String] { ["if-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Versions.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}
