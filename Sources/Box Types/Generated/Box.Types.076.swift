public import Box_Types_1
public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recordedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventId: String?
        public var createdBy: Box.Event.CreatedBy?
        public var eventType: String?
        public var sessionId: String?
        public var source: Box.Event.Source?
        public var additionalDetails: JSON?

        public init(
            type: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recordedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventId: String? = nil,
            createdBy: Box.Event.CreatedBy? = nil,
            eventType: String? = nil,
            sessionId: String? = nil,
            source: Box.Event.Source? = nil,
            additionalDetails: JSON? = nil
        ) {
            self.type = type
            self.createdAt = createdAt
            self.recordedAt = recordedAt
            self.eventId = eventId
            self.createdBy = createdBy
            self.eventType = eventType
            self.sessionId = sessionId
            self.source = source
            self.additionalDetails = additionalDetails
        }
    }
}

extension Box.Event.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.Event.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.Event.Source {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app_item") { return .appItemEventSource(try Box.AppItemEventSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .user(try Box.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .file(try Box.File.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folder") { return .folder(try Box.Folder.coder.parse(json: json)) }
                if json.isObject && Box.has(json, ["item_type", "item_id", "item_name"]) { return .eventSource(try Box.EventSource.coder.parse(json: json)) }
                if json.isObject { return .genericSource(try JSON.Dictionary(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Box.User.coder.json(value)
                case .eventSource(let value): try Box.EventSource.coder.json(value)
                case .file(let value): try Box.File.coder.json(value)
                case .folder(let value): try Box.Folder.coder.json(value)
                case .genericSource(let value): try JSON.Dictionary(JSON.coder).json(value)
                case .appItemEventSource(let value): try Box.AppItemEventSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Box.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.Event.CreatedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.Event.CreatedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}

extension Box.Event {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case user(Box.User)
        indirect case eventSource(Box.EventSource)
        indirect case file(Box.File)
        indirect case folder(Box.Folder)
        indirect case genericSource([String: JSON])
        indirect case appItemEventSource(Box.AppItemEventSource)
        case other(JSON)
    }
}
