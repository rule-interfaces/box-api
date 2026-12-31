public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfServiceBase: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TermsOfServiceBase.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .termsOfService
        }

        private init(id: String, type: Box.TermsOfServiceBase.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.TermsOfServiceBase.TypeValue {
    public var description: String { rawValue }
}

extension Box.TermsOfServiceBase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termsOfService = "terms_of_service"
    }
}
