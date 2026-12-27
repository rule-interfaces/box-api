public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import IETF_RFC_3339

extension Box {
    @Form(keys: .snake, arrays: .repeated)
    public struct MetadataFieldFilterDateRangeForm: Hashable, Sendable, Form.Coded {
        public var lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, gt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lt = lt
            self.gt = gt
        }
    }
}
