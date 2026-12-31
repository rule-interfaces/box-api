public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSignerInput: Hashable, Sendable, JSON.Coded {
        public var pageIndex: Int64
        public var documentTagId: String?
        public var textValue: String?
        public var checkboxValue: Bool?
        public var dateValue: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var type: Box.TemplateSignerInput.TypeValue?
        public var contentType: Box.TemplateSignerInput.ContentType?
        public var isRequired: Bool?
        public var documentId: String?
        public var dropdownChoices: [String]?
        public var groupId: String?
        public var coordinates: Box.TemplateSignerInput.Coordinates?
        public var dimensions: Box.TemplateSignerInput.Dimensions?
        public var label: String?
        public var readOnly: Bool?
        public var validation: Box.TemplateSignerInput.Validation?

        public init(
            pageIndex: Int64,
            documentTagId: String? = nil,
            textValue: String? = nil,
            checkboxValue: Bool? = nil,
            dateValue: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            type: Box.TemplateSignerInput.TypeValue? = nil,
            contentType: Box.TemplateSignerInput.ContentType? = nil,
            isRequired: Bool? = nil,
            documentId: String? = nil,
            dropdownChoices: [String]? = nil,
            groupId: String? = nil,
            coordinates: Box.TemplateSignerInput.Coordinates? = nil,
            dimensions: Box.TemplateSignerInput.Dimensions? = nil,
            label: String? = nil,
            readOnly: Bool? = nil,
            validation: Box.TemplateSignerInput.Validation? = nil
        ) {
            self.pageIndex = pageIndex
            self.documentTagId = documentTagId
            self.textValue = textValue
            self.checkboxValue = checkboxValue
            self.dateValue = dateValue
            self.type = type
            self.contentType = contentType
            self.isRequired = isRequired
            self.documentId = documentId
            self.dropdownChoices = dropdownChoices
            self.groupId = groupId
            self.coordinates = coordinates
            self.dimensions = dimensions
            self.label = label
            self.readOnly = readOnly
            self.validation = validation
        }
    }
}

extension Box.TemplateSignerInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signature": .signature
            case "date": .date
            case "text": .text
            case "checkbox": .checkbox
            case "attachment": .attachment
            case "radio": .radio
            case "dropdown": .dropdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signature: "signature"
        case .date: "date"
        case .text: "text"
        case .checkbox: "checkbox"
        case .attachment: "attachment"
        case .radio: "radio"
        case .dropdown: "dropdown"
        case .other(let value): value
        }
    }
}

extension Box.TemplateSignerInput.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signature": .signature
            case "initial": .initial
            case "stamp": .stamp
            case "date": .date
            case "checkbox": .checkbox
            case "text": .text
            case "full_name": .fullName
            case "first_name": .firstName
            case "last_name": .lastName
            case "company": .company
            case "title": .title
            case "email": .email
            case "attachment": .attachment
            case "radio": .radio
            case "dropdown": .dropdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signature: "signature"
        case .initial: "initial"
        case .stamp: "stamp"
        case .date: "date"
        case .checkbox: "checkbox"
        case .text: "text"
        case .fullName: "full_name"
        case .firstName: "first_name"
        case .lastName: "last_name"
        case .company: "company"
        case .title: "title"
        case .email: "email"
        case .attachment: "attachment"
        case .radio: "radio"
        case .dropdown: "dropdown"
        case .other(let value): value
        }
    }
}

extension Box.TemplateSignerInput.Validation {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .any(try Box.SignRequestSignerInputValidation.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .openApi30NullSchemaType(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Box.SignRequestSignerInputValidation.coder.json(value)
                case .openApi30NullSchemaType(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Box.TemplateSignerInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signature
        case date
        case text
        case checkbox
        case attachment
        case radio
        case dropdown
        case other(String)
    }
}

extension Box.TemplateSignerInput {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signature
        case initial
        case stamp
        case date
        case checkbox
        case text
        case fullName
        case firstName
        case lastName
        case company
        case title
        case email
        case attachment
        case radio
        case dropdown
        case other(String)
    }
}

extension Box.TemplateSignerInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coordinates: Hashable, Sendable, JSON.Coded {
        public var x: Double?
        public var y: Double?

        public init(x: Double? = nil, y: Double? = nil) {
            self.x = x
            self.y = y
        }
    }
}

extension Box.TemplateSignerInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var width: Double?
        public var height: Double?

        public init(width: Double? = nil, height: Double? = nil) {
            self.width = width
            self.height = height
        }
    }
}

extension Box.TemplateSignerInput {
    public enum Validation: Hashable, Sendable, JSON.Coded {
        indirect case any(Box.SignRequestSignerInputValidation)
        indirect case openApi30NullSchemaType(JSON)
        case other(JSON)
    }
}
