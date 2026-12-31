public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalHoldPolicyAssignment: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var legalHoldPolicy: Box.LegalHoldPolicyMini?
        public var assignedTo: Box.LegalHoldPolicyAssignedItem?
        public var assignedBy: Box.UserMini?
        public var assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filterFields: [Box.LegalHoldPolicyAssignmentFilterField]?

        public init(
            id: String? = nil,
            type: String? = nil,
            legalHoldPolicy: Box.LegalHoldPolicyMini? = nil,
            assignedTo: Box.LegalHoldPolicyAssignedItem? = nil,
            assignedBy: Box.UserMini? = nil,
            assignedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterFields: [Box.LegalHoldPolicyAssignmentFilterField]? = nil
        ) {
            self.id = id
            self.type = type
            self.legalHoldPolicy = legalHoldPolicy
            self.assignedTo = assignedTo
            self.assignedBy = assignedBy
            self.assignedAt = assignedAt
            self.deletedAt = deletedAt
            self.filterFields = filterFields
        }
    }
}
