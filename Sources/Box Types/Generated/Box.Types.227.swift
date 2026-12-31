public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInput: Hashable, Sendable, JSON.Coded {
        public var pageIndex: Int64
        public var documentTagId: String?
        public var textValue: String?
        public var checkboxValue: Bool?
        public var dateValue: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var type: Box.SignRequestSignerInput.TypeValue?
        public var contentType: Box.SignRequestSignerInput.ContentType?
        public var readOnly: Bool?
        public var validation: Box.SignRequestSignerInput.Validation?
        public var reason: String?
        public var isValidated: Bool?

        public init(
            pageIndex: Int64,
            documentTagId: String? = nil,
            textValue: String? = nil,
            checkboxValue: Bool? = nil,
            dateValue: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            type: Box.SignRequestSignerInput.TypeValue? = nil,
            contentType: Box.SignRequestSignerInput.ContentType? = nil,
            readOnly: Bool? = nil,
            validation: Box.SignRequestSignerInput.Validation? = nil,
            reason: String? = nil,
            isValidated: Bool? = nil
        ) {
            self.pageIndex = pageIndex
            self.documentTagId = documentTagId
            self.textValue = textValue
            self.checkboxValue = checkboxValue
            self.dateValue = dateValue
            self.type = type
            self.contentType = contentType
            self.readOnly = readOnly
            self.validation = validation
            self.reason = reason
            self.isValidated = isValidated
        }
    }
}

extension Box.SignRequestSignerInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signature": .signature
            case "date": .date
            case "text": .text
            case "checkbox": .checkbox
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
        case .radio: "radio"
        case .dropdown: "dropdown"
        case .other(let value): value
        }
    }
}

extension Box.SignRequestSignerInput.ContentType {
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

extension Box.SignRequestSignerInput.Validation {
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

extension Box.SignRequestSignerInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signature
        case date
        case text
        case checkbox
        case radio
        case dropdown
        case other(String)
    }
}

extension Box.SignRequestSignerInput {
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

extension Box.SignRequestSignerInput {
    public enum Validation: Hashable, Sendable, JSON.Coded {
        indirect case any(Box.SignRequestSignerInputValidation)
        indirect case openApi30NullSchemaType(JSON)
        case other(JSON)
    }
}
