public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerVerificationMethodCacPiv: Hashable, Sendable, JSON.Coded {
        public let type: Box.SignRequestSignerVerificationMethodCacPiv.TypeValue

        public init() {
            self.type = .cacPiv
        }

        private init(type: Box.SignRequestSignerVerificationMethodCacPiv.TypeValue) {
            self.type = type
        }
    }
}

extension Box.SignRequestSignerVerificationMethodCacPiv.TypeValue {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerVerificationMethodCacPiv {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacPiv = "cac_piv"
    }
}
