public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileBase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileBase.TypeValue
        public var etag: String?

        public init(id: String, etag: String? = nil) {
            self.id = id
            self.etag = etag
            self.type = .file
        }

        private init(id: String, type: Box.FileBase.TypeValue, etag: String?) {
            self.id = id
            self.type = type
            self.etag = etag
        }
    }
}

extension Box.FileBase.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileBase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
