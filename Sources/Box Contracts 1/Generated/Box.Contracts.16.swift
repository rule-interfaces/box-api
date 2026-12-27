public import Box_Types
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThumbnailJpg: ThumbnailJpg.Interface, Sendable {
        public protocol Interface {
            func get(
                fileId: String,
                _ query: BoxContracts1.Files.ThumbnailJpg.Request.GetQuery
            ) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts1.Files.ThumbnailJpg.Reply.GetHeaders, BoxContracts1.Files.ThumbnailJpg.Reply.GetReply>
        }
    }
}

extension BoxContracts1.Files.ThumbnailJpg: HTTP.Interface {}

extension BoxContracts1.Files.ThumbnailJpg.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "thumbnail.jpg"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/jpg"))
        HTTP.Query.form(BoxContracts1.Files.ThumbnailJpg.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BoxContracts1.Files.ThumbnailJpg.Reply.GetHeaders>, HTTP.Reply.Cases<BoxContracts1.Files.ThumbnailJpg.Reply.GetReply>>,
            Box.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(BoxContracts1.Files.ThumbnailJpg.Reply.GetHeaders.self), BoxContracts1.Files.ThumbnailJpg.Reply.GetReply.coder, redirects: true),
            or: Box.Failure.refusal
        )
    }
}

extension BoxContracts1.Files.ThumbnailJpg {
    public enum Request {}
}

extension BoxContracts1.Files.ThumbnailJpg.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var minHeight: Int64?
        public var minWidth: Int64?
        public var maxHeight: Int64?
        public var maxWidth: Int64?

        public init(minHeight: Int64? = nil, minWidth: Int64? = nil, maxHeight: Int64? = nil, maxWidth: Int64? = nil) {
            self.minHeight = minHeight
            self.minWidth = minWidth
            self.maxHeight = maxHeight
            self.maxWidth = maxWidth
        }
    }
}

extension BoxContracts1.Files.ThumbnailJpg {
    public enum Reply {}
}

extension BoxContracts1.Files.ThumbnailJpg.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: Int64?
        public var location: String?

        public init(retryAfter: Int64? = nil, location: String? = nil) {
            self.retryAfter = retryAfter
            self.location = location
        }
    }
}

extension BoxContracts1.Files.ThumbnailJpg.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok([Byte])
        case accepted
        case status302
    }
}

extension BoxContracts1.Files.ThumbnailJpg.Reply.GetHeaders {
    public static var names: [String] { ["Retry-After", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter, location: values.location)
    }

    public var values: Values { .init(retryAfter: retryAfter, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.ThumbnailJpg.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Retry-After")
        public var retryAfter: Int64?
        @Named("Location")
        public var location: String?

        public init(retryAfter: Int64? = nil, location: String? = nil) {
            self.retryAfter = retryAfter
            self.location = location
        }
    }
}

extension BoxContracts1.Files.ThumbnailJpg.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<BoxContracts1.Files.ThumbnailJpg.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.Octets(type: "image", subtype: "jpg").parse(&reply))
                case 202: .accepted
                case 302: .status302
                default: throw .malformed
                }
            },
            writing: { (value: BoxContracts1.Files.ThumbnailJpg.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.Octets(type: "image", subtype: "jpg").serialize(value, into: &reply)
                case (.accepted, 202): break
                case (.status302, 302): break
                default: throw .unprintable
                }
            }
        )
    }
}
