public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts1.Files.Metadata.Global {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BoxSkillsCards: BoxSkillsCards.Interface, Sendable {
        public protocol Interface {
            func get(fileId: String) async throws(Box.Failure) -> Box.SkillCardsMetadata
            func create(fileId: String, _ request: BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.Create) async throws(Box.Failure) -> Box.SkillCardsMetadata
            func update(fileId: String, _ request: [BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.UpdateBody]) async throws(Box.Failure) -> Box.SkillCardsMetadata
            func delete(fileId: String) async throws(Box.Failure)
        }
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards: HTTP.Interface {}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/files"
        \.fileId
        "metadata/global/boxSkillsCards"
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/files"
        \.fileId
        "metadata/global/boxSkillsCards"
        HTTP.Body.json(BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.Create.self)
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/files"
        \.fileId
        "metadata/global/boxSkillsCards"
        HTTP.Body.json([BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.UpdateBody].self, type: "application", subtype: "json-patch+json")
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2.0/files"
        \.fileId
        "metadata/global/boxSkillsCards"
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards {
    public enum Request {}
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cards: [Box.SkillCard]

        public init(cards: [Box.SkillCard]) {
            self.cards = cards
        }
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var op: String?
        public var path: String?
        public var value: BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.UpdateBody.Value?

        public init(op: String? = nil, path: String? = nil, value: BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.UpdateBody.Value? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.UpdateBody.Value {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("skill_card") && json["skill_card_type"] == .string("keyword") {
                    return .keywordSkillCard(try Box.KeywordSkillCard.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("skill_card") && json["skill_card_type"] == .string("timeline") {
                    return .timelineSkillCard(try Box.TimelineSkillCard.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("skill_card") && json["skill_card_type"] == .string("transcript") {
                    return .transcriptSkillCard(try Box.TranscriptSkillCard.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("skill_card") && json["skill_card_type"] == .string("status") { return .statusSkillCard(try Box.StatusSkillCard.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keywordSkillCard(let value): try Box.KeywordSkillCard.coder.json(value)
                case .timelineSkillCard(let value): try Box.TimelineSkillCard.coder.json(value)
                case .transcriptSkillCard(let value): try Box.TranscriptSkillCard.coder.json(value)
                case .statusSkillCard(let value): try Box.StatusSkillCard.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.UpdateBody {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case keywordSkillCard(Box.KeywordSkillCard)
        indirect case timelineSkillCard(Box.TimelineSkillCard)
        indirect case transcriptSkillCard(Box.TranscriptSkillCard)
        indirect case statusSkillCard(Box.StatusSkillCard)
        case other(JSON)
    }
}
