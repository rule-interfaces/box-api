public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermark: Watermark.Interface, Sendable {
        public protocol Interface {
            func get(fileId: String) async throws(Box.Failure) -> Box.Watermark
            func update(fileId: String, _ request: BoxContracts1.Files.Watermark.Request.Update) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.Watermark>
            func delete(fileId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Files.Watermark: HTTP.Interface {}

extension BoxContracts1.Files.Watermark.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "watermark"
    }
}

extension BoxContracts1.Files.Watermark.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/files"
        \.fileId
        "watermark"
        HTTP.Body.json(BoxContracts1.Files.Watermark.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Box.Watermark.Codec>>, Box.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Box.Watermark.coder)), or: Box.Failure.refusal)
    }
}

extension BoxContracts1.Files.Watermark.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/files"
        \.fileId
        "watermark"
    }
}

extension BoxContracts1.Files.Watermark {
    public enum Request {}
}

extension BoxContracts1.Files.Watermark.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var watermark: BoxContracts1.Files.Watermark.Request.Update.Watermark

        public init(watermark: BoxContracts1.Files.Watermark.Request.Update.Watermark) {
            self.watermark = watermark
        }
    }
}

extension BoxContracts1.Files.Watermark.Request.Update.Watermark.Imprint {
    public var description: String { rawValue }
}

extension BoxContracts1.Files.Watermark.Request.Update.Watermark {
    public enum Imprint: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

extension BoxContracts1.Files.Watermark.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watermark: Hashable, Sendable, JSON.Coded {
        public let imprint: BoxContracts1.Files.Watermark.Request.Update.Watermark.Imprint

        public init() {
            self.imprint = .`default`
        }

        private init(imprint: BoxContracts1.Files.Watermark.Request.Update.Watermark.Imprint) {
            self.imprint = imprint
        }
    }
}
