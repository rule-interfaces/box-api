import Box
import Box_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Synchronization
import Testing

@Suite struct `Box.API Tests` {}

extension `Box.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    final class Asked: Sendable {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        private let requests = Mutex<[HTTP.Router.Request]>([])

        func keep(_ request: HTTP.Router.Request) { requests.withLock { $0.append(request) } }

        var first: HTTP.Router.Request? { requests.withLock { $0.first } }
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, headers: [IETF.RFC.`9110`.Field] = [], _ body: Swift.String = "") -> (Box.Path, Asked) {
        let asked = Asked()
        let api = Box.API(sending: { request in
            asked.keep(request)
            return HTTP.Router.Response(status: status, headers: .init(headers), content: body.utf8.map(Byte.init(bitPattern:)))
        })
        return (Box.Path(api), asked)
    }

    @Test
    func `a folder is created with a whole request and its reply is read`() async throws {
        let (box, asked) = Self.answering(.created, #"{"type":"folder","id":"11","name":"New Folder"}"#)
        let folder = try await box.folders.create(.init(), .init(name: "New Folder", parent: .init(id: "0")))
        let request = try #require(asked.first)

        #expect(folder.id == "11")
        #expect(request.method == .post)
        #expect(request.target.reference == "/2.0/folders")
        #expect(request.headers[.contentType].map(\.text) == ["application/json"])
        #expect(Self.text(request.content) == #"{"name":"New Folder","parent":{"id":"0"}}"#)
    }

    @Test
    func `an upload goes to the upload host as multipart`() async throws {
        let (box, asked) = Self.answering(.created, #"{"total_count":1,"entries":[{"type":"file","id":"1"}]}"#)
        let files = try await box.files.content.upload(
            .init(),
            .init(),
            .init(
                file: .init(name: "a.txt", content: "hello".utf8.map(Byte.init(bitPattern:))),
                attributes: .init(.init(name: "a.txt", parent: .init(id: "0")))
            )
        )
        let request = try #require(asked.first)

        #expect(files.entries?.first?.id == "1")
        #expect(request.method == .post)
        #expect(request.target.reference == "https://upload.box.com/api/2.0/files/content")
        #expect(request.headers[.contentType].first?.text.hasPrefix("multipart/form-data; boundary=") == true)
        #expect(Self.text(request.content).contains(#"name="attributes""#))
        #expect(Self.text(request.content).contains("hello"))
    }

    @Test
    func `a download that redirects gives the address it leads to`() async throws {
        let location = "https://dl.boxcloud.com/d/1/abc"
        let (box, asked) = Self.answering(.found, headers: [.init(name: .location, value: .init(unchecked: location))])
        let reply = try await box.file("12").content.getReply(.init(), .init())
        let request = try #require(asked.first)

        #expect(reply.status == .found)
        #expect(reply.headers.location == location)
        #expect(reply.body == .status302)
        #expect(request.method == .get)
        #expect(request.target.reference == "/2.0/files/12/content")
    }

    @Test(
        arguments: [
            (#"{"type":"error","status":404,"code":"not_found","message":"Not Found"}"#, "not_found", "Not Found"),
            (#"{"error":"invalid_client","error_description":"The client credentials are not valid"}"#, "invalid_client", "The client credentials are not valid"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Box's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let (box, _) = Self.answering(.notFound, body)

        await #expect(throws: Box.Failure.refused(.notFound, code: code, reason: reason)) {
            _ = try await box.users.me.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Box.Failure.refused(.badRequest, code: "item_name_invalid", reason: "Method Not Allowed")
        var response = HTTP.Router.Response(status: .ok)
        try Box.Failure.refusal.serialize(failure, into: &response)

        #expect(try Box.Failure.refusal.parse(&response) == failure)
    }

    @Test(arguments: [
        (Box.API.Call.users(.me(.get(.init(.init())))), "/2.0/users/me"),
        (Box.API.Call.users(.get(.init(userId: "1", .init()))), "/2.0/users/1"),
    ])
    func `calls with similar addresses are each read back`(call: Box.API.Call, reference: Swift.String) throws {
        #expect(try Box.API.router.request(for: call).target.reference == reference)
        #expect(try Box.API.Laws.reads(call))
    }
}
