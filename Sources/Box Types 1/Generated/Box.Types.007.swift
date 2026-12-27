public import Coder
public import Email
import Email_JSON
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
        public var modifiedBy: Box.FileVersionFull.ModifiedBy?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedBy: Box.FileVersionFull.TrashedBy?
        public var restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var restoredBy: Box.FileVersionFull.RestoredBy?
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
            modifiedBy: Box.FileVersionFull.ModifiedBy? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedBy: Box.FileVersionFull.TrashedBy? = nil,
            restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restoredBy: Box.FileVersionFull.RestoredBy? = nil,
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
            modifiedBy: Box.FileVersionFull.ModifiedBy?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            trashedBy: Box.FileVersionFull.TrashedBy?,
            restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            restoredBy: Box.FileVersionFull.RestoredBy?,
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

extension Box.FileVersionFull.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionFull.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileVersionFull.TrashedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionFull.TrashedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileVersionFull.RestoredBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionFull.RestoredBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileVersionFull {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileVersionFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionFull.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileVersionFull.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileVersionFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrashedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionFull.TrashedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileVersionFull.TrashedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileVersionFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoredBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionFull.RestoredBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileVersionFull.RestoredBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
