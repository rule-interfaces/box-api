public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalHoldPolicyAssignedItem: Hashable, Sendable, JSON.Coded {
        public var type: Box.LegalHoldPolicyAssignedItem.TypeValue
        public var id: String

        public init(type: Box.LegalHoldPolicyAssignedItem.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.LegalHoldPolicyAssignedItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "file_version": .fileVersion
            case "folder": .folder
            case "user": .user
            case "ownership": .ownership
            case "interactions": .interactions
            case "metadata_template": .metadataTemplate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .fileVersion: "file_version"
        case .folder: "folder"
        case .user: "user"
        case .ownership: "ownership"
        case .interactions: "interactions"
        case .metadataTemplate: "metadata_template"
        case .other(let value): value
        }
    }
}

extension Box.LegalHoldPolicyAssignedItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case fileVersion
        case folder
        case user
        case ownership
        case interactions
        case metadataTemplate
        case other(String)
    }
}
