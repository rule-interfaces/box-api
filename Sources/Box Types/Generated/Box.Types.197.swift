public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleVariable: Hashable, Sendable, JSON.Coded {
        public let type: Box.RoleVariable.TypeValue
        public let variableType: Box.RoleVariable.VariableType
        public var variableValue: Box.RoleVariable.VariableValue

        public init(variableValue: Box.RoleVariable.VariableValue) {
            self.variableValue = variableValue
            self.type = .variable
            self.variableType = .collaboratorRole
        }

        private init(type: Box.RoleVariable.TypeValue, variableType: Box.RoleVariable.VariableType, variableValue: Box.RoleVariable.VariableValue) {
            self.type = type
            self.variableType = variableType
            self.variableValue = variableValue
        }
    }
}

extension Box.RoleVariable.TypeValue {
    public var description: String { rawValue }
}

extension Box.RoleVariable.VariableType {
    public var description: String { rawValue }
}

extension Box.RoleVariable.VariableValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "editor": .editor
            case "viewer": .viewer
            case "previewer": .previewer
            case "uploader": .uploader
            case "previewer uploader": .previewerUploader
            case "viewer uploader": .viewerUploader
            case "co-owner": .coOwner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .editor: "editor"
        case .viewer: "viewer"
        case .previewer: "previewer"
        case .uploader: "uploader"
        case .previewerUploader: "previewer uploader"
        case .viewerUploader: "viewer uploader"
        case .coOwner: "co-owner"
        case .other(let value): value
        }
    }
}

extension Box.RoleVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variable
    }
}

extension Box.RoleVariable {
    public enum VariableType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case collaboratorRole = "collaborator_role"
    }
}

extension Box.RoleVariable {
    public enum VariableValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case editor
        case viewer
        case previewer
        case uploader
        case previewerUploader
        case viewerUploader
        case coOwner
        case other(String)
    }
}
