public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiResponseFull: Hashable, Sendable, JSON.Coded {
        public var answer: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completionReason: String?
        public var aiAgentInfo: Box.AiAgentInfo?
        public var citations: [Box.AiCitation]?

        public init(answer: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, completionReason: String? = nil, aiAgentInfo: Box.AiAgentInfo? = nil, citations: [Box.AiCitation]? = nil) {
            self.answer = answer
            self.createdAt = createdAt
            self.completionReason = completionReason
            self.aiAgentInfo = aiAgentInfo
            self.citations = citations
        }
    }
}
