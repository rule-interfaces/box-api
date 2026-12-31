public import Box_Types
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
        public var value: Box.SkillCard?

        public init(op: String? = nil, path: String? = nil, value: Box.SkillCard? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}
