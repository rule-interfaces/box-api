public import Box_Types
public import Box_Types_1
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadSessions: UploadSessions.Interface, Sendable {
        public protocol Interface {
            var parts: BoxContracts1.Files.UploadSessions.Parts { get }
            func create(_ request: BoxContracts1.Files.UploadSessions.Request.Create) async throws(Box.Failure) -> Box.UploadSession
            func get(uploadSessionId: String) async throws(Box.Failure) -> Box.UploadSession
            func uploadPart(uploadSessionId: String, _ headers: BoxContracts1.Files.UploadSessions.Request.UploadPartHeaders, _ request: [Byte]) async throws(Box.Failure) -> Box.UploadedPart
            func delete(uploadSessionId: String) async throws(Box.Failure)
            func plan(uploadSessionId: String, _ request: BoxContracts1.Files.UploadSessions.Request.Plan) async throws(Box.Failure) -> Box.UploadSessionPlanResponse
            func commit(
                uploadSessionId: String,
                _ headers: BoxContracts1.Files.UploadSessions.Request.CommitHeaders,
                _ request: BoxContracts1.Files.UploadSessions.Request.Commit
            ) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts1.Files.UploadSessions.Reply.CommitHeaders, BoxContracts1.Files.UploadSessions.Reply.CommitReply>
        }
    }
}

extension BoxContracts1.Files.UploadSessions: HTTP.Interface {}

extension BoxContracts1.Files.UploadSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/files/upload_sessions"
        HTTP.Body.json(BoxContracts1.Files.UploadSessions.Request.Create.self)
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.UploadSessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/2.0/files/upload_sessions"
        \.uploadSessionId
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.UploadSessions.UploadPart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/2.0/files/upload_sessions"
        \.uploadSessionId
        HTTP.Header.record(BoxContracts1.Files.UploadSessions.Request.UploadPartHeaders.self)
        HTTP.Body.Coded(HTTP.Body.Octets())
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.UploadSessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/2.0/files/upload_sessions"
        \.uploadSessionId
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.UploadSessions.Plan: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/files/upload_sessions"
        \.uploadSessionId
        "plan"
        HTTP.Body.json(BoxContracts1.Files.UploadSessions.Request.Plan.self)
        HTTP.Target.Origin("https://upload.box.com")
    }
}

extension BoxContracts1.Files.UploadSessions.Commit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/2.0/files/upload_sessions"
        \.uploadSessionId
        "commit"
        HTTP.Header.record(BoxContracts1.Files.UploadSessions.Request.CommitHeaders.self)
        HTTP.Body.json(BoxContracts1.Files.UploadSessions.Request.Commit.self)
        HTTP.Target.Origin("https://upload.box.com")
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BoxContracts1.Files.UploadSessions.Reply.CommitHeaders>, HTTP.Reply.Cases<BoxContracts1.Files.UploadSessions.Reply.CommitReply>>,
            Box.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(BoxContracts1.Files.UploadSessions.Reply.CommitHeaders.self), BoxContracts1.Files.UploadSessions.Reply.CommitReply.coder), or: Box.Failure.refusal)
    }
}

extension BoxContracts1.Files.UploadSessions {
    public enum Request {}
}

extension BoxContracts1.Files.UploadSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var folderId: String
        public var fileSize: Int64
        public var fileName: String

        public init(folderId: String, fileSize: Int64, fileName: String) {
            self.folderId = folderId
            self.fileSize = fileSize
            self.fileName = fileName
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Request {
    public struct UploadPartHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var digest: String
        public var contentRange: String

        public init(digest: String, contentRange: String) {
            self.digest = digest
            self.contentRange = contentRange
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var parts: [Box.UploadPartPlan]

        public init(parts: [Box.UploadPartPlan]) {
            self.parts = parts
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Request {
    public struct CommitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var digest: String
        public var ifMatch: String?
        public var ifNoneMatch: String?

        public init(digest: String, ifMatch: String? = nil, ifNoneMatch: String? = nil) {
            self.digest = digest
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var parts: [Box.UploadPart]

        public init(parts: [Box.UploadPart]) {
            self.parts = parts
        }
    }
}

extension BoxContracts1.Files.UploadSessions {
    public enum Reply {}
}

extension BoxContracts1.Files.UploadSessions.Reply {
    public struct CommitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Reply {
    public enum CommitReply: Hashable, Sendable {
        case created(Box.Files)
        case accepted
    }
}

extension BoxContracts1.Files.UploadSessions.Request.UploadPartHeaders {
    public static var names: [String] { ["digest", "content-range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(digest: values.digest, contentRange: values.contentRange)
    }

    public var values: Values { .init(digest: digest, contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.UploadSessions.Request.UploadPartHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var digest: String
        @Named("content-range")
        public var contentRange: String

        public init(digest: String, contentRange: String) {
            self.digest = digest
            self.contentRange = contentRange
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Request.CommitHeaders {
    public static var names: [String] { ["digest", "if-match", "if-none-match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(digest: values.digest, ifMatch: values.ifMatch, ifNoneMatch: values.ifNoneMatch)
    }

    public var values: Values { .init(digest: digest, ifMatch: ifMatch, ifNoneMatch: ifNoneMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.UploadSessions.Request.CommitHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var digest: String
        @Named("if-match")
        public var ifMatch: String?
        @Named("if-none-match")
        public var ifNoneMatch: String?

        public init(digest: String, ifMatch: String? = nil, ifNoneMatch: String? = nil) {
            self.digest = digest
            self.ifMatch = ifMatch
            self.ifNoneMatch = ifNoneMatch
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Reply.CommitHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts1.Files.UploadSessions.Reply.CommitHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension BoxContracts1.Files.UploadSessions.Reply.CommitReply {
    static var coder: HTTP.Reply.Cases<BoxContracts1.Files.UploadSessions.Reply.CommitReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 201: .created(try HTTP.Reply.JSON(Box.Files.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: BoxContracts1.Files.UploadSessions.Reply.CommitReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.created(let value), 201): try HTTP.Reply.JSON(Box.Files.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
