public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiDialogueHistory: Hashable, Sendable, JSON.Coded {
        public var prompt: String?
        public var answer: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(prompt: String? = nil, answer: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.prompt = prompt
            self.answer = answer
            self.createdAt = createdAt
        }
    }
}
