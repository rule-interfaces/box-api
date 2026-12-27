#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Box_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BoxContracts1.Files.AppItemAssociations.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.AppItemAssociations.Get.route) }
            Self.record("BoxContracts1.Files.Content.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Content.Get.route) }
            Self.record("BoxContracts1.Files.Content.UploadVersion.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Content.UploadVersion.route) }
            Self.record("BoxContracts1.Files.Content.Upload.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.Content.Upload.route) }
            Self.record("BoxContracts1.Files.Content.Options.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.Content.Options.route) }
            Self.record("BoxContracts1.Files.UploadSessions.Parts.List.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.UploadSessions.Parts.List.route) }
            Self.record("BoxContracts1.Files.UploadSessions.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.UploadSessions.Create.route) }
            Self.record("BoxContracts1.Files.UploadSessions.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.UploadSessions.Get.route) }
            Self.record("BoxContracts1.Files.UploadSessions.UploadPart.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.UploadSessions.UploadPart.route) }
            Self.record("BoxContracts1.Files.UploadSessions.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.UploadSessions.Delete.route) }
            Self.record("BoxContracts1.Files.UploadSessions.Plan.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.UploadSessions.Plan.route) }
            Self.record("BoxContracts1.Files.UploadSessions.Commit.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.UploadSessions.Commit.route) }
            Self.record("BoxContracts1.Files.Collaborations.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Collaborations.Get.route) }
            Self.record("BoxContracts1.Files.Comments.List.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Comments.List.route) }
            Self.record("BoxContracts1.Files.Tasks.List.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Tasks.List.route) }
            Self.record("BoxContracts1.Files.Trash.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Trash.Get.route) }
            Self.record("BoxContracts1.Files.Trash.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Trash.Delete.route) }
            Self.record("BoxContracts1.Files.Versions.Current.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Versions.Current.Create.route) }
            Self.record("BoxContracts1.Files.Versions.List.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Versions.List.route) }
            Self.record("BoxContracts1.Files.Versions.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Versions.Get.route) }
            Self.record("BoxContracts1.Files.Versions.Update.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Versions.Update.route) }
            Self.record("BoxContracts1.Files.Versions.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Versions.Delete.route) }
            Self.record("BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Get.route) }
            Self.record("BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Create.route) }
            Self.record("BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Update.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Update.route) }
            Self.record("BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Metadata.Global.BoxSkillsCards.Delete.route) }
            Self.record("BoxContracts1.Files.Metadata.GetFileIdQuery.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Metadata.GetFileIdQuery.route) }
            Self.record("BoxContracts1.Files.Metadata.GetFileIdScope.route", expected: 4) { Benchmark.consume(BoxContracts1.Files.Metadata.GetFileIdScope.route) }
            Self.record("BoxContracts1.Files.Metadata.Create.route", expected: 4) { Benchmark.consume(BoxContracts1.Files.Metadata.Create.route) }
            Self.record("BoxContracts1.Files.Metadata.Update.route", expected: 4) { Benchmark.consume(BoxContracts1.Files.Metadata.Update.route) }
            Self.record("BoxContracts1.Files.Metadata.Delete.route", expected: 4) { Benchmark.consume(BoxContracts1.Files.Metadata.Delete.route) }
            Self.record("BoxContracts1.Files.Watermark.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Watermark.Get.route) }
            Self.record("BoxContracts1.Files.Watermark.Update.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Watermark.Update.route) }
            Self.record("BoxContracts1.Files.Watermark.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Watermark.Delete.route) }
            Self.record("BoxContracts1.Files.ThumbnailPng.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.ThumbnailPng.Get.route) }
            Self.record("BoxContracts1.Files.ThumbnailJpg.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.ThumbnailJpg.Get.route) }
            Self.record("BoxContracts1.Files.GetSharedLink.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.GetSharedLink.route) }
            Self.record("BoxContracts1.Files.UpdateSharedLink.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.UpdateSharedLink.route) }
            Self.record("BoxContracts1.Files.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.Get.route) }
            Self.record("BoxContracts1.Files.Restore.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.Restore.route) }
            Self.record("BoxContracts1.Files.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.Update.route) }
            Self.record("BoxContracts1.Files.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.Files.Delete.route) }
            Self.record("BoxContracts1.Files.UploadSessionsFileId.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.UploadSessionsFileId.route) }
            Self.record("BoxContracts1.Files.Copy.route", expected: 3) { Benchmark.consume(BoxContracts1.Files.Copy.route) }
            Self.record("BoxContracts1.Folders.AppItemAssociations.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.AppItemAssociations.Get.route) }
            Self.record("BoxContracts1.Folders.Items.List.route", expected: 4) { Benchmark.consume(BoxContracts1.Folders.Items.List.route) }
            Self.record("BoxContracts1.Folders.Collaborations.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Collaborations.Get.route) }
            Self.record("BoxContracts1.Folders.Trash.Items.List.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.Trash.Items.List.route) }
            Self.record("BoxContracts1.Folders.Trash.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Trash.Get.route) }
            Self.record("BoxContracts1.Folders.Trash.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Trash.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("BoxContracts1.Folders.Metadata.GetFolderIdQuery.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Metadata.GetFolderIdQuery.route) }
            Self.record("BoxContracts1.Folders.Metadata.GetFolderIdScope.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Metadata.GetFolderIdScope.route) }
            Self.record("BoxContracts1.Folders.Metadata.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Metadata.Create.route) }
            Self.record("BoxContracts1.Folders.Metadata.Update.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Metadata.Update.route) }
            Self.record("BoxContracts1.Folders.Metadata.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Metadata.Delete.route) }
            Self.record("BoxContracts1.Folders.Watermark.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Watermark.Get.route) }
            Self.record("BoxContracts1.Folders.Watermark.Update.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Watermark.Update.route) }
            Self.record("BoxContracts1.Folders.Watermark.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Watermark.Delete.route) }
            Self.record("BoxContracts1.Folders.GetSharedLink.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.GetSharedLink.route) }
            Self.record("BoxContracts1.Folders.UpdateSharedLink.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.UpdateSharedLink.route) }
            Self.record("BoxContracts1.Folders.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.Get.route) }
            Self.record("BoxContracts1.Folders.Restore.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.Restore.route) }
            Self.record("BoxContracts1.Folders.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.Update.route) }
            Self.record("BoxContracts1.Folders.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.Delete.route) }
            Self.record("BoxContracts1.Folders.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Folders.Create.route) }
            Self.record("BoxContracts1.Folders.Copy.route", expected: 3) { Benchmark.consume(BoxContracts1.Folders.Copy.route) }
            Self.record("BoxContracts1.WebLinks.Trash.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.WebLinks.Trash.Get.route) }
            Self.record("BoxContracts1.WebLinks.Trash.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.WebLinks.Trash.Delete.route) }
            Self.record("BoxContracts1.WebLinks.GetSharedLink.route", expected: 2) { Benchmark.consume(BoxContracts1.WebLinks.GetSharedLink.route) }
            Self.record("BoxContracts1.WebLinks.UpdateSharedLink.route", expected: 2) { Benchmark.consume(BoxContracts1.WebLinks.UpdateSharedLink.route) }
            Self.record("BoxContracts1.WebLinks.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.WebLinks.Create.route) }
            Self.record("BoxContracts1.WebLinks.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.WebLinks.Get.route) }
            Self.record("BoxContracts1.WebLinks.Restore.route", expected: 2) { Benchmark.consume(BoxContracts1.WebLinks.Restore.route) }
            Self.record("BoxContracts1.WebLinks.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.WebLinks.Update.route) }
            Self.record("BoxContracts1.WebLinks.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.WebLinks.Delete.route) }
            Self.record("BoxContracts1.Authorize.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Authorize.Get.route) }
            Self.record("BoxContracts1.Oauth2.Token.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Oauth2.Token.Create.route) }
            Self.record("BoxContracts1.Oauth2.Revoke.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Oauth2.Revoke.Create.route) }
            Self.record("BoxContracts1.FileRequests.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.FileRequests.Get.route) }
            Self.record("BoxContracts1.FileRequests.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.FileRequests.Update.route) }
            Self.record("BoxContracts1.FileRequests.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.FileRequests.Delete.route) }
            Self.record("BoxContracts1.FileRequests.Copy.route", expected: 3) { Benchmark.consume(BoxContracts1.FileRequests.Copy.route) }
            Self.record("BoxContracts1.FolderLocks.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.FolderLocks.Get.route) }
            Self.record("BoxContracts1.FolderLocks.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.FolderLocks.Create.route) }
            Self.record("BoxContracts1.FolderLocks.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.FolderLocks.Delete.route) }
            Self.record("BoxContracts1.MetadataTemplates.Schema.Get.route", expected: 4) { Benchmark.consume(BoxContracts1.MetadataTemplates.Schema.Get.route) }
            Self.record("BoxContracts1.MetadataTemplates.Schema.Update.route", expected: 4) { Benchmark.consume(BoxContracts1.MetadataTemplates.Schema.Update.route) }
            Self.record("BoxContracts1.MetadataTemplates.Schema.Delete.route", expected: 4) { Benchmark.consume(BoxContracts1.MetadataTemplates.Schema.Delete.route) }
            Self.record("BoxContracts1.MetadataTemplates.Schema.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataTemplates.Schema.Create.route) }
            Self.record("BoxContracts1.MetadataTemplates.Global.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataTemplates.Global.Get.route) }
            Self.record("BoxContracts1.MetadataTemplates.Enterprise.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataTemplates.Enterprise.Get.route) }
            Self.record("BoxContracts1.MetadataTemplates.Fields.Options.Get.route", expected: 5) { Benchmark.consume(BoxContracts1.MetadataTemplates.Fields.Options.Get.route) }
            Self.record("BoxContracts1.MetadataTemplates.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataTemplates.GetQuery.route) }
            Self.record("BoxContracts1.MetadataTemplates.GetTemplateId.route", expected: 4) { Benchmark.consume(BoxContracts1.MetadataTemplates.GetTemplateId.route) }
            Self.record("BoxContracts1.MetadataCascadePolicies.GetQuery.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataCascadePolicies.GetQuery.route) }
            Self.record("BoxContracts1.MetadataCascadePolicies.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataCascadePolicies.Create.route) }
            Self.record("BoxContracts1.MetadataCascadePolicies.GetMetadataCascadePolicyId.route", expected: 3) {
                Benchmark.consume(BoxContracts1.MetadataCascadePolicies.GetMetadataCascadePolicyId.route)
            }
            Self.record("BoxContracts1.MetadataCascadePolicies.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataCascadePolicies.Delete.route) }
            Self.record("BoxContracts1.MetadataCascadePolicies.Apply.route", expected: 4) { Benchmark.consume(BoxContracts1.MetadataCascadePolicies.Apply.route) }
            Self.record("BoxContracts1.MetadataQueries.ExecuteRead.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.MetadataQueries.ExecuteRead.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("BoxContracts1.Comments.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Comments.Get.route) }
            Self.record("BoxContracts1.Comments.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.Comments.Update.route) }
            Self.record("BoxContracts1.Comments.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.Comments.Delete.route) }
            Self.record("BoxContracts1.Comments.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Comments.Create.route) }
            Self.record("BoxContracts1.Collaborations.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Collaborations.Get.route) }
            Self.record("BoxContracts1.Collaborations.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.Collaborations.Update.route) }
            Self.record("BoxContracts1.Collaborations.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.Collaborations.Delete.route) }
            Self.record("BoxContracts1.Collaborations.List.route", expected: 2) { Benchmark.consume(BoxContracts1.Collaborations.List.route) }
            Self.record("BoxContracts1.Collaborations.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Collaborations.Create.route) }
            Self.record("BoxContracts1.Search.Get.route", expected: 4) { Benchmark.consume(BoxContracts1.Search.Get.route) }
            Self.record("BoxContracts1.Tasks.Assignments.List.route", expected: 3) { Benchmark.consume(BoxContracts1.Tasks.Assignments.List.route) }
            Self.record("BoxContracts1.Tasks.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Tasks.Create.route) }
            Self.record("BoxContracts1.Tasks.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Tasks.Get.route) }
            Self.record("BoxContracts1.Tasks.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.Tasks.Update.route) }
            Self.record("BoxContracts1.Tasks.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.Tasks.Delete.route) }
            Self.record("BoxContracts1.TaskAssignments.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.TaskAssignments.Create.route) }
            Self.record("BoxContracts1.TaskAssignments.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.TaskAssignments.Get.route) }
            Self.record("BoxContracts1.TaskAssignments.Update.route", expected: 3) { Benchmark.consume(BoxContracts1.TaskAssignments.Update.route) }
            Self.record("BoxContracts1.TaskAssignments.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.TaskAssignments.Delete.route) }
            Self.record("BoxContracts1.SharedItems.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.SharedItems.Get.route) }
            Self.record("BoxContracts1.Users.Me.Get.route", expected: 2) { Benchmark.consume(BoxContracts1.Users.Me.Get.route) }
            Self.record("BoxContracts1.Users.TerminateSessions.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.TerminateSessions.Create.route) }
            Self.record("BoxContracts1.Users.Avatar.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.Avatar.Get.route) }
            Self.record("BoxContracts1.Users.Avatar.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.Avatar.Create.route) }
            Self.record("BoxContracts1.Users.Avatar.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.Avatar.Delete.route) }
            Self.record("BoxContracts1.Users.EmailAliases.List.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.EmailAliases.List.route) }
            Self.record("BoxContracts1.Users.EmailAliases.Create.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.EmailAliases.Create.route) }
            Self.record("BoxContracts1.Users.EmailAliases.Delete.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.EmailAliases.Delete.route) }
            Self.record("BoxContracts1.Users.Memberships.List.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.Memberships.List.route) }
            Self.record("BoxContracts1.Users.Folders.Update.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.Folders.Update.route) }
            Self.record("BoxContracts1.Users.List.route", expected: 2) { Benchmark.consume(BoxContracts1.Users.List.route) }
            Self.record("BoxContracts1.Users.Create.route", expected: 2) { Benchmark.consume(BoxContracts1.Users.Create.route) }
            Self.record("BoxContracts1.Users.Get.route", expected: 3) { Benchmark.consume(BoxContracts1.Users.Get.route) }
            Self.record("BoxContracts1.Users.Update.route", expected: 2) { Benchmark.consume(BoxContracts1.Users.Update.route) }
            Self.record("BoxContracts1.Users.Delete.route", expected: 2) { Benchmark.consume(BoxContracts1.Users.Delete.route) }
        }
    }
#endif
