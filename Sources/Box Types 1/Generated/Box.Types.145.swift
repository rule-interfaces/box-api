public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInputCustomValidation: Hashable, Sendable, JSON.Coded {
        public let validationType: Box.SignRequestSignerInputCustomValidation.ValidationType
        public var customRegex: String?
        public var customErrorMessage: String?

        public init(customRegex: String? = nil, customErrorMessage: String? = nil) {
            self.customRegex = customRegex
            self.customErrorMessage = customErrorMessage
            self.validationType = .custom
        }

        private init(validationType: Box.SignRequestSignerInputCustomValidation.ValidationType, customRegex: String?, customErrorMessage: String?) {
            self.validationType = validationType
            self.customRegex = customRegex
            self.customErrorMessage = customErrorMessage
        }
    }
}

extension Box.SignRequestSignerInputCustomValidation.ValidationType {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerInputCustomValidation {
    public enum ValidationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
