public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppItemAssociation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AppItemAssociation.TypeValue
        public var appItem: Box.AppItemAssociation.AppItem
        public var item: Box.AppItemAssociatedItem

        public init(id: String, appItem: Box.AppItemAssociation.AppItem, item: Box.AppItemAssociatedItem) {
            self.id = id
            self.appItem = appItem
            self.item = item
            self.type = .appItemAssociation
        }

        private init(id: String, type: Box.AppItemAssociation.TypeValue, appItem: Box.AppItemAssociation.AppItem, item: Box.AppItemAssociatedItem) {
            self.id = id
            self.type = type
            self.appItem = appItem
            self.item = item
        }
    }
}

extension Box.AppItemAssociation.TypeValue {
    public var description: String { rawValue }
}

extension Box.AppItemAssociation.AppItem.TypeValue {
    public var description: String { rawValue }
}

extension Box.AppItemAssociation.AppItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appItem = "app_item"
    }
}

extension Box.AppItemAssociation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appItemAssociation = "app_item_association"
    }
}

extension Box.AppItemAssociation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.AppItemAssociation.AppItem.TypeValue
        public var applicationType: String

        public init(id: String, applicationType: String) {
            self.id = id
            self.applicationType = applicationType
            self.type = .appItem
        }

        private init(id: String, type: Box.AppItemAssociation.AppItem.TypeValue, applicationType: String) {
            self.id = id
            self.type = type
            self.applicationType = applicationType
        }
    }
}
