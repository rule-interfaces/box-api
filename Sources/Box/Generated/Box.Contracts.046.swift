public import Box_Types

extension Box.Path {
    public struct SkillInvocations: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var skillInvocations: Box.Path.SkillInvocations { .init(contract: contract) }
}
