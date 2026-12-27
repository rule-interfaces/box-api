public import Box_Types
public import Box_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            var global: BoxContracts1.Files.Metadata.Global { get }
            func get(fileId: String, _ query: BoxContracts1.Files.Metadata.Request.GetFileIdQuery) async throws(Box.Failure) -> Box.Metadatas
            func get(fileId: String, scope: String, templateKey: String, _ query: BoxContracts1.Files.Metadata.Request.GetFileIdScopeQuery) async throws(Box.Failure) -> Box.MetadataFull
            func create(fileId: String, scope: String, templateKey: String, _ request: [String: JSON]) async throws(Box.Failure) -> Box.MetadataFull
            func update(fileId: String, scope: String, templateKey: String, _ request: [BoxContracts1.Files.Metadata.Request.UpdateBody]) async throws(Box.Failure) -> Box.MetadataFull
            func delete(fileId: String, scope: String, templateKey: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Files.Metadata: HTTP.Interface {}

extension BoxContracts1.Files.Metadata.GetFileIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "metadata"
        HTTP.Query.form(BoxContracts1.Files.Metadata.Request.GetFileIdQuery.self)
    }
}

extension BoxContracts1.Files.Metadata.GetFileIdScope: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("2.0/files/{}/metadata/global/boxSkillsCards")
        "2.0/files"
        \.fileId
        "metadata"
        \.scope
        \.templateKey
        HTTP.Query.form(BoxContracts1.Files.Metadata.Request.GetFileIdScopeQuery.self)
    }
}

extension BoxContracts1.Files.Metadata.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("2.0/files/{}/metadata/global/boxSkillsCards")
        "2.0/files"
        \.fileId
        "metadata"
        \.scope
        \.templateKey
        HTTP.Body.json([String: JSON].self)
    }
}

extension BoxContracts1.Files.Metadata.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("2.0/files/{}/metadata/global/boxSkillsCards")
        "2.0/files"
        \.fileId
        "metadata"
        \.scope
        \.templateKey
        HTTP.Body.json([BoxContracts1.Files.Metadata.Request.UpdateBody].self, type: "application", subtype: "json-patch+json")
    }
}

extension BoxContracts1.Files.Metadata.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("2.0/files/{}/metadata/global/boxSkillsCards")
        "2.0/files"
        \.fileId
        "metadata"
        \.scope
        \.templateKey
    }
}

extension BoxContracts1.Files.Metadata {
    public enum Request {}
}

extension BoxContracts1.Files.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFileIdQuery: Hashable, Sendable, Form.Coded {
        public var view: String?

        public init(view: String? = nil) {
            self.view = view
        }
    }
}

extension BoxContracts1.Files.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetFileIdScopeQuery: Hashable, Sendable, Form.Coded {
        public var view: String?

        public init(view: String? = nil) {
            self.view = view
        }
    }
}

extension BoxContracts1.Files.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var op: BoxContracts1.Files.Metadata.Request.UpdateBody.Op?
        public var path: String?
        public var value: Box.MetadataInstanceValue?
        public var from: String?

        public init(op: BoxContracts1.Files.Metadata.Request.UpdateBody.Op? = nil, path: String? = nil, value: Box.MetadataInstanceValue? = nil, from: String? = nil) {
            self.op = op
            self.path = path
            self.value = value
            self.from = from
        }
    }
}

extension BoxContracts1.Files.Metadata.Request.UpdateBody.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "replace": .replace
            case "remove": .remove
            case "test": .test
            case "move": .move
            case "copy": .copy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .replace: "replace"
        case .remove: "remove"
        case .test: "test"
        case .move: "move"
        case .copy: "copy"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Files.Metadata.Request.UpdateBody {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case replace
        case remove
        case test
        case move
        case copy
        case other(String)
    }
}
