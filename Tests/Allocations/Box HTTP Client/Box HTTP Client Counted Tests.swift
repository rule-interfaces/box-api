#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Box
    import Box_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origin of Box`() {
            Self.record("Box.origin()", expected: 1) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Box.origin())
                } catch {}
            }
        }

        @Test
        func `Client with the access token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.box.com")
            let token: Box.Token = "token"
            Self.record("Box.client(at:token:over:)", expected: 21) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Box.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
