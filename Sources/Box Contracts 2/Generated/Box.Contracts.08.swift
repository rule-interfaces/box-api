public import Box_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SkillInvocations: SkillInvocations.Interface, Sendable {
        public protocol Interface {
            func update(skillId: String, _ request: BoxContracts2.SkillInvocations.Request.Update) async throws(Box.Failure)
        }
    }
}

extension BoxContracts2.SkillInvocations: HTTP.Interface {}

extension BoxContracts2.SkillInvocations.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2.0/skill_invocations"
        \.skillId
        HTTP.Body.json(BoxContracts2.SkillInvocations.Request.Update.self)
    }
}

extension BoxContracts2.SkillInvocations {
    public enum Request {}
}

extension BoxContracts2.SkillInvocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: BoxContracts2.SkillInvocations.Request.Update.Status
        public var metadata: BoxContracts2.SkillInvocations.Request.Update.Metadata
        public var file: BoxContracts2.SkillInvocations.Request.Update.File
        public var fileVersion: BoxContracts2.SkillInvocations.Request.Update.FileVersion?
        public var usage: BoxContracts2.SkillInvocations.Request.Update.Usage?

        public init(
            status: BoxContracts2.SkillInvocations.Request.Update.Status,
            metadata: BoxContracts2.SkillInvocations.Request.Update.Metadata,
            file: BoxContracts2.SkillInvocations.Request.Update.File,
            fileVersion: BoxContracts2.SkillInvocations.Request.Update.FileVersion? = nil,
            usage: BoxContracts2.SkillInvocations.Request.Update.Usage? = nil
        ) {
            self.status = status
            self.metadata = metadata
            self.file = file
            self.fileVersion = fileVersion
            self.usage = usage
        }
    }
}

extension BoxContracts2.SkillInvocations.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoked": .invoked
            case "processing": .processing
            case "success": .success
            case "transient_failure": .transientFailure
            case "permanent_failure": .permanentFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoked: "invoked"
        case .processing: "processing"
        case .success: "success"
        case .transientFailure: "transient_failure"
        case .permanentFailure: "permanent_failure"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.SkillInvocations.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoked
        case processing
        case success
        case transientFailure
        case permanentFailure
        case other(String)
    }
}

extension BoxContracts2.SkillInvocations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var cards: [Box.SkillCard]?

        public init(cards: [Box.SkillCard]? = nil) {
            self.cards = cards
        }
    }
}

extension BoxContracts2.SkillInvocations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.SkillInvocations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileVersion: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var id: String?

        public init(type: String? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension BoxContracts2.SkillInvocations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var unit: String?
        public var value: Double?

        public init(unit: String? = nil, value: Double? = nil) {
            self.unit = unit
            self.value = value
        }
    }
}
