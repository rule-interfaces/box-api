public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionRuleVariable: Hashable, Sendable, JSON.Coded {
        public let type: Box.CompletionRuleVariable.TypeValue
        public let variableType: Box.CompletionRuleVariable.VariableType
        public var variableValue: Box.CompletionRuleVariable.VariableValue

        public init(variableValue: Box.CompletionRuleVariable.VariableValue) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .taskCompletionRule
        }

        private init(type: Box.CompletionRuleVariable.TypeValue, variableType: Box.CompletionRuleVariable.VariableType, variableValue: Box.CompletionRuleVariable.VariableValue) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}

extension Box.CompletionRuleVariable.TypeValue {
    public var description: String { rawValue }
}

extension Box.CompletionRuleVariable.VariableType {
    public var description: String { rawValue }
}

extension Box.CompletionRuleVariable.VariableValue {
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

extension Box.CompletionRuleVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.CompletionRuleVariable {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case taskCompletionRule = "task_completion_rule"
    }
}

extension Box.CompletionRuleVariable {
    public enum VariableValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allAssignees
        case anyAssignees
        case other(String)
    }
}
