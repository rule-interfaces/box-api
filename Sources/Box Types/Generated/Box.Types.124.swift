public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMappingSlackOptions: Hashable, Sendable, JSON.Coded {
        public var isAccessManagementDisabled: Bool?

        public init(isAccessManagementDisabled: Bool? = nil) {
            self.isAccessManagementDisabled = isAccessManagementDisabled
        }
    }
}
