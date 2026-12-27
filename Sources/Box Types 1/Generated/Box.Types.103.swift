public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebLinkMini: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.WebLinkMini.TypeValue
        public var etag: String?
        public var url: String?
        public var sequenceId: String?
        public var name: String?

        public init(id: String, etag: String? = nil, url: String? = nil, sequenceId: String? = nil, name: String? = nil) {
            self.id = id
            self.etag = etag
            self.url = url
            self.sequenceId = sequenceId
            self.name = name
            self.type = .webLink
        }

        private init(id: String, type: Box.WebLinkMini.TypeValue, etag: String?, url: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.url = url
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.WebLinkMini.TypeValue {
    public var description: String { rawValue }
}

extension Box.WebLinkMini {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webLink = "web_link"
    }
}
