public import Box_Contracts_1
public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339

extension Box.Path {
    public struct Collaborations: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var collaborations: Box.Path.Collaborations { .init(contract: contract) }
}

extension Box.Path.Collaborations {
    public func list(fields: Box.Joined<String>? = nil, offset: Int64? = nil, limit: Int64? = nil) async throws(Box.Failure) -> Box.CollaborationsOffsetPaginated {
        try await self.contract.collaborations.list(BoxContracts1.Collaborations.Request.ListQuery(fields: fields, offset: offset, limit: limit))
    }

    public func create(
        item: BoxContracts1.Collaborations.Request.Create.Item,
        accessibleBy: BoxContracts1.Collaborations.Request.Create.AccessibleBy,
        role: BoxContracts1.Collaborations.Request.Create.Role,
        fields: Box.Joined<String>? = nil,
        notify: Bool? = nil,
        isAccessOnly: Bool? = nil,
        canViewPath: Bool? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Box.Failure) -> Box.Collaboration {
        try await self.contract.collaborations.create(
            BoxContracts1.Collaborations.Request.CreateQuery(fields: fields, notify: notify),
            BoxContracts1.Collaborations.Request.Create(item: item, accessibleBy: accessibleBy, role: role, isAccessOnly: isAccessOnly, canViewPath: canViewPath, expiresAt: expiresAt)
        )
    }
}
