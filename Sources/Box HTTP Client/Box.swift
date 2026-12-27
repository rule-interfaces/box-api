#if HTTPClient
    public import Box
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Box {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.box.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Box.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            let hosts = Box.origins.map { IETF.RFC.`3986`.URI(unchecked: $0) }
            return try client.origin(origin, and: hosts).bearer(bearer)
        }
    }
#endif
