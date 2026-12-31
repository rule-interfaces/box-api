public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalHoldPolicyMini: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.LegalHoldPolicyMini.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .legalHoldPolicy
        }

        private init(id: String, type: Box.LegalHoldPolicyMini.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.LegalHoldPolicyMini.TypeValue {
    public var description: String { rawValue }
}

extension Box.LegalHoldPolicyMini {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldPolicy = "legal_hold_policy"
    }
}
