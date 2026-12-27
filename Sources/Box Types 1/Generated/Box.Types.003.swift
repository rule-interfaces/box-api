public import JSON
public import JSON_Macros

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
