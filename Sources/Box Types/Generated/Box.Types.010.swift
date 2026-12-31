public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersionFull: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionFull.TypeValue
        public var sha1: String?
        public var name: String?
        public var size: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: Box.UserMini?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedBy: Box.UserMini?
        public var restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var restoredBy: Box.UserMini?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uploaderDisplayName: String?
        public var versionNumber: String?

        public init(
            id: String,
            sha1: String? = nil,
            name: String? = nil,
            size: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: Box.UserMini? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedBy: Box.UserMini? = nil,
            restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restoredBy: Box.UserMini? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uploaderDisplayName: String? = nil,
            versionNumber: String? = nil
        ) {
            self.id = id
            self.sha1 = sha1
            self.name = name
            self.size = size
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.trashedAt = trashedAt
            self.trashedBy = trashedBy
            self.restoredAt = restoredAt
            self.restoredBy = restoredBy
            self.purgedAt = purgedAt
            self.uploaderDisplayName = uploaderDisplayName
            self.versionNumber = versionNumber
            self.type = .fileVersion
        }

        private init(
            id: String,
            type: Box.FileVersionFull.TypeValue,
            sha1: String?,
            name: String?,
            size: Int64?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedBy: Box.UserMini?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            trashedBy: Box.UserMini?,
            restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            restoredBy: Box.UserMini?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            uploaderDisplayName: String?,
            versionNumber: String?
        ) {
            self.id = id
            self.type = type
            self.sha1 = sha1
            self.name = name
            self.size = size
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.trashedAt = trashedAt
            self.trashedBy = trashedBy
            self.restoredAt = restoredAt
            self.restoredBy = restoredBy
            self.purgedAt = purgedAt
            self.uploaderDisplayName = uploaderDisplayName
            self.versionNumber = versionNumber
        }
    }
}

extension Box.FileVersionFull.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionFull {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}
