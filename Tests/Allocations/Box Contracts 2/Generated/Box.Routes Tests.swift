#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Box_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BoxContracts2.Invites.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.Invites.Create.route) }
            Self.record("BoxContracts2.Invites.Get.route", expected: 2) { Benchmark.consume(BoxContracts2.Invites.Get.route) }
            Self.record("BoxContracts2.Groups.TerminateSessions.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.Groups.TerminateSessions.Create.route) }
            Self.record("BoxContracts2.Groups.Memberships.List.route", expected: 3) { Benchmark.consume(BoxContracts2.Groups.Memberships.List.route) }
            Self.record("BoxContracts2.Groups.Collaborations.List.route", expected: 3) { Benchmark.consume(BoxContracts2.Groups.Collaborations.List.route) }
            Self.record("BoxContracts2.Groups.List.route", expected: 2) { Benchmark.consume(BoxContracts2.Groups.List.route) }
            Self.record("BoxContracts2.Groups.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.Groups.Create.route) }
            Self.record("BoxContracts2.Groups.Get.route", expected: 2) { Benchmark.consume(BoxContracts2.Groups.Get.route) }
            Self.record("BoxContracts2.Groups.Update.route", expected: 2) { Benchmark.consume(BoxContracts2.Groups.Update.route) }
            Self.record("BoxContracts2.Groups.Delete.route", expected: 2) { Benchmark.consume(BoxContracts2.Groups.Delete.route) }
            Self.record("BoxContracts2.GroupMemberships.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.GroupMemberships.Create.route) }
            Self.record("BoxContracts2.GroupMemberships.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.GroupMemberships.Get.route) }
            Self.record("BoxContracts2.GroupMemberships.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.GroupMemberships.Update.route) }
            Self.record("BoxContracts2.GroupMemberships.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.GroupMemberships.Delete.route) }
            Self.record("BoxContracts2.Webhooks.GetQuery.route", expected: 2) { Benchmark.consume(BoxContracts2.Webhooks.GetQuery.route) }
            Self.record("BoxContracts2.Webhooks.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.Webhooks.Create.route) }
            Self.record("BoxContracts2.Webhooks.GetWebhookId.route", expected: 2) { Benchmark.consume(BoxContracts2.Webhooks.GetWebhookId.route) }
            Self.record("BoxContracts2.Webhooks.Update.route", expected: 2) { Benchmark.consume(BoxContracts2.Webhooks.Update.route) }
            Self.record("BoxContracts2.Webhooks.Delete.route", expected: 2) { Benchmark.consume(BoxContracts2.Webhooks.Delete.route) }
            Self.record("BoxContracts2.SkillInvocations.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.SkillInvocations.Update.route) }
            Self.record("BoxContracts2.Events.Get.route", expected: 2) { Benchmark.consume(BoxContracts2.Events.Get.route) }
            Self.record("BoxContracts2.Events.Options.route", expected: 2) { Benchmark.consume(BoxContracts2.Events.Options.route) }
            Self.record("BoxContracts2.Collections.Items.List.route", expected: 3) { Benchmark.consume(BoxContracts2.Collections.Items.List.route) }
            Self.record("BoxContracts2.Collections.List.route", expected: 2) { Benchmark.consume(BoxContracts2.Collections.List.route) }
            Self.record("BoxContracts2.Collections.Get.route", expected: 2) { Benchmark.consume(BoxContracts2.Collections.Get.route) }
            Self.record("BoxContracts2.RecentItems.Get.route", expected: 2) { Benchmark.consume(BoxContracts2.RecentItems.Get.route) }
            Self.record("BoxContracts2.RetentionPolicies.Assignments.Get.route", expected: 4) { Benchmark.consume(BoxContracts2.RetentionPolicies.Assignments.Get.route) }
            Self.record("BoxContracts2.RetentionPolicies.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicies.GetQuery.route) }
            Self.record("BoxContracts2.RetentionPolicies.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicies.Create.route) }
            Self.record("BoxContracts2.RetentionPolicies.GetRetentionPolicyId.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicies.GetRetentionPolicyId.route) }
            Self.record("BoxContracts2.RetentionPolicies.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicies.Update.route) }
            Self.record("BoxContracts2.RetentionPolicies.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicies.Delete.route) }
            Self.record("BoxContracts2.RetentionPolicyAssignments.FilesUnderRetention.Get.route", expected: 4) {
                Benchmark.consume(BoxContracts2.RetentionPolicyAssignments.FilesUnderRetention.Get.route)
            }
            Self.record("BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention.Get.route", expected: 4) {
                Benchmark.consume(BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention.Get.route)
            }
            Self.record("BoxContracts2.RetentionPolicyAssignments.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicyAssignments.Create.route) }
            Self.record("BoxContracts2.RetentionPolicyAssignments.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicyAssignments.Get.route) }
            Self.record("BoxContracts2.RetentionPolicyAssignments.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.RetentionPolicyAssignments.Delete.route) }
            Self.record("BoxContracts2.LegalHoldPolicies.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicies.GetQuery.route) }
            Self.record("BoxContracts2.LegalHoldPolicies.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicies.Create.route) }
            Self.record("BoxContracts2.LegalHoldPolicies.GetLegalHoldPolicyId.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicies.GetLegalHoldPolicyId.route) }
            Self.record("BoxContracts2.LegalHoldPolicies.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicies.Update.route) }
            Self.record("BoxContracts2.LegalHoldPolicies.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicies.Delete.route) }
            Self.record("BoxContracts2.LegalHoldPolicyAssignments.FilesOnHold.Get.route", expected: 4) { Benchmark.consume(BoxContracts2.LegalHoldPolicyAssignments.FilesOnHold.Get.route) }
            Self.record("BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold.Get.route", expected: 4) {
                Benchmark.consume(BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold.Get.route)
            }
            Self.record("BoxContracts2.LegalHoldPolicyAssignments.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicyAssignments.GetQuery.route) }
            Self.record("BoxContracts2.LegalHoldPolicyAssignments.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicyAssignments.Create.route) }
            Self.record("BoxContracts2.LegalHoldPolicyAssignments.GetLegalHoldPolicyAssignmentId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.LegalHoldPolicyAssignments.GetLegalHoldPolicyAssignmentId.route)
            }
            Self.record("BoxContracts2.LegalHoldPolicyAssignments.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.LegalHoldPolicyAssignments.Delete.route) }
            Self.record("BoxContracts2.FileVersionRetentions.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.FileVersionRetentions.GetQuery.route) }
            Self.record("BoxContracts2.FileVersionRetentions.GetFileVersionRetentionId.route", expected: 3) { Benchmark.consume(BoxContracts2.FileVersionRetentions.GetFileVersionRetentionId.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("BoxContracts2.FileVersionLegalHolds.GetFileVersionLegalHoldId.route", expected: 3) { Benchmark.consume(BoxContracts2.FileVersionLegalHolds.GetFileVersionLegalHoldId.route) }
            Self.record("BoxContracts2.FileVersionLegalHolds.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.FileVersionLegalHolds.GetQuery.route) }
            Self.record("BoxContracts2.ShieldInformationBarriers.ChangeStatus.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarriers.ChangeStatus.Create.route) }
            Self.record("BoxContracts2.ShieldInformationBarriers.GetShieldInformationBarrierId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarriers.GetShieldInformationBarrierId.route)
            }
            Self.record("BoxContracts2.ShieldInformationBarriers.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarriers.GetQuery.route) }
            Self.record("BoxContracts2.ShieldInformationBarriers.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarriers.Create.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierReports.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierReports.GetQuery.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierReports.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierReports.Create.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierReports.GetShieldInformationBarrierReportId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarrierReports.GetShieldInformationBarrierReportId.route)
            }
            Self.record("BoxContracts2.ShieldInformationBarrierSegments.GetShieldInformationBarrierSegmentId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegments.GetShieldInformationBarrierSegmentId.route)
            }
            Self.record("BoxContracts2.ShieldInformationBarrierSegments.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegments.Update.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierSegments.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegments.Delete.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierSegments.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegments.GetQuery.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierSegments.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegments.Create.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentMembers.GetShieldInformationBarrierSegmentMemberId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentMembers.GetShieldInformationBarrierSegmentMemberId.route)
            }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentMembers.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentMembers.Delete.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentMembers.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentMembers.GetQuery.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentMembers.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentMembers.Create.route) }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentRestrictions.GetShieldInformationBarrierSegmentRestrictionId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentRestrictions.GetShieldInformationBarrierSegmentRestrictionId.route)
            }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Delete.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Delete.route)
            }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentRestrictions.GetQuery.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentRestrictions.GetQuery.route)
            }
            Self.record("BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Create.route", expected: 3) {
                Benchmark.consume(BoxContracts2.ShieldInformationBarrierSegmentRestrictions.Create.route)
            }
            Self.record("BoxContracts2.DevicePinners.Get.route", expected: 2) { Benchmark.consume(BoxContracts2.DevicePinners.Get.route) }
            Self.record("BoxContracts2.DevicePinners.Delete.route", expected: 2) { Benchmark.consume(BoxContracts2.DevicePinners.Delete.route) }
            Self.record("BoxContracts2.Enterprises.DevicePinners.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.Enterprises.DevicePinners.Get.route) }
            Self.record("BoxContracts2.TermsOfServices.List.route", expected: 3) { Benchmark.consume(BoxContracts2.TermsOfServices.List.route) }
            Self.record("BoxContracts2.TermsOfServices.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.TermsOfServices.Create.route) }
            Self.record("BoxContracts2.TermsOfServices.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.TermsOfServices.Get.route) }
            Self.record("BoxContracts2.TermsOfServices.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.TermsOfServices.Update.route) }
            Self.record("BoxContracts2.TermsOfServiceUserStatuses.List.route", expected: 3) { Benchmark.consume(BoxContracts2.TermsOfServiceUserStatuses.List.route) }
            Self.record("BoxContracts2.TermsOfServiceUserStatuses.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.TermsOfServiceUserStatuses.Create.route) }
            Self.record("BoxContracts2.TermsOfServiceUserStatuses.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.TermsOfServiceUserStatuses.Update.route) }
            Self.record("BoxContracts2.CollaborationWhitelistEntries.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.CollaborationWhitelistEntries.GetQuery.route) }
            Self.record("BoxContracts2.CollaborationWhitelistEntries.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.CollaborationWhitelistEntries.Create.route) }
            Self.record("BoxContracts2.CollaborationWhitelistEntries.GetCollaborationWhitelistEntryId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.CollaborationWhitelistEntries.GetCollaborationWhitelistEntryId.route)
            }
            Self.record("BoxContracts2.CollaborationWhitelistEntries.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.CollaborationWhitelistEntries.Delete.route) }
            Self.record("BoxContracts2.CollaborationWhitelistExemptTargets.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.CollaborationWhitelistExemptTargets.GetQuery.route) }
            Self.record("BoxContracts2.CollaborationWhitelistExemptTargets.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.CollaborationWhitelistExemptTargets.Create.route) }
            Self.record("BoxContracts2.CollaborationWhitelistExemptTargets.GetCollaborationWhitelistExemptTargetId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.CollaborationWhitelistExemptTargets.GetCollaborationWhitelistExemptTargetId.route)
            }
            Self.record("BoxContracts2.CollaborationWhitelistExemptTargets.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.CollaborationWhitelistExemptTargets.Delete.route) }
            Self.record("BoxContracts2.StoragePolicies.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.StoragePolicies.GetQuery.route) }
            Self.record("BoxContracts2.StoragePolicies.GetStoragePolicyId.route", expected: 3) { Benchmark.consume(BoxContracts2.StoragePolicies.GetStoragePolicyId.route) }
            Self.record("BoxContracts2.StoragePolicyAssignments.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.StoragePolicyAssignments.GetQuery.route) }
            Self.record("BoxContracts2.StoragePolicyAssignments.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.StoragePolicyAssignments.Create.route) }
            Self.record("BoxContracts2.StoragePolicyAssignments.GetStoragePolicyAssignmentId.route", expected: 3) {
                Benchmark.consume(BoxContracts2.StoragePolicyAssignments.GetStoragePolicyAssignmentId.route)
            }
            Self.record("BoxContracts2.StoragePolicyAssignments.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.StoragePolicyAssignments.Update.route) }
            Self.record("BoxContracts2.StoragePolicyAssignments.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.StoragePolicyAssignments.Delete.route) }
            Self.record("BoxContracts2.ZipDownloads.Content.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.ZipDownloads.Content.Get.route) }
            Self.record("BoxContracts2.ZipDownloads.Status.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.ZipDownloads.Status.Get.route) }
            Self.record("BoxContracts2.ZipDownloads.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.ZipDownloads.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("BoxContracts2.SignRequests.Cancel.route", expected: 3) { Benchmark.consume(BoxContracts2.SignRequests.Cancel.route) }
            Self.record("BoxContracts2.SignRequests.Resend.route", expected: 3) { Benchmark.consume(BoxContracts2.SignRequests.Resend.route) }
            Self.record("BoxContracts2.SignRequests.GetSignRequestId.route", expected: 2) { Benchmark.consume(BoxContracts2.SignRequests.GetSignRequestId.route) }
            Self.record("BoxContracts2.SignRequests.GetQuery.route", expected: 2) { Benchmark.consume(BoxContracts2.SignRequests.GetQuery.route) }
            Self.record("BoxContracts2.SignRequests.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.SignRequests.Create.route) }
            Self.record("BoxContracts2.Workflows.Get.route", expected: 2) { Benchmark.consume(BoxContracts2.Workflows.Get.route) }
            Self.record("BoxContracts2.Workflows.Start.route", expected: 3) { Benchmark.consume(BoxContracts2.Workflows.Start.route) }
            Self.record("BoxContracts2.SignTemplates.GetQuery.route", expected: 2) { Benchmark.consume(BoxContracts2.SignTemplates.GetQuery.route) }
            Self.record("BoxContracts2.SignTemplates.GetTemplateId.route", expected: 2) { Benchmark.consume(BoxContracts2.SignTemplates.GetTemplateId.route) }
            Self.record("BoxContracts2.IntegrationMappings.Slack.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Slack.Get.route) }
            Self.record("BoxContracts2.IntegrationMappings.Slack.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Slack.Create.route) }
            Self.record("BoxContracts2.IntegrationMappings.Slack.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Slack.Update.route) }
            Self.record("BoxContracts2.IntegrationMappings.Slack.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Slack.Delete.route) }
            Self.record("BoxContracts2.IntegrationMappings.Teams.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Teams.Get.route) }
            Self.record("BoxContracts2.IntegrationMappings.Teams.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Teams.Create.route) }
            Self.record("BoxContracts2.IntegrationMappings.Teams.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Teams.Update.route) }
            Self.record("BoxContracts2.IntegrationMappings.Teams.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.IntegrationMappings.Teams.Delete.route) }
            Self.record("BoxContracts2.Ai.Ask.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.Ai.Ask.Create.route) }
            Self.record("BoxContracts2.Ai.TextGen.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.Ai.TextGen.Create.route) }
            Self.record("BoxContracts2.Ai.Extract.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.Ai.Extract.Create.route) }
            Self.record("BoxContracts2.Ai.ExtractStructured.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.Ai.ExtractStructured.Create.route) }
            Self.record("BoxContracts2.AiAgentDefault.Get.route", expected: 3) { Benchmark.consume(BoxContracts2.AiAgentDefault.Get.route) }
            Self.record("BoxContracts2.AiAgents.GetQuery.route", expected: 2) { Benchmark.consume(BoxContracts2.AiAgents.GetQuery.route) }
            Self.record("BoxContracts2.AiAgents.Create.route", expected: 2) { Benchmark.consume(BoxContracts2.AiAgents.Create.route) }
            Self.record("BoxContracts2.AiAgents.GetAgentId.route", expected: 2) { Benchmark.consume(BoxContracts2.AiAgents.GetAgentId.route) }
            Self.record("BoxContracts2.AiAgents.Update.route", expected: 2) { Benchmark.consume(BoxContracts2.AiAgents.Update.route) }
            Self.record("BoxContracts2.AiAgents.Delete.route", expected: 2) { Benchmark.consume(BoxContracts2.AiAgents.Delete.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Levels.Create.route", expected: 4) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Levels.Create.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Levels.Update.route", expected: 4) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Levels.Update.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Nodes.GetNamespaceTaxonomyKeyQuery.route", expected: 4) {
                Benchmark.consume(BoxContracts2.MetadataTaxonomies.Nodes.GetNamespaceTaxonomyKeyQuery.route)
            }
            Self.record("BoxContracts2.MetadataTaxonomies.Nodes.Create.route", expected: 4) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Nodes.Create.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Nodes.GetNamespaceTaxonomyKeyNodeId.route", expected: 4) {
                Benchmark.consume(BoxContracts2.MetadataTaxonomies.Nodes.GetNamespaceTaxonomyKeyNodeId.route)
            }
            Self.record("BoxContracts2.MetadataTaxonomies.Nodes.Update.route", expected: 4) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Nodes.Update.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Nodes.Delete.route", expected: 4) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Nodes.Delete.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Create.route", expected: 3) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Create.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.GetNamespaceQuery.route", expected: 3) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.GetNamespaceQuery.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.GetNamespaceTaxonomyKey.route", expected: 3) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.GetNamespaceTaxonomyKey.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Update.route", expected: 3) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Update.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.Delete.route", expected: 3) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.Delete.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.LevelsAppend.route", expected: 4) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.LevelsAppend.route) }
            Self.record("BoxContracts2.MetadataTaxonomies.LevelsTrim.route", expected: 4) { Benchmark.consume(BoxContracts2.MetadataTaxonomies.LevelsTrim.route) }
        }
    }
#endif
