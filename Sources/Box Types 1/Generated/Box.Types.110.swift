public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersion.TypeValue
        public var sha1: String?
        public var name: String?
        public var size: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: Box.FileVersion.ModifiedBy?
        public var trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trashedBy: Box.FileVersion.TrashedBy?
        public var restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var restoredBy: Box.FileVersion.RestoredBy?
        public var purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uploaderDisplayName: String?

        public init(
            id: String,
            sha1: String? = nil,
            name: String? = nil,
            size: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: Box.FileVersion.ModifiedBy? = nil,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashedBy: Box.FileVersion.TrashedBy? = nil,
            restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restoredBy: Box.FileVersion.RestoredBy? = nil,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uploaderDisplayName: String? = nil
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
            self.type = .fileVersion
        }

        private init(
            id: String,
            type: Box.FileVersion.TypeValue,
            sha1: String?,
            name: String?,
            size: Int64?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedBy: Box.FileVersion.ModifiedBy?,
            trashedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            trashedBy: Box.FileVersion.TrashedBy?,
            restoredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            restoredBy: Box.FileVersion.RestoredBy?,
            purgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            uploaderDisplayName: String?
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
        }
    }
}

extension Box.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersion.ModifiedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersion.ModifiedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileVersion.TrashedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersion.TrashedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileVersion.RestoredBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersion.RestoredBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifiedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersion.ModifiedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileVersion.ModifiedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrashedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersion.TrashedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileVersion.TrashedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoredBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersion.RestoredBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileVersion.RestoredBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
