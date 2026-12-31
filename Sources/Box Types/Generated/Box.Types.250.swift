public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppItemEventSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AppItemEventSource.TypeValue
        public var appItemType: String
        public var user: Box.UserMini?
        public var group: Box.GroupMini?

        public init(id: String, appItemType: String, user: Box.UserMini? = nil, group: Box.GroupMini? = nil) {
            self.id = id
            self.appItemType = appItemType
            self.user = user
            self.group = group
            self.type = .appItem
        }

        private init(id: String, type: Box.AppItemEventSource.TypeValue, appItemType: String, user: Box.UserMini?, group: Box.GroupMini?) {
            self.id = id
            self.type = type
            self.appItemType = appItemType
            self.user = user
            self.group = group
        }
    }
}

extension Box.AppItemEventSource.TypeValue {
    public var description: String { rawValue }
}

extension Box.AppItemEventSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appItem = "app_item"
    }
}
