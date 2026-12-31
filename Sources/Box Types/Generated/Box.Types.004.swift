public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadSession: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var sessionExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var partSize: Int64?
        public var totalParts: Int32?
        public var numPartsProcessed: Int32?
        public var sessionEndpoints: Box.UploadSession.SessionEndpoints?

        public init(
            id: String? = nil,
            type: String? = nil,
            sessionExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            partSize: Int64? = nil,
            totalParts: Int32? = nil,
            numPartsProcessed: Int32? = nil,
            sessionEndpoints: Box.UploadSession.SessionEndpoints? = nil
        ) {
            self.id = id
            self.type = type
            self.sessionExpiresAt = sessionExpiresAt
            self.partSize = partSize
            self.totalParts = totalParts
            self.numPartsProcessed = numPartsProcessed
            self.sessionEndpoints = sessionEndpoints
        }
    }
}

extension Box.UploadSession {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEndpoints: Hashable, Sendable, JSON.Coded {
        public var plan: String?
        public var uploadPart: String?
        public var commit: String?
        public var abort: String?
        public var listParts: String?
        public var status: String?
        public var logEvent: String?

        public init(plan: String? = nil, uploadPart: String? = nil, commit: String? = nil, abort: String? = nil, listParts: String? = nil, status: String? = nil, logEvent: String? = nil) {
            self.plan = plan
            self.uploadPart = uploadPart
            self.commit = commit
            self.abort = abort
            self.listParts = listParts
            self.status = status
            self.logEvent = logEvent
        }
    }
}
