public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecentItem: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var item: Box.RecentItemResource?
        public var interactionType: Box.RecentItem.InteractionType?
        public var interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var interactionSharedLink: String?

        public init(
            type: String? = nil,
            item: Box.RecentItemResource? = nil,
            interactionType: Box.RecentItem.InteractionType? = nil,
            interactedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            interactionSharedLink: String? = nil
        ) {
            self.type = type
            self.item = item
            self.interactionType = interactionType
            self.interactedAt = interactedAt
            self.interactionSharedLink = interactionSharedLink
        }
    }
}

extension Box.RecentItem.InteractionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "item_preview": .itemPreview
            case "item_upload": .itemUpload
            case "item_comment": .itemComment
            case "item_open": .itemOpen
            case "item_modify": .itemModify
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemPreview: "item_preview"
        case .itemUpload: "item_upload"
        case .itemComment: "item_comment"
        case .itemOpen: "item_open"
        case .itemModify: "item_modify"
        case .other(let value): value
        }
    }
}

extension Box.RecentItem {
    public enum InteractionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemPreview
        case itemUpload
        case itemComment
        case itemOpen
        case itemModify
        case other(String)
    }
}
