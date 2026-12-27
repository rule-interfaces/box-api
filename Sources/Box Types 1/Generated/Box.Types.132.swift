public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestSignerVerificationMethodPhoneSMS: Hashable, Sendable, JSON.Coded {
        public let type: Box.SignRequestSignerVerificationMethodPhoneSMS.TypeValue
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
            self.type = .phone
        }

        private init(type: Box.SignRequestSignerVerificationMethodPhoneSMS.TypeValue, phoneNumber: String) {
            self.type = type
            self.phoneNumber = phoneNumber
        }
    }
}

extension Box.SignRequestSignerVerificationMethodPhoneSMS.TypeValue {
    public var description: String { rawValue }
}

extension Box.SignRequestSignerVerificationMethodPhoneSMS {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
