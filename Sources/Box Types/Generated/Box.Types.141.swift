public import JSON

extension Box {
    public enum AiTaxonomySource: Hashable, Sendable, JSON.Coded {
        indirect case aiTaxonomyReference(Box.AiTaxonomyReference)
        indirect case aiTaxonomyFileReference(Box.AiTaxonomyFileReference)
        case other(JSON)
    }
}

extension Box.AiTaxonomySource {
    public static var coder: Box.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .aiTaxonomyReference(try Box.AiTaxonomyReference.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .aiTaxonomyFileReference(try Box.AiTaxonomyFileReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .aiTaxonomyReference(let value): try Box.AiTaxonomyReference.coder.json(value)
                case .aiTaxonomyFileReference(let value): try Box.AiTaxonomyFileReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
