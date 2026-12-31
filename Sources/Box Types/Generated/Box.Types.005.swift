public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadedPart: Hashable, Sendable, JSON.Coded {
        public var part: Box.UploadPart?

        public init(part: Box.UploadPart? = nil) {
            self.part = part
        }
    }
}

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadPartPlan: Hashable, Sendable, JSON.Coded {
        public var offset: Int64
        public var size: Int64
        public var sha512: String

        public init(offset: Int64, size: Int64, sha512: String) {
            self.offset = offset
            self.size = size
            self.sha512 = sha512
        }
    }
}

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadSessionPlanResponse: Hashable, Sendable, JSON.Coded {
        public var uploadSessionId: String
        public var hits: [Box.UploadPartPlanHit]
        public var misses: [Box.UploadPartPlan]

        public init(uploadSessionId: String, hits: [Box.UploadPartPlanHit], misses: [Box.UploadPartPlan]) {
            self.uploadSessionId = uploadSessionId
            self.hits = hits
            self.misses = misses
        }
    }
}
