public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileRequest.TypeValue
        public var folder: Box.FileRequest.Folder
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var title: String?
        public var description: String?
        public var status: Box.FileRequest.Status?
        public var isEmailRequired: Bool?
        public var isDescriptionRequired: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?
        public var etag: String?
        public var createdBy: Box.FileRequest.CreatedBy?
        public var updatedBy: Box.FileRequest.UpdatedBy?

        public init(
            id: String,
            folder: Box.FileRequest.Folder,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            title: String? = nil,
            description: String? = nil,
            status: Box.FileRequest.Status? = nil,
            isEmailRequired: Bool? = nil,
            isDescriptionRequired: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil,
            etag: String? = nil,
            createdBy: Box.FileRequest.CreatedBy? = nil,
            updatedBy: Box.FileRequest.UpdatedBy? = nil
        ) {
            self.id = id
            self.folder = folder
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.title = title
            self.description = description
            self.status = status
            self.isEmailRequired = isEmailRequired
            self.isDescriptionRequired = isDescriptionRequired
            self.expiresAt = expiresAt
            self.url = url
            self.etag = etag
            self.createdBy = createdBy
            self.updatedBy = updatedBy
            self.type = .fileRequest
        }

        private init(
            id: String,
            type: Box.FileRequest.TypeValue,
            folder: Box.FileRequest.Folder,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            title: String?,
            description: String?,
            status: Box.FileRequest.Status?,
            isEmailRequired: Bool?,
            isDescriptionRequired: Bool?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            url: String?,
            etag: String?,
            createdBy: Box.FileRequest.CreatedBy?,
            updatedBy: Box.FileRequest.UpdatedBy?
        ) {
            self.id = id
            self.type = type
            self.folder = folder
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.title = title
            self.description = description
            self.status = status
            self.isEmailRequired = isEmailRequired
            self.isDescriptionRequired = isDescriptionRequired
            self.expiresAt = expiresAt
            self.url = url
            self.etag = etag
            self.createdBy = createdBy
            self.updatedBy = updatedBy
        }
    }
}

extension Box.FileRequest.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileRequest.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Box.FileRequest.Folder.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileRequest.Folder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.FileRequest.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileRequest.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileRequest.UpdatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileRequest.UpdatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FileRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequest = "file_request"
    }
}

extension Box.FileRequest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Box.FileRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileRequest.Folder.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.type = .folder
        }

        private init(id: String, type: Box.FileRequest.Folder.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.FileRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileRequest.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileRequest.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.FileRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileRequest.UpdatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.FileRequest.UpdatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
