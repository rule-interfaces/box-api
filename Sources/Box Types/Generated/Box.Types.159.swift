public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineSkillCard: Hashable, Sendable, JSON.Coded {
        public let type: Box.TimelineSkillCard.TypeValue
        public let skillCardType: Box.TimelineSkillCard.SkillCardType
        public var skill: Box.TimelineSkillCard.Skill
        public var invocation: Box.TimelineSkillCard.Invocation
        public var entries: [Box.TimelineSkillCard.Entries]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var skillCardTitle: Box.TimelineSkillCard.SkillCardTitle?
        public var duration: Int64?

        public init(
            skill: Box.TimelineSkillCard.Skill,
            invocation: Box.TimelineSkillCard.Invocation,
            entries: [Box.TimelineSkillCard.Entries],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            skillCardTitle: Box.TimelineSkillCard.SkillCardTitle? = nil,
            duration: Int64? = nil
        ) {
            self.skill = skill
            self.invocation = invocation
            self.entries = entries
            self.createdAt = createdAt
            self.skillCardTitle = skillCardTitle
            self.duration = duration
            self.type = .skillCard
            self.skillCardType = .timeline
        }

        private init(
            type: Box.TimelineSkillCard.TypeValue,
            skillCardType: Box.TimelineSkillCard.SkillCardType,
            skill: Box.TimelineSkillCard.Skill,
            invocation: Box.TimelineSkillCard.Invocation,
            entries: [Box.TimelineSkillCard.Entries],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            skillCardTitle: Box.TimelineSkillCard.SkillCardTitle?,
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

extension Box.TimelineSkillCard.TypeValue {
    public var description: String { rawValue }
}

extension Box.TimelineSkillCard.SkillCardType {
    public var description: String { rawValue }
}

extension Box.TimelineSkillCard.Skill.TypeValue {
    public var description: String { rawValue }
}

extension Box.TimelineSkillCard.Skill {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case service
    }
}

extension Box.TimelineSkillCard.Invocation.TypeValue {
    public var description: String { rawValue }
}

extension Box.TimelineSkillCard.Invocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillInvocation = "skill_invocation"
    }
}

extension Box.TimelineSkillCard.Entries {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Appears: Hashable, Sendable, JSON.Coded {
        public var start: Int64?
        public var end: Int64?

        public init(start: Int64? = nil, end: Int64? = nil) {
            self.start = start
            self.end = end
        }
    }
}

extension Box.TimelineSkillCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillCard = "skill_card"
    }
}

extension Box.TimelineSkillCard {
    public enum SkillCardType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeline
    }
}

extension Box.TimelineSkillCard {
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

extension Box.TimelineSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skill: Hashable, Sendable, JSON.Coded {
        public let type: Box.TimelineSkillCard.Skill.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .service
        }

        private init(type: Box.TimelineSkillCard.Skill.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.TimelineSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocation: Hashable, Sendable, JSON.Coded {
        public let type: Box.TimelineSkillCard.Invocation.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .skillInvocation
        }

        private init(type: Box.TimelineSkillCard.Invocation.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.TimelineSkillCard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var appears: [Box.TimelineSkillCard.Entries.Appears]?
        public var imageUrl: String?

        public init(text: String? = nil, appears: [Box.TimelineSkillCard.Entries.Appears]? = nil, imageUrl: String? = nil) {
            self.text = text
            self.appears = appears
            self.imageUrl = imageUrl
        }
    }
}
