public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileMini: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileMini.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.FileMini.FileVersion?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil, sha1: String? = nil, fileVersion: Box.FileMini.FileVersion? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
            self.type = .file
        }

        private init(id: String, type: Box.FileMini.TypeValue, etag: String?, sequenceId: String?, name: String?, sha1: String?, fileVersion: Box.FileMini.FileVersion?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
        }
    }
}

extension Box.FileMini.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileMini.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileMini.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileMini {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.FileMini {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileMini.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.FileMini.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}
