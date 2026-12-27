import Coder_Macros
public import JSON
public import JSON_Macros

extension Box.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?
        public var error: String?
        public var errorDescription: String?

        public init(code: String? = nil, message: String? = nil, error: String? = nil, errorDescription: String? = nil) {
            self.code = code
            self.message = message
            self.error = error
            self.errorDescription = errorDescription
        }
    }
}
