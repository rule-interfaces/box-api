public import Form
public import Form_Macros

extension Box {
    @Form(keys: .snake, arrays: .repeated)
    public struct MetadataFieldFilterFloatRangeForm: Hashable, Sendable, Form.Coded {
        public var lt: Double?
        public var gt: Double?

        public init(lt: Double? = nil, gt: Double? = nil) {
            self.lt = lt
            self.gt = gt
        }
    }
}
