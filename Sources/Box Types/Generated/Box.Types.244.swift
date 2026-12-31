public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebLinkBase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.WebLinkBase.TypeValue
        public var etag: String?

        public init(id: String, etag: String? = nil) {
            self.id = id
            self.etag = etag
            self.type = .webLink
        }

        private init(id: String, type: Box.WebLinkBase.TypeValue, etag: String?) {
            self.id = id
            self.type = type
            self.etag = etag
        }
    }
}

extension Box.WebLinkBase.TypeValue {
    public var description: String { rawValue }
}

extension Box.WebLinkBase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webLink = "web_link"
    }
}
