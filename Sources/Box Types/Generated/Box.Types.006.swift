public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadPart: Hashable, Sendable, JSON.Coded {
        public var partId: String?
        public var offset: Int64?
        public var size: Int64?
        public var sha1: String?
        public var sha512: String?

        public init(partId: String? = nil, offset: Int64? = nil, size: Int64? = nil, sha1: String? = nil, sha512: String? = nil) {
            self.partId = partId
            self.offset = offset
            self.size = size
            self.sha1 = sha1
            self.sha512 = sha512
        }
    }
}

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collaborations: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var nextMarker: String?
        public var prevMarker: String?
        public var entries: [Box.Collaboration]?

        public init(limit: Int64? = nil, nextMarker: String? = nil, prevMarker: String? = nil, entries: [Box.Collaboration]? = nil) {
            self.limit = limit
            self.nextMarker = nextMarker
            self.prevMarker = prevMarker
            self.entries = entries
        }
    }
}
