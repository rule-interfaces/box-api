public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiOptionsRules: Hashable, Sendable, JSON.Coded {
        public var multiSelect: Bool?
        public var selectableLevels: [Int64]?

        public init(multiSelect: Bool? = nil, selectableLevels: [Int64]? = nil) {
            self.multiSelect = multiSelect
            self.selectableLevels = selectableLevels
        }
    }
}
