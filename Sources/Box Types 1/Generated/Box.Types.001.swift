public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadUrl: Hashable, Sendable, JSON.Coded {
        public var uploadUrl: String?
        public var uploadToken: String?

        public init(uploadUrl: String? = nil, uploadToken: String? = nil) {
            self.uploadUrl = uploadUrl
            self.uploadToken = uploadToken
        }
    }
}
