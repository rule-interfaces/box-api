public import Box_Types_1
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersionLegalHold: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var fileVersion: Box.FileVersionLegalHold.FileVersion?
        public var file: Box.FileVersionLegalHold.File?
        public var legalHoldPolicyAssignments: [Box.LegalHoldPolicyAssignment]?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            fileVersion: Box.FileVersionLegalHold.FileVersion? = nil,
            file: Box.FileVersionLegalHold.File? = nil,
            legalHoldPolicyAssignments: [Box.LegalHoldPolicyAssignment]? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.fileVersion = fileVersion
            self.file = file
            self.legalHoldPolicyAssignments = legalHoldPolicyAssignments
            self.deletedAt = deletedAt
        }
    }
}

extension Box.FileVersionLegalHold.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionLegalHold.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileVersionLegalHold.File.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionLegalHold.File.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionLegalHold.File.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileVersionLegalHold.File {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.FileVersionLegalHold.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionLegalHold.File.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.FileVersionLegalHold.File.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.FileVersionLegalHold {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionLegalHold.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.FileVersionLegalHold.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.FileVersionLegalHold {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionLegalHold.File.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.FileVersionLegalHold.File.FileVersion?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil, sha1: String? = nil, fileVersion: Box.FileVersionLegalHold.File.FileVersion? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
            self.type = .file
        }

        private init(
            id: String,
            type: Box.FileVersionLegalHold.File.TypeValue,
            etag: String?,
            sequenceId: String?,
            name: String?,
            sha1: String?,
            fileVersion: Box.FileVersionLegalHold.File.FileVersion?
        ) {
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
