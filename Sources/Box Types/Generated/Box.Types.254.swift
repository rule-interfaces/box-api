public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSignerVerificationMethodCacPiv: Hashable, Sendable, JSON.Coded {
        public let type: Box.TemplateSignerVerificationMethodCacPiv.TypeValue

        public init() {
            self.type = .cacPiv
        }

        private init(type: Box.TemplateSignerVerificationMethodCacPiv.TypeValue) {
            self.type = type
        }
    }
}

extension Box.TemplateSignerVerificationMethodCacPiv.TypeValue {
    public var description: String { rawValue }
}

extension Box.TemplateSignerVerificationMethodCacPiv {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacPiv = "cac_piv"
    }
}
