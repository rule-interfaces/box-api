public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermsOfServiceUserStatus: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.TermsOfServiceUserStatus.TypeValue
        public var tos: Box.TermsOfServiceBase?
        public var user: Box.UserMini?
        public var isAccepted: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            tos: Box.TermsOfServiceBase? = nil,
            user: Box.UserMini? = nil,
            isAccepted: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.tos = tos
            self.user = user
            self.isAccepted = isAccepted
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.type = .termsOfServiceUserStatus
        }

        private init(
            id: String,
            type: Box.TermsOfServiceUserStatus.TypeValue,
            tos: Box.TermsOfServiceBase?,
            user: Box.UserMini?,
            isAccepted: Bool?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.type = type
            self.tos = tos
            self.user = user
            self.isAccepted = isAccepted
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.TermsOfServiceUserStatus.TypeValue {
    public var description: String { rawValue }
}

extension Box.TermsOfServiceUserStatus {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case termsOfServiceUserStatus = "terms_of_service_user_status"
    }
}
