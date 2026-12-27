public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInputSSNValidation: Hashable, Sendable, JSON.Coded {
        public let validationType: Box.SignRequestSignerInputSSNValidation.ValidationType

        public init() {
            self.validationType = .ssn
        }

        private init(validationType: Box.SignRequestSignerInputSSNValidation.ValidationType) {
            self.validationType = validationType
        }
    }
}

extension Box.SignRequestSignerInputSSNValidation.ValidationType {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerInputSSNValidation {
    public enum ValidationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssn
    }
}
