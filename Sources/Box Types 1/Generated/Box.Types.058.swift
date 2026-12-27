public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersionRetention: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var fileVersion: Box.FileVersionRetention.FileVersion?
        public var file: Box.FileVersionRetention.File?
        public var appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var winningRetentionPolicy: Box.FileVersionRetention.WinningRetentionPolicy?

        public init(
            id: String? = nil,
            type: String? = nil,
            fileVersion: Box.FileVersionRetention.FileVersion? = nil,
            file: Box.FileVersionRetention.File? = nil,
            appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            winningRetentionPolicy: Box.FileVersionRetention.WinningRetentionPolicy? = nil
        ) {
            self.id = id
            self.type = type
            self.fileVersion = fileVersion
            self.file = file
            self.appliedAt = appliedAt
            self.dispositionAt = dispositionAt
            self.winningRetentionPolicy = winningRetentionPolicy
        }
    }
}

extension Box.FileVersionRetention.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionRetention.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileVersionRetention.File.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionRetention.File.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionRetention.File.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.FileVersionRetention.File {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.FileVersionRetention.File {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionRetention.File.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.FileVersionRetention.File.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.FileVersionRetention.WinningRetentionPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FileVersionRetention.WinningRetentionPolicy.DispositionAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "permanently_delete": .permanentlyDelete
            case "remove_retention": .removeRetention
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .permanentlyDelete: "permanently_delete"
        case .removeRetention: "remove_retention"
        case .other(let value): value
        }
    }
}

extension Box.FileVersionRetention.WinningRetentionPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionPolicy = "retention_policy"
    }
}

extension Box.FileVersionRetention.WinningRetentionPolicy {
    public enum DispositionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permanentlyDelete
        case removeRetention
        case other(String)
    }
}

extension Box.FileVersionRetention {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionRetention.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.FileVersionRetention.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.FileVersionRetention {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionRetention.File.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.FileVersionRetention.File.FileVersion?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil, sha1: String? = nil, fileVersion: Box.FileVersionRetention.File.FileVersion? = nil) {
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
            type: Box.FileVersionRetention.File.TypeValue,
            etag: String?,
            sequenceId: String?,
            name: String?,
            sha1: String?,
            fileVersion: Box.FileVersionRetention.File.FileVersion?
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

extension Box.FileVersionRetention {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WinningRetentionPolicy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FileVersionRetention.WinningRetentionPolicy.TypeValue
        public var policyName: String?
        public var retentionLength: String?
        public var dispositionAction: Box.FileVersionRetention.WinningRetentionPolicy.DispositionAction?
        public var maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?

        public init(
            id: String,
            policyName: String? = nil,
            retentionLength: String? = nil,
            dispositionAction: Box.FileVersionRetention.WinningRetentionPolicy.DispositionAction? = nil,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse? = nil
        ) {
            self.id = id
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
            self.type = .retentionPolicy
        }

        private init(
            id: String,
            type: Box.FileVersionRetention.WinningRetentionPolicy.TypeValue,
            policyName: String?,
            retentionLength: String?,
            dispositionAction: Box.FileVersionRetention.WinningRetentionPolicy.DispositionAction?,
            maxExtensionLength: Box.RetentionPolicyMaxExtensionLengthResponse?
        ) {
            self.id = id
            self.type = type
            self.policyName = policyName
            self.retentionLength = retentionLength
            self.dispositionAction = dispositionAction
            self.maxExtensionLength = maxExtensionLength
        }
    }
}
