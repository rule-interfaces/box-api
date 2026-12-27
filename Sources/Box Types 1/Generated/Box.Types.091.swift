public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiExtractStructuredResponse: Hashable, Sendable, JSON.Coded {
        public var answer: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completionReason: String?
        public var confidenceScore: JSON?
        public var reference: JSON?
        public var aiAgentInfo: Box.AiAgentInfo?

        public init(
            answer: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completionReason: String? = nil,
            confidenceScore: JSON? = nil,
            reference: JSON? = nil,
            aiAgentInfo: Box.AiAgentInfo? = nil
        ) {
            self.answer = answer
            self.createdAt = createdAt
            self.completionReason = completionReason
            self.confidenceScore = confidenceScore
            self.reference = reference
            self.aiAgentInfo = aiAgentInfo
        }
    }
}
