public import Coder
public import Email
import Email_JSON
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
        public var createdBy: Box.CommentFull.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var item: Box.CommentFull.Item?
        public var taggedMessage: String?

        public init(
            id: String? = nil,
            type: String? = nil,
            isReplyComment: Bool? = nil,
            message: String? = nil,
            createdBy: Box.CommentFull.CreatedBy? = nil,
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

extension Box.CommentFull.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.CommentFull.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.CommentFull {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.CommentFull.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.CommentFull.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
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
