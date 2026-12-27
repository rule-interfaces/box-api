public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outcome: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var collaborators: Box.Outcome.Collaborators?
        public var completionRule: Box.Outcome.CompletionRule?
        public var fileCollaboratorRole: Box.Outcome.FileCollaboratorRole?
        public var taskCollaborators: Box.Outcome.TaskCollaborators?
        public var role: Box.Outcome.Role?

        public init(
            id: String,
            collaborators: Box.Outcome.Collaborators? = nil,
            completionRule: Box.Outcome.CompletionRule? = nil,
            fileCollaboratorRole: Box.Outcome.FileCollaboratorRole? = nil,
            taskCollaborators: Box.Outcome.TaskCollaborators? = nil,
            role: Box.Outcome.Role? = nil
        ) {
            self.id = id
            self.collaborators = collaborators
            self.completionRule = completionRule
            self.fileCollaboratorRole = fileCollaboratorRole
            self.taskCollaborators = taskCollaborators
            self.role = role
        }
    }
}

extension Box.Outcome.Collaborators.TypeValue {
    public var description: String { rawValue }
}

extension Box.Outcome.Collaborators.VariableType {
    public var description: String { rawValue }
}

extension Box.Outcome.Collaborators.VariableValue.TypeValue {
    public var description: String { rawValue }
}

extension Box.Outcome.Collaborators.VariableValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Outcome.Collaborators {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.Outcome.Collaborators {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userList = "user_list"
    }
}

extension Box.Outcome.Collaborators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableValue: Hashable, Sendable, JSON.Coded {
        public let type: Box.Outcome.Collaborators.VariableValue.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(type: Box.Outcome.Collaborators.VariableValue.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.Outcome.CompletionRule.TypeValue {
    public var description: String { rawValue }
}

extension Box.Outcome.CompletionRule.VariableType {
    public var description: String { rawValue }
}

extension Box.Outcome.CompletionRule.VariableValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all_assignees": .allAssignees
            case "any_assignees": .anyAssignees
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allAssignees: "all_assignees"
        case .anyAssignees: "any_assignees"
        case .other(let value): value
        }
    }
}

extension Box.Outcome.CompletionRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.Outcome.CompletionRule {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taskCompletionRule = "task_completion_rule"
    }
}

extension Box.Outcome.CompletionRule {
    public enum VariableValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAssignees
        case anyAssignees
        case other(String)
    }
}

extension Box.Outcome.FileCollaboratorRole.TypeValue {
    public var description: String { rawValue }
}

extension Box.Outcome.FileCollaboratorRole.VariableType {
    public var description: String { rawValue }
}

extension Box.Outcome.FileCollaboratorRole {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.Outcome.FileCollaboratorRole {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collaboratorRole = "collaborator_role"
    }
}

extension Box.Outcome.TaskCollaborators.TypeValue {
    public var description: String { rawValue }
}

extension Box.Outcome.TaskCollaborators.VariableType {
    public var description: String { rawValue }
}

extension Box.Outcome.TaskCollaborators.VariableValue.TypeValue {
    public var description: String { rawValue }
}

extension Box.Outcome.TaskCollaborators.VariableValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Outcome.TaskCollaborators {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.Outcome.TaskCollaborators {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userList = "user_list"
    }
}

extension Box.Outcome.TaskCollaborators {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableValue: Hashable, Sendable, JSON.Coded {
        public let type: Box.Outcome.TaskCollaborators.VariableValue.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(type: Box.Outcome.TaskCollaborators.VariableValue.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.Outcome.Role.TypeValue {
    public var description: String { rawValue }
}

extension Box.Outcome.Role.VariableType {
    public var description: String { rawValue }
}

extension Box.Outcome.Role {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.Outcome.Role {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collaboratorRole = "collaborator_role"
    }
}

extension Box.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collaborators: Hashable, Sendable, JSON.Coded {
        public let type: Box.Outcome.Collaborators.TypeValue
        public let variableType: Box.Outcome.Collaborators.VariableType
        public var variableValue: [Box.Outcome.Collaborators.VariableValue]

        public init(variableValue: [Box.Outcome.Collaborators.VariableValue]) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .userList
        }

        private init(type: Box.Outcome.Collaborators.TypeValue, variableType: Box.Outcome.Collaborators.VariableType, variableValue: [Box.Outcome.Collaborators.VariableValue]) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}

extension Box.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionRule: Hashable, Sendable, JSON.Coded {
        public let type: Box.Outcome.CompletionRule.TypeValue
        public let variableType: Box.Outcome.CompletionRule.VariableType
        public var variableValue: Box.Outcome.CompletionRule.VariableValue

        public init(variableValue: Box.Outcome.CompletionRule.VariableValue) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .taskCompletionRule
        }

        private init(type: Box.Outcome.CompletionRule.TypeValue, variableType: Box.Outcome.CompletionRule.VariableType, variableValue: Box.Outcome.CompletionRule.VariableValue) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}

extension Box.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCollaboratorRole: Hashable, Sendable, JSON.Coded {
        public let type: Box.Outcome.FileCollaboratorRole.TypeValue
        public let variableType: Box.Outcome.FileCollaboratorRole.VariableType
        public var variableValue: String

        public init(variableValue: String) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .collaboratorRole
        }

        private init(type: Box.Outcome.FileCollaboratorRole.TypeValue, variableType: Box.Outcome.FileCollaboratorRole.VariableType, variableValue: String) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}

extension Box.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskCollaborators: Hashable, Sendable, JSON.Coded {
        public let type: Box.Outcome.TaskCollaborators.TypeValue
        public let variableType: Box.Outcome.TaskCollaborators.VariableType
        public var variableValue: [Box.Outcome.TaskCollaborators.VariableValue]

        public init(variableValue: [Box.Outcome.TaskCollaborators.VariableValue]) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .userList
        }

        private init(type: Box.Outcome.TaskCollaborators.TypeValue, variableType: Box.Outcome.TaskCollaborators.VariableType, variableValue: [Box.Outcome.TaskCollaborators.VariableValue]) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}

extension Box.Outcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public let type: Box.Outcome.Role.TypeValue
        public let variableType: Box.Outcome.Role.VariableType
        public var variableValue: String

        public init(variableValue: String) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .collaboratorRole
        }

        private init(type: Box.Outcome.Role.TypeValue, variableType: Box.Outcome.Role.VariableType, variableValue: String) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}
