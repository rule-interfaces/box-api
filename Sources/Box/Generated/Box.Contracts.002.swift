public import Box_Types

extension Box {
    public struct Path: Sendable {
        package let contract: BoxContracts.API

        public init(_ api: BoxContracts.API) { contract = api }
    }
}
