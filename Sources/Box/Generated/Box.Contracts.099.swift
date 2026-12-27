public import Box_Contracts_1
public import Box_Types

extension Box.Path.File.Metadata.Global {
    public struct BoxSkillsCards: Sendable {
        package let contract: BoxContracts.API
        package let fileId: String
    }
}

extension Box.Path.File.Metadata.Global {
    public var boxSkillsCards: Box.Path.File.Metadata.Global.BoxSkillsCards { .init(contract: contract, fileId: fileId) }
}

extension Box.Path.File.Metadata.Global.BoxSkillsCards {
    public func get() async throws(Box.Failure) -> Box.SkillCardsMetadata { try await self.contract.files.metadata.global.boxSkillsCards.get(fileId: self.fileId) }

    public func create(cards: [Box.SkillCard]) async throws(Box.Failure) -> Box.SkillCardsMetadata {
        try await self.contract.files.metadata.global.boxSkillsCards.create(fileId: self.fileId, BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.Create(cards: cards))
    }

    public func update(_ request: [BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Request.UpdateBody]) async throws(Box.Failure) -> Box.SkillCardsMetadata {
        try await self.contract.files.metadata.global.boxSkillsCards.update(fileId: self.fileId, request)
    }

    public func delete() async throws(Box.Failure) { try await self.contract.files.metadata.global.boxSkillsCards.delete(fileId: self.fileId) }
}
