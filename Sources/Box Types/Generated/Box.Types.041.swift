import Coder_Macros
public import Form
public import Form_Macros

extension Box {
    @Form(keys: .snake, arrays: .repeated)
    public struct MetadataFilterForm: Hashable, Sendable, Form.Coded {
        public var scope: Box.MetadataFilterForm.Scope?
        @Named("templateKey")
        public var templateKey: String?
        public var filters: [String: Box.MetadataFilterForm.Filters]?

        public init(scope: Box.MetadataFilterForm.Scope? = nil, templateKey: String? = nil, filters: [String: Box.MetadataFilterForm.Filters]? = nil) {
            self.scope = scope
            self.templateKey = templateKey
            self.filters = filters
        }
    }
}

extension Box.MetadataFilterForm.Scope {
    public var description: String { rawValue }
}

extension Box.MetadataFilterForm.Filters {
    public static var fields: Box.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Box.read(Double.fields, node) { return .number(value) }
                if let value = Box.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Box.read(Box.MetadataFieldFilterFloatRangeForm.fields, node) { return .metadataFieldFilterFloatRange(value) }
                if let value = Box.read(Box.MetadataFieldFilterDateRangeForm.fields, node) { return .metadataFieldFilterDateRange(value) }
                if let value = Box.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 5 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .number(let value): try Double.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .metadataFieldFilterFloatRange(let value): try Box.MetadataFieldFilterFloatRangeForm.fields.serialize(value, into: &node)
                case .metadataFieldFilterDateRange(let value): try Box.MetadataFieldFilterDateRangeForm.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension Box.MetadataFilterForm {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case global
        case enterprise
        case enterpriseEnterpriseId = "enterprise_{enterprise_id}"
    }
}

extension Box.MetadataFilterForm {
    public indirect enum Filters: Hashable, Sendable, Form.Coded {
        case text(String)
        case number(Double)
        case list([String])
        case metadataFieldFilterFloatRange(Box.MetadataFieldFilterFloatRangeForm)
        case metadataFieldFilterDateRange(Box.MetadataFieldFilterDateRangeForm)
    }
}
