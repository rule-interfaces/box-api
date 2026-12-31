import Coder_Macros
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("$parent")
        public var parent: String?
        @Named("$template")
        public var template: String?
        @Named("$scope")
        public var scope: String?
        @Named("$version")
        public var version: Int64?

        public init(parent: String? = nil, template: String? = nil, scope: String? = nil, version: Int64? = nil) {
            self.parent = parent
            self.template = template
            self.scope = scope
            self.version = version
        }
    }
}
