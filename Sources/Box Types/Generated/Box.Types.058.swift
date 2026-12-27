public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMappingsTeams: Hashable, Sendable, JSON.Coded {
        public var entries: [Box.IntegrationMappingTeams]?

        public init(entries: [Box.IntegrationMappingTeams]? = nil) {
            self.entries = entries
        }
    }
}
