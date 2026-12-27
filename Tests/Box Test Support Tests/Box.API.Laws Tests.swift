import Box
import Box_Test_Support
import Byte
import Testing

@Suite struct `Box.API.Laws Tests` {}

extension `Box.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Box.API.Call = .users(.me(.get(.init(.init()))))
        let api = Box.API(sending: { request in
            guard request.target.reference == "/2.0/users/me" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"type":"user","id":"1"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Box.API.router.request(for: call).target.reference == "/2.0/users/me")
        #expect(try Box.API.Laws.reads(call))
        #expect(try await Box.Path(api).users.me.get().id == "1")
    }
}
