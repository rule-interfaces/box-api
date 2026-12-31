public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInputZIPJPValidation: Hashable, Sendable, JSON.Coded {
        public let validationType: Box.SignRequestSignerInputZIPJPValidation.ValidationType

        public init() {
            self.validationType = .zipJp
        }

        private init(validationType: Box.SignRequestSignerInputZIPJPValidation.ValidationType) {
            self.validationType = validationType
        }
    }
}

extension Box.SignRequestSignerInputZIPJPValidation.ValidationType {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerInputZIPJPValidation {
    public enum ValidationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case zipJp = "zip_jp"
    }
}
