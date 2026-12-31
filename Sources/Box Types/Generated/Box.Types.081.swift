public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersionRetention: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var fileVersion: Box.FileVersionMini?
        public var file: Box.FileMini?
        public var appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var winningRetentionPolicy: Box.RetentionPolicyMini?

        public init(
            id: String? = nil,
            type: String? = nil,
            fileVersion: Box.FileVersionMini? = nil,
            file: Box.FileMini? = nil,
            appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dispositionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            winningRetentionPolicy: Box.RetentionPolicyMini? = nil
        ) {
            self.id = id
            self.type = type
            self.fileVersion = fileVersion
            self.file = file
            self.appliedAt = appliedAt
            self.dispositionAt = dispositionAt
            self.winningRetentionPolicy = winningRetentionPolicy
        }
    }
}
