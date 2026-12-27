public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceScope: Hashable, Sendable, JSON.Coded {
        public var scope: Box.ResourceScope.Scope?
        public var object: Box.Resource?

        public init(scope: Box.ResourceScope.Scope? = nil, object: Box.Resource? = nil) {
            self.scope = scope
            self.object = object
        }
    }
}

extension Box.ResourceScope.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "annotation_edit": .annotationEdit
            case "annotation_view_all": .annotationViewAll
            case "annotation_view_self": .annotationViewSelf
            case "base_explorer": .baseExplorer
            case "base_picker": .basePicker
            case "base_preview": .basePreview
            case "base_upload": .baseUpload
            case "item_delete": .itemDelete
            case "item_download": .itemDownload
            case "item_preview": .itemPreview
            case "item_rename": .itemRename
            case "item_share": .itemShare
            case "item_upload": .itemUpload
            case "item_read": .itemRead
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annotationEdit: "annotation_edit"
        case .annotationViewAll: "annotation_view_all"
        case .annotationViewSelf: "annotation_view_self"
        case .baseExplorer: "base_explorer"
        case .basePicker: "base_picker"
        case .basePreview: "base_preview"
        case .baseUpload: "base_upload"
        case .itemDelete: "item_delete"
        case .itemDownload: "item_download"
        case .itemPreview: "item_preview"
        case .itemRename: "item_rename"
        case .itemShare: "item_share"
        case .itemUpload: "item_upload"
        case .itemRead: "item_read"
        case .other(let value): value
        }
    }
}

extension Box.ResourceScope {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annotationEdit
        case annotationViewAll
        case annotationViewSelf
        case baseExplorer
        case basePicker
        case basePreview
        case baseUpload
        case itemDelete
        case itemDownload
        case itemPreview
        case itemRename
        case itemShare
        case itemUpload
        case itemRead
        case other(String)
    }
}
