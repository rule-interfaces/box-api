public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptSkillCard: Hashable, Sendable, JSON.Coded {
        public let type: Box.TranscriptSkillCard.TypeValue
        public let skillCardType: Box.TranscriptSkillCard.SkillCardType
        public var skill: Box.TranscriptSkillCard.Skill
        public var invocation: Box.TranscriptSkillCard.Invocation
        public var entries: [Box.TranscriptSkillCard.Entries]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var skillCardTitle: Box.TranscriptSkillCard.SkillCardTitle?
        public var duration: Int64?

        public init(
            skill: Box.TranscriptSkillCard.Skill,
            invocation: Box.TranscriptSkillCard.Invocation,
            entries: [Box.TranscriptSkillCard.Entries],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            skillCardTitle: Box.TranscriptSkillCard.SkillCardTitle? = nil,
            duration: Int64? = nil
        ) {
            self.skill = skill
            self.invocation = invocation
            self.entries = entries
            self.createdAt = createdAt
            self.skillCardTitle = skillCardTitle
            self.duration = duration
            self.type = .skillCard
            self.skillCardType = .transcript
        }

        private init(
            type: Box.TranscriptSkillCard.TypeValue,
            skillCardType: Box.TranscriptSkillCard.SkillCardType,
            skill: Box.TranscriptSkillCard.Skill,
            invocation: Box.TranscriptSkillCard.Invocation,
            entries: [Box.TranscriptSkillCard.Entries],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            skillCardTitle: Box.TranscriptSkillCard.SkillCardTitle?,
            duration: Int64?
        ) {
            self.type = type
            self.skillCardType = skillCardType
            self.skill = skill
            self.invocation = invocation
            self.entries = entries
            self.createdAt = createdAt
            self.skillCardTitle = skillCardTitle
            self.duration = duration
        }
    }
}

extension Box.TranscriptSkillCard.TypeValue {
    public var description: String { rawValue }
}

extension Box.TranscriptSkillCard.SkillCardType {
    public var description: String { rawValue }
}

extension Box.TranscriptSkillCard.Skill.TypeValue {
    public var description: String { rawValue }
}

extension Box.TranscriptSkillCard.Skill {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case service
    }
}

extension Box.TranscriptSkillCard.Invocation.TypeValue {
    public var description: String { rawValue }
}

extension Box.TranscriptSkillCard.Invocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillInvocation = "skill_invocation"
    }
}

extension Box.TranscriptSkillCard.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Appears: Hashable, Sendable, JSON.Coded {
        public var start: Int64?

        public init(start: Int64? = nil) {
            self.start = start
        }
    }
}

extension Box.TranscriptSkillCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillCard = "skill_card"
    }
}

extension Box.TranscriptSkillCard {
    public enum SkillCardType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcript
    }
}

extension Box.TranscriptSkillCard {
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

extension Box.TranscriptSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skill: Hashable, Sendable, JSON.Coded {
        public let type: Box.TranscriptSkillCard.Skill.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .service
        }

        private init(type: Box.TranscriptSkillCard.Skill.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.TranscriptSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let type: Box.TranscriptSkillCard.Invocation.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .skillInvocation
        }

        private init(type: Box.TranscriptSkillCard.Invocation.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.TranscriptSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var appears: [Box.TranscriptSkillCard.Entries.Appears]?

        public init(text: String? = nil, appears: [Box.TranscriptSkillCard.Entries.Appears]? = nil) {
            self.text = text
            self.appears = appears
        }
    }
}
