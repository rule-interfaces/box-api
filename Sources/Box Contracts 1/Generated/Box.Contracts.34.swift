public import Box_Types
public import Box_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.MetadataTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(scope: String, templateKey: String) async throws(Box.Failure) -> Box.MetadataTemplate
            func update(scope: String, templateKey: String, _ request: [BoxContracts1.MetadataTemplates.Schema.Request.UpdateBody]) async throws(Box.Failure) -> Box.MetadataTemplate
            func delete(scope: String, templateKey: String) async throws(Box.Failure)
            func create(_ request: BoxContracts1.MetadataTemplates.Schema.Request.Create) async throws(Box.Failure) -> Box.MetadataTemplate
        }
    }
}

extension BoxContracts1.MetadataTemplates.Schema: HTTP.Interface {}

extension BoxContracts1.MetadataTemplates.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/metadata_templates"
        \.scope
        \.templateKey
        "schema"
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/metadata_templates"
        \.scope
        \.templateKey
        "schema"
        HTTP.Body.json([BoxContracts1.MetadataTemplates.Schema.Request.UpdateBody].self, type: "application", subtype: "json-patch+json")
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/metadata_templates"
        \.scope
        \.templateKey
        "schema"
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/metadata_templates/schema"
        HTTP.Body.json(BoxContracts1.MetadataTemplates.Schema.Request.Create.self)
    }
}

extension BoxContracts1.MetadataTemplates.Schema {
    public enum Request {}
}

extension BoxContracts1.MetadataTemplates.Schema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var op: BoxContracts1.MetadataTemplates.Schema.Request.UpdateBody.Op
        public var data: [String: JSON]?
        @Named("fieldKey")
        public var fieldKey: String?
        @Named("fieldKeys")
        public var fieldKeys: [String]?
        @Named("enumOptionKey")
        public var enumOptionKey: String?
        @Named("enumOptionKeys")
        public var enumOptionKeys: [String]?
        @Named("multiSelectOptionKey")
        public var multiSelectOptionKey: String?
        @Named("multiSelectOptionKeys")
        public var multiSelectOptionKeys: [String]?

        public init(
            op: BoxContracts1.MetadataTemplates.Schema.Request.UpdateBody.Op,
            data: [String: JSON]? = nil,
            fieldKey: String? = nil,
            fieldKeys: [String]? = nil,
            enumOptionKey: String? = nil,
            enumOptionKeys: [String]? = nil,
            multiSelectOptionKey: String? = nil,
            multiSelectOptionKeys: [String]? = nil
        ) {
            self.op = op
            self.data = data
            self.fieldKey = fieldKey
            self.fieldKeys = fieldKeys
            self.enumOptionKey = enumOptionKey
            self.enumOptionKeys = enumOptionKeys
            self.multiSelectOptionKey = multiSelectOptionKey
            self.multiSelectOptionKeys = multiSelectOptionKeys
        }
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var scope: String
        @Named("displayName")
        public var displayName: String
        @Named("templateKey")
        public var templateKey: String?
        public var hidden: Bool?
        public var fields: [BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields]?
        @Named("copyInstanceOnItemCopy")
        public var copyInstanceOnItemCopy: Bool?

        public init(
            scope: String,
            displayName: String,
            templateKey: String? = nil,
            hidden: Bool? = nil,
            fields: [BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields]? = nil,
            copyInstanceOnItemCopy: Bool? = nil
        ) {
            self.scope = scope
            self.displayName = displayName
            self.templateKey = templateKey
            self.hidden = hidden
            self.fields = fields
            self.copyInstanceOnItemCopy = copyInstanceOnItemCopy
        }
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Request.UpdateBody.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "editTemplate": .editTemplate
            case "addField": .addField
            case "reorderFields": .reorderFields
            case "addEnumOption": .addEnumOption
            case "reorderEnumOptions": .reorderEnumOptions
            case "reorderMultiSelectOptions": .reorderMultiSelectOptions
            case "addMultiSelectOption": .addMultiSelectOption
            case "editField": .editField
            case "removeField": .removeField
            case "editEnumOption": .editEnumOption
            case "removeEnumOption": .removeEnumOption
            case "editMultiSelectOption": .editMultiSelectOption
            case "removeMultiSelectOption": .removeMultiSelectOption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .editTemplate: "editTemplate"
        case .addField: "addField"
        case .reorderFields: "reorderFields"
        case .addEnumOption: "addEnumOption"
        case .reorderEnumOptions: "reorderEnumOptions"
        case .reorderMultiSelectOptions: "reorderMultiSelectOptions"
        case .addMultiSelectOption: "addMultiSelectOption"
        case .editField: "editField"
        case .removeField: "removeField"
        case .editEnumOption: "editEnumOption"
        case .removeEnumOption: "removeEnumOption"
        case .editMultiSelectOption: "editMultiSelectOption"
        case .removeMultiSelectOption: "removeMultiSelectOption"
        case .other(let value): value
        }
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Request.UpdateBody {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case editTemplate
        case addField
        case reorderFields
        case addEnumOption
        case reorderEnumOptions
        case reorderMultiSelectOptions
        case addMultiSelectOption
        case editField
        case removeField
        case editEnumOption
        case removeEnumOption
        case editMultiSelectOption
        case removeMultiSelectOption
        case other(String)
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "float": .float
            case "date": .date
            case "enum": .`enum`
            case "multiSelect": .multiSelect
            case "taxonomy": .taxonomy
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
        case .other(let value): value
        }
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case float
        case date
        case `enum`
        case multiSelect
        case taxonomy
        case other(String)
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields {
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

extension BoxContracts1.MetadataTemplates.Schema.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var type: BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields.TypeValue
        public var key: String
        @Named("displayName")
        public var displayName: String
        public var description: String?
        public var hidden: Bool?
        public var options: [BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields.Options]?
        @Named("taxonomyKey")
        public var taxonomyKey: String?
        @Named("taxonomyId")
        public var taxonomyId: String?
        public var namespace: String?
        @Named("optionsRules")
        public var optionsRules: BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields.OptionsRules?

        public init(
            type: BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields.TypeValue,
            key: String,
            displayName: String,
            description: String? = nil,
            hidden: Bool? = nil,
            options: [BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields.Options]? = nil,
            taxonomyKey: String? = nil,
            taxonomyId: String? = nil,
            namespace: String? = nil,
            optionsRules: BoxContracts1.MetadataTemplates.Schema.Request.Create.Fields.OptionsRules? = nil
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
        }
    }
}
