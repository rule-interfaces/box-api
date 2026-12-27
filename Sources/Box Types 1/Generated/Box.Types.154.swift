public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerInputDateEUValidation: Hashable, Sendable, JSON.Coded {
        public var validationType: String?

        public init(validationType: String? = nil) {
            self.validationType = validationType
        }
    }
}
