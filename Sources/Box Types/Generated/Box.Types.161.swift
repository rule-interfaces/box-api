public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusSkillCard: Hashable, Sendable, JSON.Coded {
        public let type: Box.StatusSkillCard.TypeValue
        public let skillCardType: Box.StatusSkillCard.SkillCardType
        public var status: Box.StatusSkillCard.Status
        public var skill: Box.StatusSkillCard.Skill
        public var invocation: Box.StatusSkillCard.Invocation
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var skillCardTitle: Box.StatusSkillCard.SkillCardTitle?

        public init(
            status: Box.StatusSkillCard.Status,
            skill: Box.StatusSkillCard.Skill,
            invocation: Box.StatusSkillCard.Invocation,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            skillCardTitle: Box.StatusSkillCard.SkillCardTitle? = nil
        ) {
            self.status = status
            self.skill = skill
            self.invocation = invocation
            self.createdAt = createdAt
            self.skillCardTitle = skillCardTitle
            self.type = .skillCard
            self.skillCardType = .status
        }

        private init(
            type: Box.StatusSkillCard.TypeValue,
            skillCardType: Box.StatusSkillCard.SkillCardType,
            status: Box.StatusSkillCard.Status,
            skill: Box.StatusSkillCard.Skill,
            invocation: Box.StatusSkillCard.Invocation,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            skillCardTitle: Box.StatusSkillCard.SkillCardTitle?
        ) {
            self.type = type
            self.skillCardType = skillCardType
            self.status = status
            self.skill = skill
            self.invocation = invocation
            self.createdAt = createdAt
            self.skillCardTitle = skillCardTitle
        }
    }
}

extension Box.StatusSkillCard.TypeValue {
    public var description: String { rawValue }
}

extension Box.StatusSkillCard.SkillCardType {
    public var description: String { rawValue }
}

extension Box.StatusSkillCard.Status.Code {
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

extension Box.StatusSkillCard.Status {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoked
        case processing
        case success
        case transientFailure
        case permanentFailure
        case other(String)
    }
}

extension Box.StatusSkillCard.Skill.TypeValue {
    public var description: String { rawValue }
}

extension Box.StatusSkillCard.Skill {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case service
    }
}

extension Box.StatusSkillCard.Invocation.TypeValue {
    public var description: String { rawValue }
}

extension Box.StatusSkillCard.Invocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillInvocation = "skill_invocation"
    }
}

extension Box.StatusSkillCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillCard = "skill_card"
    }
}

extension Box.StatusSkillCard {
    public enum SkillCardType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case status
    }
}

extension Box.StatusSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillCardTitle: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: String?

        public init(message: String, code: String? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Box.StatusSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var code: Box.StatusSkillCard.Status.Code
        public var message: String?

        public init(code: Box.StatusSkillCard.Status.Code, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Box.StatusSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skill: Hashable, Sendable, JSON.Coded {
        public let type: Box.StatusSkillCard.Skill.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .service
        }

        private init(type: Box.StatusSkillCard.Skill.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.StatusSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let type: Box.StatusSkillCard.Invocation.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .skillInvocation
        }

        private init(type: Box.StatusSkillCard.Invocation.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}
