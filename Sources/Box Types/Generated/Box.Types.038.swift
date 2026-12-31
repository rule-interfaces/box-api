public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentFull: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        public var isReplyComment: Bool?
        public var message: String?
        public var createdBy: Box.UserMini?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var item: Box.CommentFull.Item?
        public var taggedMessage: String?

        public init(
            id: String? = nil,
            type: String? = nil,
            isReplyComment: Bool? = nil,
            message: String? = nil,
            createdBy: Box.UserMini? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            item: Box.CommentFull.Item? = nil,
            taggedMessage: String? = nil
        ) {
            self.id = id
            self.type = type
            self.isReplyComment = isReplyComment
            self.message = message
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.item = item
            self.taggedMessage = taggedMessage
        }
    }
}

extension Box.CommentFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?

        public init(id: String? = nil, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}
