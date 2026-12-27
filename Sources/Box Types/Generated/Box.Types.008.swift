public import Box_Types_1
public import JSON

extension Box {
    public enum SkillCard: Hashable, Sendable, JSON.Coded {
        indirect case keywordSkillCard(Box.KeywordSkillCard)
        indirect case timelineSkillCard(Box.TimelineSkillCard)
        indirect case transcriptSkillCard(Box.TranscriptSkillCard)
        indirect case statusSkillCard(Box.StatusSkillCard)
        case other(JSON)
    }
}

extension Box.SkillCard {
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
