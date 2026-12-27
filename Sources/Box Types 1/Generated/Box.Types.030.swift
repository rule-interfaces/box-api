public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var item: Box.TaskAssignment.Item?
        public var assignedTo: Box.TaskAssignment.AssignedTo?
        public var message: String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var remindedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resolutionState: Box.TaskAssignment.ResolutionState?
        public var assignedBy: Box.TaskAssignment.AssignedBy?

        public init(
            id: String? = nil,
            type: String? = nil,
            item: Box.TaskAssignment.Item? = nil,
            assignedTo: Box.TaskAssignment.AssignedTo? = nil,
            message: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            remindedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resolutionState: Box.TaskAssignment.ResolutionState? = nil,
            assignedBy: Box.TaskAssignment.AssignedBy? = nil
        ) {
            self.id = id
            self.type = type
            self.item = item
            self.assignedTo = assignedTo
            self.message = message
            self.completedAt = completedAt
            self.assignedAt = assignedAt
            self.remindedAt = remindedAt
            self.resolutionState = resolutionState
            self.assignedBy = assignedBy
        }
    }
}

extension Box.TaskAssignment.Item.TypeValue {
    public var description: String { rawValue }
}

extension Box.TaskAssignment.Item.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.TaskAssignment.Item.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.TaskAssignment.Item {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.TaskAssignment.Item {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TaskAssignment.Item.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.TaskAssignment.Item.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.TaskAssignment.AssignedTo.TypeValue {
    public var description: String { rawValue }
}

extension Box.TaskAssignment.AssignedTo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TaskAssignment.ResolutionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "incomplete": .incomplete
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Box.TaskAssignment.AssignedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.TaskAssignment.AssignedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.TaskAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TaskAssignment.Item.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.TaskAssignment.Item.FileVersion?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil, sha1: String? = nil, fileVersion: Box.TaskAssignment.Item.FileVersion? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
            self.type = .file
        }

        private init(id: String, type: Box.TaskAssignment.Item.TypeValue, etag: String?, sequenceId: String?, name: String?, sha1: String?, fileVersion: Box.TaskAssignment.Item.FileVersion?) {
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

extension Box.TaskAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedTo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TaskAssignment.AssignedTo.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TaskAssignment.AssignedTo.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.TaskAssignment {
    public enum ResolutionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case approved
        case rejected
        case other(String)
    }
}

extension Box.TaskAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TaskAssignment.AssignedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.TaskAssignment.AssignedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
