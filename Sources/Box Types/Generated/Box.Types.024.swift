public import Box_Types_1
public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var item: Box.Task.Item?
        public var dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var action: Box.Task.Action?
        public var message: String?
        public var taskAssignmentCollection: Box.Task.TaskAssignmentCollection?
        public var isCompleted: Bool?
        public var createdBy: Box.Task.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completionRule: Box.Task.CompletionRule?

        public init(
            id: String? = nil,
            type: String? = nil,
            item: Box.Task.Item? = nil,
            dueAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            action: Box.Task.Action? = nil,
            message: String? = nil,
            taskAssignmentCollection: Box.Task.TaskAssignmentCollection? = nil,
            isCompleted: Bool? = nil,
            createdBy: Box.Task.CreatedBy? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completionRule: Box.Task.CompletionRule? = nil
        ) {
            self.id = id
            self.type = type
            self.item = item
            self.dueAt = dueAt
            self.action = action
            self.message = message
            self.taskAssignmentCollection = taskAssignmentCollection
            self.isCompleted = isCompleted
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.completionRule = completionRule
        }
    }
}

extension Box.Task.Item.TypeValue {
    public var description: String { rawValue }
}

extension Box.Task.Item.FileVersion.TypeValue {
    public var description: String { rawValue }
}

extension Box.Task.Item.FileVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileVersion = "file_version"
    }
}

extension Box.Task.Item {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Box.Task.Item {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Task.Item.FileVersion.TypeValue
        public var sha1: String?

        public init(id: String, sha1: String? = nil) {
            self.id = id
            self.sha1 = sha1
            self.type = .fileVersion
        }

        private init(id: String, type: Box.Task.Item.FileVersion.TypeValue, sha1: String?) {
            self.id = id
            self.type = type
            self.sha1 = sha1
        }
    }
}

extension Box.Task.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "review": .review
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .review: "review"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Box.Task.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Task.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Task.CompletionRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all_assignees": .allAssignees
            case "any_assignee": .anyAssignee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAssignees: "all_assignees"
        case .anyAssignee: "any_assignee"
        case .other(let value): value
        }
    }
}

extension Box.Task {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Task.Item.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?
        public var sha1: String?
        public var fileVersion: Box.Task.Item.FileVersion?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil, sha1: String? = nil, fileVersion: Box.Task.Item.FileVersion? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.sha1 = sha1
            self.fileVersion = fileVersion
            self.type = .file
        }

        private init(id: String, type: Box.Task.Item.TypeValue, etag: String?, sequenceId: String?, name: String?, sha1: String?, fileVersion: Box.Task.Item.FileVersion?) {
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

extension Box.Task {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case complete
        case other(String)
    }
}

extension Box.Task {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskAssignmentCollection: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var entries: [Box.TaskAssignment]?

        public init(totalCount: Int64? = nil, entries: [Box.TaskAssignment]? = nil) {
            self.totalCount = totalCount
            self.entries = entries
        }
    }
}

extension Box.Task {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Task.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.Task.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.Task {
    public enum CompletionRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAssignees
        case anyAssignee
        case other(String)
    }
}
