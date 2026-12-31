public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollaborationAllowlistExemptTarget: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var enterprise: Box.CollaborationAllowlistExemptTarget.Enterprise?
        public var user: Box.UserMini?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            enterprise: Box.CollaborationAllowlistExemptTarget.Enterprise? = nil,
            user: Box.UserMini? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.enterprise = enterprise
            self.user = user
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension Box.CollaborationAllowlistExemptTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var name: String?

        public init(id: String? = nil, type: String? = nil, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}
