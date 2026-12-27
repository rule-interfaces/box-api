public import Box_Types
public import Box_Types_1
public import Byte
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(
                fileId: String,
                _ query: BoxContracts1.Files.Content.Request.GetQuery,
                _ headers: BoxContracts1.Files.Content.Request.GetHeaders
            ) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts1.Files.Content.Reply.GetHeaders, BoxContracts1.Files.Content.Reply.GetReply>
            func uploadVersion(
                fileId: String,
                _ query: BoxContracts1.Files.Content.Request.UploadVersionQuery,
                _ headers: BoxContracts1.Files.Content.Request.UploadVersionHeaders,
                _ request: BoxContracts1.Files.Content.Request.UploadVersion
            ) async throws(Box.Failure) -> Box.Files
            func upload(
                _ query: BoxContracts1.Files.Content.Request.UploadQuery,
                _ headers: BoxContracts1.Files.Content.Request.UploadHeaders,
                _ request: BoxContracts1.Files.Content.Request.Upload
            ) async throws(Box.Failure) -> Box.Files
            func options(_ request: BoxContracts1.Files.Content.Request.Options) async throws(Box.Failure) -> Box.UploadUrl
        }
    }
}

extension BoxContracts1.Files.Content: HTTP.Interface {}

extension BoxContracts1.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "content"
        HTTP.Query.form(BoxContracts1.Files.Content.Request.GetQuery.self)
        HTTP.Header.record(BoxContracts1.Files.Content.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BoxContracts1.Files.Content.Reply.GetHeaders>, HTTP.Reply.Cases<BoxContracts1.Files.Content.Reply.GetReply>>,
            Box.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(BoxContracts1.Files.Content.Reply.GetHeaders.self), BoxContracts1.Files.Content.Reply.GetReply.coder, redirects: true), or: Box.Failure.refusal)
    }
}

extension BoxContracts1.Files.Content.UploadVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/files"
        \.fileId
        "content"
        HTTP.Query.form(BoxContracts1.Files.Content.Request.UploadVersionQuery.self)
        HTTP.Header.record(BoxContracts1.Files.Content.Request.UploadVersionHeaders.self)
        HTTP.Body.multipart(BoxContracts1.Files.Content.Request.UploadVersion.self)
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.Content.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/files/content"
        HTTP.Query.form(BoxContracts1.Files.Content.Request.UploadQuery.self)
        HTTP.Header.record(BoxContracts1.Files.Content.Request.UploadHeaders.self)
        HTTP.Body.multipart(BoxContracts1.Files.Content.Request.Upload.self)
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.Content.Options: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "2.0/files/content"
        HTTP.Body.json(BoxContracts1.Files.Content.Request.Options.self)
    }
}

extension BoxContracts1.Files.Content {
    public enum Request {}
}

extension BoxContracts1.Files.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var version: String?
        public var accessToken: String?

        public init(version: String? = nil, accessToken: String? = nil) {
            self.version = version
            self.accessToken = accessToken
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?
        public var boxapi: String?

        public init(range: String? = nil, boxapi: String? = nil) {
            self.range = range
            self.boxapi = boxapi
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadVersionQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    public struct UploadVersionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?
        public var contentMd5: String?

        public init(ifMatch: String? = nil, contentMd5: String? = nil) {
            self.ifMatch = ifMatch
            self.contentMd5 = contentMd5
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    public struct UploadVersion: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var attributes: Box.Encoded<BoxContracts1.Files.Content.Request.UploadVersion.Values.Attributes>

        public init(file: HTTP.Body.Multipart.File, attributes: Box.Encoded<BoxContracts1.Files.Content.Request.UploadVersion.Values.Attributes>) {
            self.file = file
            self.attributes = attributes
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UploadQuery: Hashable, Sendable, Form.Coded {
        public var fields: Box.Joined<String>?

        public init(fields: Box.Joined<String>? = nil) {
            self.fields = fields
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    public struct UploadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentMd5: String?

        public init(contentMd5: String? = nil) {
            self.contentMd5 = contentMd5
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var attributes: Box.Encoded<BoxContracts1.Files.Content.Request.Upload.Values.Attributes>

        public init(file: HTTP.Body.Multipart.File, attributes: Box.Encoded<BoxContracts1.Files.Content.Request.Upload.Values.Attributes>) {
            self.file = file
            self.attributes = attributes
        }
    }
}

extension BoxContracts1.Files.Content.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var size: Int32?
        public var parent: BoxContracts1.Files.Content.Request.Options.Parent?

        public init(name: String? = nil, size: Int32? = nil, parent: BoxContracts1.Files.Content.Request.Options.Parent? = nil) {
            self.name = name
            self.size = size
            self.parent = parent
        }
    }
}

extension BoxContracts1.Files.Content {
    public enum Reply {}
}

extension BoxContracts1.Files.Content.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: Int64?
        public var location: String?

        public init(retryAfter: Int64? = nil, location: String? = nil) {
            self.retryAfter = retryAfter
            self.location = location
        }
    }
}

extension BoxContracts1.Files.Content.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok([Byte])
        case accepted
        case status302
    }
}

extension BoxContracts1.Files.Content.Request.GetHeaders {
    public static var names: [String] { ["range", "boxapi"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range, boxapi: values.boxapi)
    }

    public var values: Values { .init(range: range, boxapi: boxapi) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Content.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var range: String?
        public var boxapi: String?

        public init(range: String? = nil, boxapi: String? = nil) {
            self.range = range
            self.boxapi = boxapi
        }
    }
}

extension BoxContracts1.Files.Content.Reply.GetHeaders {
    public static var names: [String] { ["Retry-After", "Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter, location: values.location)
    }

    public var values: Values { .init(retryAfter: retryAfter, location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Content.Reply.GetHeaders {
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

extension BoxContracts1.Files.Content.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<BoxContracts1.Files.Content.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.Octets().parse(&reply))
                case 202: .accepted
                case 302: .status302
                default: throw .malformed
                }
            },
            writing: { (value: BoxContracts1.Files.Content.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.Octets().serialize(value, into: &reply)
                case (.accepted, 202): break
                case (.status302, 302): break
                default: throw .unprintable
                }
            }
        )
    }
}

extension BoxContracts1.Files.Content.Request.UploadVersionHeaders {
    public static var names: [String] { ["if-match", "content-md5"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch, contentMd5: values.contentMd5)
    }

    public var values: Values { .init(ifMatch: ifMatch, contentMd5: contentMd5) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Content.Request.UploadVersionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("if-match")
        public var ifMatch: String?
        @Named("content-md5")
        public var contentMd5: String?

        public init(ifMatch: String? = nil, contentMd5: String? = nil) {
            self.ifMatch = ifMatch
            self.contentMd5 = contentMd5
        }
    }
}

extension BoxContracts1.Files.Content.Request.UploadVersion.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.contentModifiedAt = contentModifiedAt
        }
    }
}

extension BoxContracts1.Files.Content.Request.UploadVersion {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, attributes: values.attributes)
    }

    public var values: Values { .init(attributes: attributes) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }

    public static var contentTypes: [String: String] { ["attributes": "application/json"] }
}

extension BoxContracts1.Files.Content.Request.UploadVersion {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var attributes: Box.Encoded<BoxContracts1.Files.Content.Request.UploadVersion.Values.Attributes>

        public init(attributes: Box.Encoded<BoxContracts1.Files.Content.Request.UploadVersion.Values.Attributes>) {
            self.attributes = attributes
        }
    }
}

extension BoxContracts1.Files.Content.Request.UploadHeaders {
    public static var names: [String] { ["content-md5"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentMd5: values.contentMd5)
    }

    public var values: Values { .init(contentMd5: contentMd5) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.Content.Request.UploadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("content-md5")
        public var contentMd5: String?

        public init(contentMd5: String? = nil) {
            self.contentMd5 = contentMd5
        }
    }
}

extension BoxContracts1.Files.Content.Request.Upload.Values.Attributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension BoxContracts1.Files.Content.Request.Upload.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parent: BoxContracts1.Files.Content.Request.Upload.Values.Attributes.Parent
        public var contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            parent: BoxContracts1.Files.Content.Request.Upload.Values.Attributes.Parent,
            contentCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            contentModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.parent = parent
            self.contentCreatedAt = contentCreatedAt
            self.contentModifiedAt = contentModifiedAt
        }
    }
}

extension BoxContracts1.Files.Content.Request.Upload {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, attributes: values.attributes)
    }

    public var values: Values { .init(attributes: attributes) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }

    public static var contentTypes: [String: String] { ["attributes": "application/json"] }
}

extension BoxContracts1.Files.Content.Request.Upload {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var attributes: Box.Encoded<BoxContracts1.Files.Content.Request.Upload.Values.Attributes>

        public init(attributes: Box.Encoded<BoxContracts1.Files.Content.Request.Upload.Values.Attributes>) {
            self.attributes = attributes
        }
    }
}

extension BoxContracts1.Files.Content.Request.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
