public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerVerificationMethodLogin: Hashable, Sendable, JSON.Coded {
        public let type: Box.SignRequestSignerVerificationMethodLogin.TypeValue

        public init() {
            self.type = .login
        }

        private init(type: Box.SignRequestSignerVerificationMethodLogin.TypeValue) {
            self.type = type
        }
    }
}

extension Box.SignRequestSignerVerificationMethodLogin.TypeValue {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerVerificationMethodLogin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case login
    }
}
