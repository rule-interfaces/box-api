#if HTTPClient
    import Box
    import Box_HTTP_Client
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Box Tests` {}

    extension `Box Tests` {
        @Test
        func `the client sends the token to the API and to the upload host`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"type":"user","id":"1","total_count":0,"entries":[]}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let box = Box.Path(Box.API(over: try Box.client(at: Box.origin(), token: "token", over: network)))
            _ = try await box.users.me.get()
            // An upload answers 201, so this reply of 200 is refused; what is sent is what this test reads.
            await #expect(throws: Box.Failure.self) {
                _ = try await box.files.content.upload(
                    .init(),
                    .init(),
                    .init(file: .init(name: "a", content: []), attributes: .init(.init(name: "a", parent: .init(id: "0"))))
                )
            }
            let requests = asked.withLock { $0 }

            #expect(requests.map(\.target.reference) == ["https://api.box.com/2.0/users/me", "https://upload.box.com/api/2.0/files/content"])
            #expect(requests.map { $0.headers[.authorization].map(\.text) } == [["Bearer token"], ["Bearer token"]])
        }
    }
#endif
