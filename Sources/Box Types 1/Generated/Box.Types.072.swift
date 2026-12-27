public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipDownload: Hashable, Sendable, JSON.Coded {
        public var downloadUrl: String?
        public var statusUrl: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nameConflicts: [[Box.ZipDownload.NameConflicts]]?

        public init(downloadUrl: String? = nil, statusUrl: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, nameConflicts: [[Box.ZipDownload.NameConflicts]]? = nil) {
            self.downloadUrl = downloadUrl
            self.statusUrl = statusUrl
            self.expiresAt = expiresAt
            self.nameConflicts = nameConflicts
        }
    }
}

extension Box.ZipDownload.NameConflicts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension Box.ZipDownload.NameConflicts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension Box.ZipDownload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NameConflicts: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Box.ZipDownload.NameConflicts.TypeValue?
        public var originalName: String?
        public var downloadName: String?

        public init(id: String? = nil, type: Box.ZipDownload.NameConflicts.TypeValue? = nil, originalName: String? = nil, downloadName: String? = nil) {
            self.id = id
            self.type = type
            self.originalName = originalName
            self.downloadName = downloadName
        }
    }
}
