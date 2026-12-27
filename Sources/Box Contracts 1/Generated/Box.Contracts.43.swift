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

extension BoxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func get(commentId: String, _ query: BoxContracts1.Comments.Request.GetQuery) async throws(Box.Failure) -> Box.CommentFull
            func update(commentId: String, _ query: BoxContracts1.Comments.Request.UpdateQuery, _ request: BoxContracts1.Comments.Request.Update) async throws(Box.Failure) -> Box.CommentFull
            func delete(commentId: String) async throws(Box.Failure)
            func create(_ query: BoxContracts1.Comments.Request.CreateQuery, _ request: BoxContracts1.Comments.Request.Create) async throws(Box.Failure) -> Box.CommentFull
        }
    }
}

extension BoxContracts1.Comments: HTTP.Interface {}

extension BoxContracts1.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/comments"
        \.commentId
        HTTP.Query.form(BoxContracts1.Comments.Request.GetQuery.self)
    }
}

extension BoxContracts1.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/comments"
        \.commentId
        HTTP.Query.form(BoxContracts1.Comments.Request.UpdateQuery.self)
        HTTP.Body.json(BoxContracts1.Comments.Request.Update.self)
    }
}

extension BoxContracts1.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/comments"
        \.commentId
    }
}

extension BoxContracts1.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/comments"
        HTTP.Query.form(BoxContracts1.Comments.Request.CreateQuery.self)
        HTTP.Body.json(BoxContracts1.Comments.Request.Create.self)
    }
}

extension BoxContracts1.Comments {
    public enum Request {}
}

extension BoxContracts1.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension BoxContracts1.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var item: BoxContracts1.Comments.Request.Create.Item
        public var taggedMessage: String?

        public init(message: String, item: BoxContracts1.Comments.Request.Create.Item, taggedMessage: String? = nil) {
            self.message = message
            self.item = item
            self.taggedMessage = taggedMessage
        }
    }
}

extension BoxContracts1.Comments.Request.Create.Item.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "comment": .comment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .comment: "comment"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.Comments.Request.Create.Item {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case comment
        case other(String)
    }
}

extension BoxContracts1.Comments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: BoxContracts1.Comments.Request.Create.Item.TypeValue

        public init(id: String, type: BoxContracts1.Comments.Request.Create.Item.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}
