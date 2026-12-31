public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMappingBoxItemSlack: Hashable, Sendable, JSON.Coded {
        public let type: Box.IntegrationMappingBoxItemSlack.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .folder
        }

        private init(type: Box.IntegrationMappingBoxItemSlack.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Box.IntegrationMappingBoxItemSlack.TypeValue {
    public var description: String { rawValue }
}

extension Box.IntegrationMappingBoxItemSlack {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}
