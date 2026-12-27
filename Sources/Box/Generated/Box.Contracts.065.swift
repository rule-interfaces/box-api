public import Box_Contracts_2
public import Box_Types
public import Box_Types_1

extension Box.Path {
    public struct SignRequests: Sendable {
        package let contract: BoxContracts.API
    }
}

extension Box.Path {
    public var signRequests: Box.Path.SignRequests { .init(contract: contract) }
}

extension Box.Path.SignRequests {
    public func get(marker: String? = nil, limit: Int64? = nil, senders: [String]? = nil, sharedRequests: Bool? = nil) async throws(Box.Failure) -> Box.SignRequests {
        try await self.contract.signRequests.get(BoxContracts2.SignRequests.Request.GetQuery(marker: marker, limit: limit, senders: senders, sharedRequests: sharedRequests))
    }

    public func create(
        signers: [Box.SignRequestCreateSigner],
        isDocumentPreparationNeeded: Bool? = nil,
        redirectUrl: String? = nil,
        declinedRedirectUrl: String? = nil,
        areTextSignaturesEnabled: Bool? = nil,
        emailSubject: String? = nil,
        emailMessage: String? = nil,
        areRemindersEnabled: Bool? = nil,
        name: String? = nil,
        prefillTags: [Box.SignRequestPrefillTag]? = nil,
        daysValid: Int64? = nil,
        externalId: String? = nil,
        templateId: String? = nil,
        externalSystemName: String? = nil,
        requestFlow: String? = nil,
        sourceFiles: [Box.FileBase?]? = nil,
        signatureColor: BoxContracts2.SignRequests.Request.Create.SignatureColor? = nil,
        parentFolder: BoxContracts2.SignRequests.Request.Create.ParentFolder? = nil
    ) async throws(Box.Failure) -> Box.SignRequest {
        try await self.contract.signRequests.create(
            BoxContracts2.SignRequests.Request.Create(
                signers: signers,
                isDocumentPreparationNeeded: isDocumentPreparationNeeded,
                redirectUrl: redirectUrl,
                declinedRedirectUrl: declinedRedirectUrl,
                areTextSignaturesEnabled: areTextSignaturesEnabled,
                emailSubject: emailSubject,
                emailMessage: emailMessage,
                areRemindersEnabled: areRemindersEnabled,
                name: name,
                prefillTags: prefillTags,
                daysValid: daysValid,
                externalId: externalId,
                templateId: templateId,
                externalSystemName: externalSystemName,
                requestFlow: requestFlow,
                sourceFiles: sourceFiles,
                signatureColor: signatureColor,
                parentFolder: parentFolder
            )
        )
    }
}
