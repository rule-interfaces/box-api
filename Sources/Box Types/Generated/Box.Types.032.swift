import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataTemplate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.MetadataTemplate.TypeValue
        public var scope: String?
        @Named("templateKey")
        public var templateKey: String?
        @Named("displayName")
        public var displayName: String?
        public var hidden: Bool?
        public var fields: [Box.MetadataTemplate.Fields]?
        @Named("copyInstanceOnItemCopy")
        public var copyInstanceOnItemCopy: Bool?

        public init(
            id: String,
            scope: String? = nil,
            templateKey: String? = nil,
            displayName: String? = nil,
            hidden: Bool? = nil,
            fields: [Box.MetadataTemplate.Fields]? = nil,
            copyInstanceOnItemCopy: Bool? = nil
        ) {
            self.id = id
            self.scope = scope
            self.templateKey = templateKey
            self.displayName = displayName
            self.hidden = hidden
            self.fields = fields
            self.copyInstanceOnItemCopy = copyInstanceOnItemCopy
            self.type = .metadataTemplate
        }

        private init(
            id: String,
            type: Box.MetadataTemplate.TypeValue,
            scope: String?,
            templateKey: String?,
            displayName: String?,
            hidden: Bool?,
            fields: [Box.MetadataTemplate.Fields]?,
            copyInstanceOnItemCopy: Bool?
        ) {
            self.id = id
            self.type = type
            self.scope = scope
            self.templateKey = templateKey
            self.displayName = displayName
            self.hidden = hidden
            self.fields = fields
            self.copyInstanceOnItemCopy = copyInstanceOnItemCopy
        }
    }
}

extension Box.MetadataTemplate.TypeValue {
    public var description: String { rawValue }
}

extension Box.MetadataTemplate.Fields.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "float": .float
            case "date": .date
            case "enum": .`enum`
            case "multiSelect": .multiSelect
            case "taxonomy": .taxonomy
            case "integer": .integer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .float: "float"
        case .date: "date"
        case .`enum`: "enum"
        case .multiSelect: "multiSelect"
        case .taxonomy: "taxonomy"
        case .integer: "integer"
        case .other(let value): value
        }
    }
}

extension Box.MetadataTemplate.Fields {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case float
        case date
        case `enum`
        case multiSelect
        case taxonomy
        case integer
        case other(String)
    }
}

extension Box.MetadataTemplate.Fields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var id: String?

        public init(key: String, id: String? = nil) {
            self.key = key
            self.id = id
        }
    }
}

extension Box.MetadataTemplate.Fields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionsRules: Hashable, Sendable, JSON.Coded {
        @Named("multiSelect")
        public var multiSelect: Bool?
        @Named("selectableLevels")
        public var selectableLevels: [Int64]?

        public init(multiSelect: Bool? = nil, selectableLevels: [Int64]? = nil) {
            self.multiSelect = multiSelect
            self.selectableLevels = selectableLevels
        }
    }
}

extension Box.MetadataTemplate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metadataTemplate = "metadata_template"
    }
}

extension Box.MetadataTemplate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var type: Box.MetadataTemplate.Fields.TypeValue
        public var key: String
        @Named("displayName")
        public var displayName: String
        public var description: String?
        public var hidden: Bool?
        public var options: [Box.MetadataTemplate.Fields.Options]?
        @Named("taxonomyKey")
        public var taxonomyKey: String?
        @Named("taxonomyId")
        public var taxonomyId: String?
        public var namespace: String?
        @Named("optionsRules")
        public var optionsRules: Box.MetadataTemplate.Fields.OptionsRules?
        public var id: String?

        public init(
            type: Box.MetadataTemplate.Fields.TypeValue,
            key: String,
            displayName: String,
            description: String? = nil,
            hidden: Bool? = nil,
            options: [Box.MetadataTemplate.Fields.Options]? = nil,
            taxonomyKey: String? = nil,
            taxonomyId: String? = nil,
            namespace: String? = nil,
            optionsRules: Box.MetadataTemplate.Fields.OptionsRules? = nil,
            id: String? = nil
        ) {
            self.type = type
            self.key = key
            self.displayName = displayName
            self.description = description
            self.hidden = hidden
            self.options = options
            self.taxonomyKey = taxonomyKey
            self.taxonomyId = taxonomyId
            self.namespace = namespace
            self.optionsRules = optionsRules
            self.id = id
        }
    }
}
