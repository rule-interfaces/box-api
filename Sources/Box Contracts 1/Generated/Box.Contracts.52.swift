public import Box_Types
public import Box_Types_1
public import Byte
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Avatar: Avatar.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Box.Failure) -> [Byte]
            func create(userId: String, _ request: BoxContracts1.Users.Avatar.Request.Create) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.UserAvatar>
            func delete(userId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Users.Avatar: HTTP.Interface {}

extension BoxContracts1.Users.Avatar.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/users"
        \.userId
        "avatar"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/jpg"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Box.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "jpg"), or: Box.Failure.refusal)
    }
}

extension BoxContracts1.Users.Avatar.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/users"
        \.userId
        "avatar"
        HTTP.Body.multipart(BoxContracts1.Users.Avatar.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Box.UserAvatar.Codec>>, Box.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Box.UserAvatar.coder)), or: Box.Failure.refusal)
    }
}

extension BoxContracts1.Users.Avatar.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/users"
        \.userId
        "avatar"
    }
}

extension BoxContracts1.Users.Avatar {
    public enum Request {}
}

extension BoxContracts1.Users.Avatar.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var pic: HTTP.Body.Multipart.File

        public init(pic: HTTP.Body.Multipart.File) {
            self.pic = pic
        }
    }
}

extension BoxContracts1.Users.Avatar.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let pic = files["pic"]?.first else { return nil }
        self.init(pic: pic)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["pic"] = [pic]
        return parts
    }
}

extension BoxContracts1.Users.Avatar.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
