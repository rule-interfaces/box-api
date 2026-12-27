public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watermark: Hashable, Sendable, JSON.Coded {
        public var watermark: Box.Watermark.WatermarkValue?

        public init(watermark: Box.Watermark.WatermarkValue? = nil) {
            self.watermark = watermark
        }
    }
}

extension Box.Watermark {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatermarkValue: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}
