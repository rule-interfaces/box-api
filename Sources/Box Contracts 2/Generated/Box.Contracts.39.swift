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

extension BoxContracts2.ZipDownloads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(zipDownloadId: String) async throws(Box.Failure) -> HTTP.Reply.Message<BoxContracts2.ZipDownloads.Content.Reply.GetHeaders, [Byte]>
        }
    }
}

extension BoxContracts2.ZipDownloads.Content: HTTP.Interface {}

extension BoxContracts2.ZipDownloads.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/zip_downloads"
        \.zipDownloadId
        "content"
        HTTP.Target.Origin("https://dl.boxcloud.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BoxContracts2.ZipDownloads.Content.Reply.GetHeaders>, HTTP.Reply.Octets>, Box.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(BoxContracts2.ZipDownloads.Content.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Box.Failure.refusal)
    }
}

extension BoxContracts2.ZipDownloads.Content {
    public enum Reply {}
}

extension BoxContracts2.ZipDownloads.Content.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}

extension BoxContracts2.ZipDownloads.Content.Reply.GetHeaders {
    public static var names: [String] { ["Content-Disposition"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition)
    }

    public var values: Values { .init(contentDisposition: contentDisposition) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BoxContracts2.ZipDownloads.Content.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?

        public init(contentDisposition: String? = nil) {
            self.contentDisposition = contentDisposition
        }
    }
}
