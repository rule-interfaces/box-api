public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollaboratorVariable: Hashable, Sendable, JSON.Coded {
        public let type: Box.CollaboratorVariable.TypeValue
        public let variableType: Box.CollaboratorVariable.VariableType
        public var variableValue: [Box.CollaboratorVariable.VariableValue]

        public init(variableValue: [Box.CollaboratorVariable.VariableValue]) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .userList
        }

        private init(type: Box.CollaboratorVariable.TypeValue, variableType: Box.CollaboratorVariable.VariableType, variableValue: [Box.CollaboratorVariable.VariableValue]) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}

extension Box.CollaboratorVariable.TypeValue {
    public var description: String { rawValue }
}

extension Box.CollaboratorVariable.VariableType {
    public var description: String { rawValue }
}

extension Box.CollaboratorVariable.VariableValue.TypeValue {
    public var description: String { rawValue }
}

extension Box.CollaboratorVariable.VariableValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.CollaboratorVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.CollaboratorVariable {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userList = "user_list"
    }
}

extension Box.CollaboratorVariable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariableValue: Hashable, Sendable, JSON.Coded {
        public let type: Box.CollaboratorVariable.VariableValue.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(type: Box.CollaboratorVariable.VariableValue.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}
