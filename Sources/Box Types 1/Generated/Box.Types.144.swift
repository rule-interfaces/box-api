public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInputEmailValidation: Hashable, Sendable, JSON.Coded {
        public let validationType: Box.SignRequestSignerInputEmailValidation.ValidationType

        public init() {
            self.validationType = .email
        }

        private init(validationType: Box.SignRequestSignerInputEmailValidation.ValidationType) {
            self.validationType = validationType
        }
    }
}

extension Box.SignRequestSignerInputEmailValidation.ValidationType {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerInputEmailValidation {
    public enum ValidationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
