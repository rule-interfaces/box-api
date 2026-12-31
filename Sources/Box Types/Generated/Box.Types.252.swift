public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSignerVerificationMethodLogin: Hashable, Sendable, JSON.Coded {
        public let type: Box.TemplateSignerVerificationMethodLogin.TypeValue

        public init() {
            self.type = .login
        }

        private init(type: Box.TemplateSignerVerificationMethodLogin.TypeValue) {
            self.type = type
        }
    }
}

extension Box.TemplateSignerVerificationMethodLogin.TypeValue {
    public var description: String { rawValue }
}

extension Box.TemplateSignerVerificationMethodLogin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case login
    }
}
