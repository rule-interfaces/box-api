public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSignerVerificationMethodPhoneSMS: Hashable, Sendable, JSON.Coded {
        public let type: Box.TemplateSignerVerificationMethodPhoneSMS.TypeValue

        public init() {
            self.type = .phone
        }

        private init(type: Box.TemplateSignerVerificationMethodPhoneSMS.TypeValue) {
            self.type = type
        }
    }
}

extension Box.TemplateSignerVerificationMethodPhoneSMS.TypeValue {
    public var description: String { rawValue }
}

extension Box.TemplateSignerVerificationMethodPhoneSMS {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
