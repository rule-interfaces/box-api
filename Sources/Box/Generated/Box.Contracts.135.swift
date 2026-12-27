public import Box_Contracts_2
public import Box_Types

extension Box.Path {
    public struct Skill: Sendable {
        package let contract: BoxContracts.API
        package let skillId: String
    }
}

extension Box.Path {
    public func skill(_ skillId: String) -> Box.Path.Skill { .init(contract: contract, skillId: skillId) }
}

extension Box.Path.Skill {
    public func update(
        status: BoxContracts2.SkillInvocations.Request.Update.Status,
        metadata: BoxContracts2.SkillInvocations.Request.Update.Metadata,
        file: BoxContracts2.SkillInvocations.Request.Update.File,
        fileVersion: BoxContracts2.SkillInvocations.Request.Update.FileVersion? = nil,
        usage: BoxContracts2.SkillInvocations.Request.Update.Usage? = nil
    ) async throws(Box.Failure) {
        try await self.contract.skillInvocations.update(
            skillId: self.skillId,
            BoxContracts2.SkillInvocations.Request.Update(status: status, metadata: metadata, file: file, fileVersion: fileVersion, usage: usage)
        )
    }
}
