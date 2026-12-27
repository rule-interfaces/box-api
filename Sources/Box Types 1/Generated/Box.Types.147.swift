public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInputZIP4Validation: Hashable, Sendable, JSON.Coded {
        public let validationType: Box.SignRequestSignerInputZIP4Validation.ValidationType

        public init() {
            self.validationType = .zip4
        }

        private init(validationType: Box.SignRequestSignerInputZIP4Validation.ValidationType) {
            self.validationType = validationType
        }
    }
}

extension Box.SignRequestSignerInputZIP4Validation.ValidationType {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerInputZIP4Validation {
    public enum ValidationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zip4 = "zip_4"
    }
}
