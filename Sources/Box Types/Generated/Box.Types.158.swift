public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordSkillCard: Hashable, Sendable, JSON.Coded {
        public let type: Box.KeywordSkillCard.TypeValue
        public let skillCardType: Box.KeywordSkillCard.SkillCardType
        public var skill: Box.KeywordSkillCard.Skill
        public var invocation: Box.KeywordSkillCard.Invocation
        public var entries: [Box.KeywordSkillCard.Entries]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var skillCardTitle: Box.KeywordSkillCard.SkillCardTitle?

        public init(
            skill: Box.KeywordSkillCard.Skill,
            invocation: Box.KeywordSkillCard.Invocation,
            entries: [Box.KeywordSkillCard.Entries],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            skillCardTitle: Box.KeywordSkillCard.SkillCardTitle? = nil
        ) {
            self.skill = skill
            self.invocation = invocation
            self.entries = entries
            self.createdAt = createdAt
            self.skillCardTitle = skillCardTitle
            self.type = .skillCard
            self.skillCardType = .keyword
        }

        private init(
            type: Box.KeywordSkillCard.TypeValue,
            skillCardType: Box.KeywordSkillCard.SkillCardType,
            skill: Box.KeywordSkillCard.Skill,
            invocation: Box.KeywordSkillCard.Invocation,
            entries: [Box.KeywordSkillCard.Entries],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            skillCardTitle: Box.KeywordSkillCard.SkillCardTitle?
        ) {
            self.type = type
            self.skillCardType = skillCardType
            self.skill = skill
            self.invocation = invocation
            self.entries = entries
            self.createdAt = createdAt
            self.skillCardTitle = skillCardTitle
        }
    }
}

extension Box.KeywordSkillCard.TypeValue {
    public var description: String { rawValue }
}

extension Box.KeywordSkillCard.SkillCardType {
    public var description: String { rawValue }
}

extension Box.KeywordSkillCard.Skill.TypeValue {
    public var description: String { rawValue }
}

extension Box.KeywordSkillCard.Skill {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case service
    }
}

extension Box.KeywordSkillCard.Invocation.TypeValue {
    public var description: String { rawValue }
}

extension Box.KeywordSkillCard.Invocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillInvocation = "skill_invocation"
    }
}

extension Box.KeywordSkillCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillCard = "skill_card"
    }
}

extension Box.KeywordSkillCard {
    public enum SkillCardType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keyword
    }
}

extension Box.KeywordSkillCard {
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

extension Box.KeywordSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skill: Hashable, Sendable, JSON.Coded {
        public let type: Box.KeywordSkillCard.Skill.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .service
        }

        private init(type: Box.KeywordSkillCard.Skill.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.KeywordSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let type: Box.KeywordSkillCard.Invocation.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .skillInvocation
        }

        private init(type: Box.KeywordSkillCard.Invocation.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.KeywordSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}
