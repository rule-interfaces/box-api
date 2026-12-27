public import Box_Types_1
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
