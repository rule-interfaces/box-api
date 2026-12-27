public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AppItem.TypeValue
        public var applicationType: String

        public init(id: String, applicationType: String) {
            self.id = id
            self.applicationType = applicationType
            self.type = .appItem
        }

        private init(id: String, type: Box.AppItem.TypeValue, applicationType: String) {
            self.id = id
            self.type = type
            self.applicationType = applicationType
        }
    }
}

extension Box.AppItem.TypeValue {
    public var description: String { rawValue }
}

extension Box.AppItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appItem = "app_item"
    }
}
