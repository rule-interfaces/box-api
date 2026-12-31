public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersionLegalHold: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var fileVersion: Box.FileVersionMini?
        public var file: Box.FileMini?
        public var legalHoldPolicyAssignments: [Box.LegalHoldPolicyAssignment]?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            type: String? = nil,
            fileVersion: Box.FileVersionMini? = nil,
            file: Box.FileMini? = nil,
            legalHoldPolicyAssignments: [Box.LegalHoldPolicyAssignment]? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.type = type
            self.fileVersion = fileVersion
            self.file = file
            self.legalHoldPolicyAssignments = legalHoldPolicyAssignments
            self.deletedAt = deletedAt
        }
    }
}
