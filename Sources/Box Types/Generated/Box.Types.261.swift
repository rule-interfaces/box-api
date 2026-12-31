public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInputZIPValidation: Hashable, Sendable, JSON.Coded {
        public let validationType: Box.SignRequestSignerInputZIPValidation.ValidationType

        public init() {
            self.validationType = .zip
        }

        private init(validationType: Box.SignRequestSignerInputZIPValidation.ValidationType) {
            self.validationType = validationType
        }
    }
}

extension Box.SignRequestSignerInputZIPValidation.ValidationType {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerInputZIPValidation {
    public enum ValidationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zip
    }
}
