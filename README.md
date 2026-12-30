# box-api

An unofficial interface for the Box API. Not affiliated with or endorsed by Box.

Box's API in Swift, generated from Box's own OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/box-api", branch: "main")`
- `.product(name: "Box", package: "box-api")`
- `.product(name: "Box HTTP Client", package: "box-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Box Test Support", package: "box-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Box` (library)
- `Box HTTP Client` (library)
- `Box Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Box

- `Box.API` (typealias)
- `Box.Path` (struct)
- `Box.Path.Agent` (struct)
- `Box.Path.Ai` (struct)
- `Box.Path.Ai.Ask` (struct)
- `Box.Path.Ai.Extract` (struct)
- `Box.Path.Ai.ExtractStructured` (struct)
- `Box.Path.Ai.TextGen` (struct)
- `Box.Path.AiAgentDefault` (struct)
- `Box.Path.AiAgents` (struct)
- `Box.Path.Authorize` (struct)
- `Box.Path.Collaboration` (struct)
- `Box.Path.CollaborationWhitelistEntries` (struct)
- `Box.Path.CollaborationWhitelistEntry` (struct)
- `Box.Path.CollaborationWhitelistExemptTarget` (struct)
- `Box.Path.CollaborationWhitelistExemptTargets` (struct)
- `Box.Path.Collaborations` (struct)
- `Box.Path.Collection` (struct)
- `Box.Path.Collection.Items` (struct)
- `Box.Path.Collections` (struct)
- `Box.Path.Comment` (struct)
- `Box.Path.Comments` (struct)
- `Box.Path.DevicePinner` (struct)
- `Box.Path.DevicePinners` (struct)
- `Box.Path.Enterprise` (struct)
- `Box.Path.Enterprise.DevicePinners` (struct)
- `Box.Path.Enterprises` (struct)
- `Box.Path.Events` (struct)
- `Box.Path.File` (struct)
- `Box.Path.File.AppItemAssociations` (struct)
- `Box.Path.File.Collaborations` (struct)
- `Box.Path.File.Comments` (struct)
- `Box.Path.File.Content` (struct)
- `Box.Path.File.FileVersion` (struct)
- `Box.Path.File.Metadata` (struct)
- `Box.Path.File.Metadata.Global` (struct)
- `Box.Path.File.Metadata.Global.BoxSkillsCards` (struct)
- `Box.Path.File.Tasks` (struct)
- `Box.Path.File.Template` (struct)
- `Box.Path.File.ThumbnailJpg` (struct)
- `Box.Path.File.ThumbnailPng` (struct)
- `Box.Path.File.Trash` (struct)
- `Box.Path.File.Versions` (struct)
- `Box.Path.File.Versions.Current` (struct)
- `Box.Path.File.Watermark` (struct)
- `Box.Path.FileRequest` (struct)
- `Box.Path.FileRequests` (struct)
- `Box.Path.FileVersionLegalHold` (struct)
- `Box.Path.FileVersionLegalHolds` (struct)
- `Box.Path.FileVersionRetention` (struct)
- `Box.Path.FileVersionRetentions` (struct)
- `Box.Path.Files` (struct)
- `Box.Path.Files.Content` (struct)
- `Box.Path.Files.UploadSession` (struct)
- `Box.Path.Files.UploadSession.Parts` (struct)
- `Box.Path.Files.UploadSessions` (struct)
- `Box.Path.Folder` (struct)
- `Box.Path.Folder.AppItemAssociations` (struct)
- `Box.Path.Folder.Collaborations` (struct)
- `Box.Path.Folder.Items` (struct)
- `Box.Path.Folder.Metadata` (struct)
- `Box.Path.Folder.Template` (struct)
- `Box.Path.Folder.Trash` (struct)
- `Box.Path.Folder.Watermark` (struct)
- `Box.Path.FolderLock` (struct)
- `Box.Path.FolderLocks` (struct)
- `Box.Path.Folders` (struct)
- `Box.Path.Folders.Trash` (struct)
- `Box.Path.Folders.Trash.Items` (struct)
- `Box.Path.Group` (struct)
- `Box.Path.Group.Collaborations` (struct)
- `Box.Path.Group.Memberships` (struct)
- `Box.Path.GroupMembership` (struct)
- `Box.Path.GroupMemberships` (struct)
- `Box.Path.Groups` (struct)
- `Box.Path.Groups.TerminateSessions` (struct)
- `Box.Path.IntegrationMappings` (struct)
- `Box.Path.IntegrationMappings.Slack` (struct)
- `Box.Path.IntegrationMappings.Slack.Item` (struct)
- `Box.Path.IntegrationMappings.Teams` (struct)
- `Box.Path.IntegrationMappings.Teams.Item` (struct)
- `Box.Path.Invite` (struct)
- `Box.Path.Invites` (struct)
- `Box.Path.LegalHoldPolicies` (struct)
- `Box.Path.LegalHoldPolicy` (struct)
- `Box.Path.LegalHoldPolicyAssignment` (struct)
- `Box.Path.LegalHoldPolicyAssignment.FileVersionsOnHold` (struct)
- `Box.Path.LegalHoldPolicyAssignment.FilesOnHold` (struct)
- `Box.Path.LegalHoldPolicyAssignments` (struct)
- `Box.Path.MetadataCascadePolicies` (struct)
- `Box.Path.MetadataCascadePolicy` (struct)
- `Box.Path.MetadataQueries` (struct)
- `Box.Path.MetadataQueries.ExecuteRead` (struct)
- `Box.Path.MetadataTaxonomies` (struct)
- `Box.Path.MetadataTemplates` (struct)
- `Box.Path.MetadataTemplates.Enterprise` (struct)
- `Box.Path.MetadataTemplates.Global` (struct)
- `Box.Path.MetadataTemplates.Item` (struct)
- `Box.Path.MetadataTemplates.Schema` (struct)
- `Box.Path.Namespace` (struct)
- `Box.Path.Oauth2` (struct)
- `Box.Path.Oauth2.Revoke` (struct)
- `Box.Path.Oauth2.Token` (struct)
- `Box.Path.RecentItems` (struct)
- `Box.Path.RetentionPolicies` (struct)
- `Box.Path.RetentionPolicy` (struct)
- `Box.Path.RetentionPolicy.Assignments` (struct)
- `Box.Path.RetentionPolicyAssignment` (struct)
- `Box.Path.RetentionPolicyAssignment.FileVersionsUnderRetention` (struct)
- `Box.Path.RetentionPolicyAssignment.FilesUnderRetention` (struct)
- `Box.Path.RetentionPolicyAssignments` (struct)
- `Box.Path.Search` (struct)
- `Box.Path.SharedItems` (struct)
- `Box.Path.ShieldInformationBarrier` (struct)
- `Box.Path.ShieldInformationBarrierReport` (struct)
- `Box.Path.ShieldInformationBarrierReports` (struct)
- `Box.Path.ShieldInformationBarrierSegment` (struct)
- `Box.Path.ShieldInformationBarrierSegmentMember` (struct)
- `Box.Path.ShieldInformationBarrierSegmentMembers` (struct)
- `Box.Path.ShieldInformationBarrierSegmentRestriction` (struct)
- `Box.Path.ShieldInformationBarrierSegmentRestrictions` (struct)
- `Box.Path.ShieldInformationBarrierSegments` (struct)
- `Box.Path.ShieldInformationBarriers` (struct)
- `Box.Path.ShieldInformationBarriers.ChangeStatus` (struct)
- `Box.Path.SignRequest` (struct)
- `Box.Path.SignRequests` (struct)
- `Box.Path.SignTemplates` (struct)
- `Box.Path.SignTemplates.Item` (struct)
- `Box.Path.Skill` (struct)
- `Box.Path.SkillInvocations` (struct)
- `Box.Path.StoragePolicies` (struct)
- `Box.Path.StoragePolicy` (struct)
- `Box.Path.StoragePolicyAssignment` (struct)
- `Box.Path.StoragePolicyAssignments` (struct)
- `Box.Path.Task` (struct)
- `Box.Path.Task.Assignments` (struct)
- `Box.Path.TaskAssignment` (struct)
- `Box.Path.TaskAssignments` (struct)
- `Box.Path.Tasks` (struct)
- `Box.Path.Taxonomy` (struct)
- `Box.Path.Taxonomy.LevelIndex` (struct)
- `Box.Path.Taxonomy.Levels` (struct)
- `Box.Path.Taxonomy.Node` (struct)
- `Box.Path.Taxonomy.Nodes` (struct)
- `Box.Path.TemplateKey` (struct)
- `Box.Path.TemplateKey.FieldKey` (struct)
- `Box.Path.TemplateKey.FieldKey.Options` (struct)
- `Box.Path.TemplateKey.Fields` (struct)
- `Box.Path.TemplateKey.Schema` (struct)
- `Box.Path.TermsOfService` (struct)
- `Box.Path.TermsOfServiceUserStatus` (struct)
- `Box.Path.TermsOfServiceUserStatuses` (struct)
- `Box.Path.TermsOfServices` (struct)
- `Box.Path.User` (struct)
- `Box.Path.User.Avatar` (struct)
- `Box.Path.User.EmailAlias` (struct)
- `Box.Path.User.EmailAliases` (struct)
- `Box.Path.User.Folder` (struct)
- `Box.Path.User.Folders` (struct)
- `Box.Path.User.Memberships` (struct)
- `Box.Path.Users` (struct)
- `Box.Path.Users.Me` (struct)
- `Box.Path.Users.TerminateSessions` (struct)
- `Box.Path.WebLink` (struct)
- `Box.Path.WebLink.Trash` (struct)
- `Box.Path.WebLinks` (struct)
- `Box.Path.Webhook` (struct)
- `Box.Path.Webhooks` (struct)
- `Box.Path.Workflow` (struct)
- `Box.Path.Workflows` (struct)
- `Box.Path.ZipDownload` (struct)
- `Box.Path.ZipDownload.Content` (struct)
- `Box.Path.ZipDownload.Status` (struct)
- `Box.Path.ZipDownloads` (struct)
- `Box.Token` (struct)
- `BoxContracts` (enum)
- `BoxContracts.API` (struct)
- `BoxContracts.API.Ai` (typealias)
- `BoxContracts.API.AiAgentDefault` (typealias)
- `BoxContracts.API.AiAgents` (typealias)
- `BoxContracts.API.Authorize` (typealias)
- `BoxContracts.API.CollaborationWhitelistEntries` (typealias)
- `BoxContracts.API.CollaborationWhitelistExemptTargets` (typealias)
- `BoxContracts.API.Collaborations` (typealias)
- `BoxContracts.API.Collections` (typealias)
- `BoxContracts.API.Comments` (typealias)
- `BoxContracts.API.DevicePinners` (typealias)
- `BoxContracts.API.Enterprises` (typealias)
- `BoxContracts.API.Events` (typealias)
- `BoxContracts.API.FileRequests` (typealias)
- `BoxContracts.API.FileVersionLegalHolds` (typealias)
- `BoxContracts.API.FileVersionRetentions` (typealias)
- `BoxContracts.API.Files` (typealias)
- `BoxContracts.API.FolderLocks` (typealias)
- `BoxContracts.API.Folders` (typealias)
- `BoxContracts.API.GroupMemberships` (typealias)
- `BoxContracts.API.Groups` (typealias)
- `BoxContracts.API.IntegrationMappings` (typealias)
- `BoxContracts.API.Interface` (protocol)
- `BoxContracts.API.Invites` (typealias)
- `BoxContracts.API.LegalHoldPolicies` (typealias)
- `BoxContracts.API.LegalHoldPolicyAssignments` (typealias)
- `BoxContracts.API.MetadataCascadePolicies` (typealias)
- `BoxContracts.API.MetadataQueries` (typealias)
- `BoxContracts.API.MetadataTaxonomies` (typealias)
- `BoxContracts.API.MetadataTemplates` (typealias)
- `BoxContracts.API.Oauth2` (typealias)
- `BoxContracts.API.RecentItems` (typealias)
- `BoxContracts.API.RetentionPolicies` (typealias)
- `BoxContracts.API.RetentionPolicyAssignments` (typealias)
- `BoxContracts.API.Search` (typealias)
- `BoxContracts.API.SharedItems` (typealias)
- `BoxContracts.API.ShieldInformationBarrierReports` (typealias)
- `BoxContracts.API.ShieldInformationBarrierSegmentMembers` (typealias)
- `BoxContracts.API.ShieldInformationBarrierSegmentRestrictions` (typealias)
- `BoxContracts.API.ShieldInformationBarrierSegments` (typealias)
- `BoxContracts.API.ShieldInformationBarriers` (typealias)
- `BoxContracts.API.SignRequests` (typealias)
- `BoxContracts.API.SignTemplates` (typealias)
- `BoxContracts.API.SkillInvocations` (typealias)
- `BoxContracts.API.StoragePolicies` (typealias)
- `BoxContracts.API.StoragePolicyAssignments` (typealias)
- `BoxContracts.API.TaskAssignments` (typealias)
- `BoxContracts.API.Tasks` (typealias)
- `BoxContracts.API.TermsOfServiceUserStatuses` (typealias)
- `BoxContracts.API.TermsOfServices` (typealias)
- `BoxContracts.API.Users` (typealias)
- `BoxContracts.API.WebLinks` (typealias)
- `BoxContracts.API.Webhooks` (typealias)
- `BoxContracts.API.Workflows` (typealias)
- `BoxContracts.API.ZipDownloads` (typealias)

### Box_Contracts_1

- `434` (generated declarations)

### Box_Contracts_2

- `357` (generated declarations)

### Box_Test_Support

- `BoxContracts.API.Laws` (enum)

### Box_Types

- `381` (generated declarations)

### Box_Types_1

- `506` (generated declarations)

## Operations

### `BoxContracts1.Authorize`

- `get(_:)`: `GET https://account.box.com/api/oauth2/authorize`

### `BoxContracts1.Collaborations`

- `get(collaborationId:_:)`: `GET /2.0/collaborations/{collaborationId}`
- `update(collaborationId:_:)`: `PUT /2.0/collaborations/{collaborationId}`
- `delete(collaborationId:)`: `DELETE /2.0/collaborations/{collaborationId}`
- `list(_:)`: `GET /2.0/collaborations`
- `create(_:_:)`: `POST /2.0/collaborations`

### `BoxContracts1.Comments`

- `get(commentId:_:)`: `GET /2.0/comments/{commentId}`
- `update(commentId:_:_:)`: `PUT /2.0/comments/{commentId}`
- `delete(commentId:)`: `DELETE /2.0/comments/{commentId}`
- `create(_:_:)`: `POST /2.0/comments`

### `BoxContracts1.FileRequests`

- `get(fileRequestId:)`: `GET /2.0/file_requests/{fileRequestId}`
- `update(fileRequestId:_:_:)`: `PUT /2.0/file_requests/{fileRequestId}`
- `delete(fileRequestId:)`: `DELETE /2.0/file_requests/{fileRequestId}`
- `copy(fileRequestId:_:)`: `POST /2.0/file_requests/{fileRequestId}/copy`

### `BoxContracts1.Files`

- `getSharedLink(fileId:)`: `GET /2.0/files/{fileId}?fields=shared_link`
- `updateSharedLink(fileId:_:)`: `PUT /2.0/files/{fileId}?fields=shared_link`
- `get(fileId:_:_:)`: `GET /2.0/files/{fileId}`
- `restore(fileId:_:_:)`: `POST /2.0/files/{fileId}`
- `update(fileId:_:_:_:)`: `PUT /2.0/files/{fileId}`
- `delete(fileId:_:)`: `DELETE /2.0/files/{fileId}`
- `uploadSessionsFileId(fileId:_:)`: `POST https://upload.box.com/api/2.0/files/{fileId}/upload_sessions`
- `copy(fileId:_:_:)`: `POST /2.0/files/{fileId}/copy`

### `BoxContracts1.Files.AppItemAssociations`

- `get(fileId:_:)`: `GET /2.0/files/{fileId}/app_item_associations`

### `BoxContracts1.Files.Collaborations`

- `get(fileId:_:)`: `GET /2.0/files/{fileId}/collaborations`

### `BoxContracts1.Files.Comments`

- `list(fileId:_:)`: `GET /2.0/files/{fileId}/comments`

### `BoxContracts1.Files.Content`

- `get(fileId:_:_:)`: `GET /2.0/files/{fileId}/content`
- `uploadVersion(fileId:_:_:_:)`: `POST https://upload.box.com/api/2.0/files/{fileId}/content`
- `upload(_:_:_:)`: `POST https://upload.box.com/api/2.0/files/content`
- `options(_:)`: `OPTIONS /2.0/files/content`

### `BoxContracts1.Files.Metadata`

- `get(fileId:_:)`: `GET /2.0/files/{fileId}/metadata`
- `get(fileId:scope:templateKey:_:)`: `GET /2.0/files/{fileId}/metadata/{scope}/{templateKey}`
- `create(fileId:scope:templateKey:_:)`: `POST /2.0/files/{fileId}/metadata/{scope}/{templateKey}`
- `update(fileId:scope:templateKey:_:)`: `PUT /2.0/files/{fileId}/metadata/{scope}/{templateKey}`
- `delete(fileId:scope:templateKey:)`: `DELETE /2.0/files/{fileId}/metadata/{scope}/{templateKey}`

### `BoxContracts1.Files.Metadata.Global.BoxSkillsCards`

- `get(fileId:)`: `GET /2.0/files/{fileId}/metadata/global/boxSkillsCards`
- `create(fileId:_:)`: `POST /2.0/files/{fileId}/metadata/global/boxSkillsCards`
- `update(fileId:_:)`: `PUT /2.0/files/{fileId}/metadata/global/boxSkillsCards`
- `delete(fileId:)`: `DELETE /2.0/files/{fileId}/metadata/global/boxSkillsCards`

### `BoxContracts1.Files.Tasks`

- `list(fileId:)`: `GET /2.0/files/{fileId}/tasks`

### `BoxContracts1.Files.ThumbnailJpg`

- `get(fileId:_:)`: `GET /2.0/files/{fileId}/thumbnail.jpg`

### `BoxContracts1.Files.ThumbnailPng`

- `get(fileId:_:)`: `GET /2.0/files/{fileId}/thumbnail.png`

### `BoxContracts1.Files.Trash`

- `get(fileId:_:)`: `GET /2.0/files/{fileId}/trash`
- `delete(fileId:)`: `DELETE /2.0/files/{fileId}/trash`

### `BoxContracts1.Files.UploadSessions`

- `create(_:)`: `POST https://upload.box.com/api/2.0/files/upload_sessions`
- `get(uploadSessionId:)`: `GET https://upload.box.com/api/2.0/files/upload_sessions/{uploadSessionId}`
- `uploadPart(uploadSessionId:_:_:)`: `PUT https://upload.box.com/api/2.0/files/upload_sessions/{uploadSessionId}`
- `delete(uploadSessionId:)`: `DELETE https://upload.box.com/api/2.0/files/upload_sessions/{uploadSessionId}`
- `plan(uploadSessionId:_:)`: `POST https://upload.box.com/api/2.0/files/upload_sessions/{uploadSessionId}/plan`
- `commit(uploadSessionId:_:_:)`: `POST https://upload.box.com/api/2.0/files/upload_sessions/{uploadSessionId}/commit`

### `BoxContracts1.Files.UploadSessions.Parts`

- `list(uploadSessionId:_:)`: `GET https://upload.box.com/api/2.0/files/upload_sessions/{uploadSessionId}/parts`

### `BoxContracts1.Files.Versions`

- `list(fileId:_:)`: `GET /2.0/files/{fileId}/versions`
- `get(fileId:fileVersionId:_:)`: `GET /2.0/files/{fileId}/versions/{fileVersionId}`
- `update(fileId:fileVersionId:_:)`: `PUT /2.0/files/{fileId}/versions/{fileVersionId}`
- `delete(fileId:fileVersionId:_:)`: `DELETE /2.0/files/{fileId}/versions/{fileVersionId}`

### `BoxContracts1.Files.Versions.Current`

- `create(fileId:_:_:)`: `POST /2.0/files/{fileId}/versions/current`

### `BoxContracts1.Files.Watermark`

- `get(fileId:)`: `GET /2.0/files/{fileId}/watermark`
- `update(fileId:_:)`: `PUT /2.0/files/{fileId}/watermark`
- `delete(fileId:)`: `DELETE /2.0/files/{fileId}/watermark`

### `BoxContracts1.FolderLocks`

- `get(_:)`: `GET /2.0/folder_locks`
- `create(_:)`: `POST /2.0/folder_locks`
- `delete(folderLockId:)`: `DELETE /2.0/folder_locks/{folderLockId}`

### `BoxContracts1.Folders`

- `getSharedLink(folderId:)`: `GET /2.0/folders/{folderId}?fields=shared_link`
- `updateSharedLink(folderId:_:)`: `PUT /2.0/folders/{folderId}?fields=shared_link`
- `get(folderId:_:_:)`: `GET /2.0/folders/{folderId}`
- `restore(folderId:_:_:)`: `POST /2.0/folders/{folderId}`
- `update(folderId:_:_:_:)`: `PUT /2.0/folders/{folderId}`
- `delete(folderId:_:_:)`: `DELETE /2.0/folders/{folderId}`
- `create(_:_:)`: `POST /2.0/folders`
- `copy(folderId:_:_:)`: `POST /2.0/folders/{folderId}/copy`

### `BoxContracts1.Folders.AppItemAssociations`

- `get(folderId:_:)`: `GET /2.0/folders/{folderId}/app_item_associations`

### `BoxContracts1.Folders.Collaborations`

- `get(folderId:_:)`: `GET /2.0/folders/{folderId}/collaborations`

### `BoxContracts1.Folders.Items`

- `list(folderId:_:_:)`: `GET /2.0/folders/{folderId}/items`

### `BoxContracts1.Folders.Metadata`

- `get(folderId:_:)`: `GET /2.0/folders/{folderId}/metadata`
- `get(folderId:scope:templateKey:)`: `GET /2.0/folders/{folderId}/metadata/{scope}/{templateKey}`
- `create(folderId:scope:templateKey:_:)`: `POST /2.0/folders/{folderId}/metadata/{scope}/{templateKey}`
- `update(folderId:scope:templateKey:_:)`: `PUT /2.0/folders/{folderId}/metadata/{scope}/{templateKey}`
- `delete(folderId:scope:templateKey:)`: `DELETE /2.0/folders/{folderId}/metadata/{scope}/{templateKey}`

### `BoxContracts1.Folders.Trash`

- `get(folderId:_:)`: `GET /2.0/folders/{folderId}/trash`
- `delete(folderId:)`: `DELETE /2.0/folders/{folderId}/trash`

### `BoxContracts1.Folders.Trash.Items`

- `list(_:)`: `GET /2.0/folders/trash/items`

### `BoxContracts1.Folders.Watermark`

- `get(folderId:)`: `GET /2.0/folders/{folderId}/watermark`
- `update(folderId:_:)`: `PUT /2.0/folders/{folderId}/watermark`
- `delete(folderId:)`: `DELETE /2.0/folders/{folderId}/watermark`

### `BoxContracts1.MetadataCascadePolicies`

- `get(_:)`: `GET /2.0/metadata_cascade_policies`
- `create(_:)`: `POST /2.0/metadata_cascade_policies`
- `get(metadataCascadePolicyId:)`: `GET /2.0/metadata_cascade_policies/{metadataCascadePolicyId}`
- `delete(metadataCascadePolicyId:)`: `DELETE /2.0/metadata_cascade_policies/{metadataCascadePolicyId}`
- `apply(metadataCascadePolicyId:_:)`: `POST /2.0/metadata_cascade_policies/{metadataCascadePolicyId}/apply`

### `BoxContracts1.MetadataQueries.ExecuteRead`

- `create(_:)`: `POST /2.0/metadata_queries/execute_read`

### `BoxContracts1.MetadataTemplates`

- `get(_:)`: `GET /2.0/metadata_templates`
- `get(templateId:)`: `GET /2.0/metadata_templates/{templateId}`

### `BoxContracts1.MetadataTemplates.Enterprise`

- `get(_:)`: `GET /2.0/metadata_templates/enterprise`

### `BoxContracts1.MetadataTemplates.Fields.Options`

- `get(scope:templateKey:fieldKey:_:)`: `GET /2.0/metadata_templates/{scope}/{templateKey}/fields/{fieldKey}/options`

### `BoxContracts1.MetadataTemplates.Global`

- `get(_:)`: `GET /2.0/metadata_templates/global`

### `BoxContracts1.MetadataTemplates.Schema`

- `get(scope:templateKey:)`: `GET /2.0/metadata_templates/{scope}/{templateKey}/schema`
- `update(scope:templateKey:_:)`: `PUT /2.0/metadata_templates/{scope}/{templateKey}/schema`
- `delete(scope:templateKey:)`: `DELETE /2.0/metadata_templates/{scope}/{templateKey}/schema`
- `create(_:)`: `POST /2.0/metadata_templates/schema`

### `BoxContracts1.Oauth2.Revoke`

- `create(_:)`: `POST /oauth2/revoke`

### `BoxContracts1.Oauth2.Token`

- `create(_:)`: `POST /oauth2/token`

### `BoxContracts1.Search`

- `get(_:)`: `GET /2.0/search`

### `BoxContracts1.SharedItems`

- `get(_:_:)`: `GET /2.0/shared_items`

### `BoxContracts1.TaskAssignments`

- `create(_:)`: `POST /2.0/task_assignments`
- `get(taskAssignmentId:)`: `GET /2.0/task_assignments/{taskAssignmentId}`
- `update(taskAssignmentId:_:)`: `PUT /2.0/task_assignments/{taskAssignmentId}`
- `delete(taskAssignmentId:)`: `DELETE /2.0/task_assignments/{taskAssignmentId}`

### `BoxContracts1.Tasks`

- `create(_:)`: `POST /2.0/tasks`
- `get(taskId:)`: `GET /2.0/tasks/{taskId}`
- `update(taskId:_:)`: `PUT /2.0/tasks/{taskId}`
- `delete(taskId:)`: `DELETE /2.0/tasks/{taskId}`

### `BoxContracts1.Tasks.Assignments`

- `list(taskId:)`: `GET /2.0/tasks/{taskId}/assignments`

### `BoxContracts1.Users`

- `list(_:)`: `GET /2.0/users`
- `create(_:_:)`: `POST /2.0/users`
- `get(userId:_:)`: `GET /2.0/users/{userId}`
- `update(userId:_:_:)`: `PUT /2.0/users/{userId}`
- `delete(userId:_:)`: `DELETE /2.0/users/{userId}`

### `BoxContracts1.Users.Avatar`

- `get(userId:)`: `GET /2.0/users/{userId}/avatar`
- `create(userId:_:)`: `POST /2.0/users/{userId}/avatar`
- `delete(userId:)`: `DELETE /2.0/users/{userId}/avatar`

### `BoxContracts1.Users.EmailAliases`

- `list(userId:)`: `GET /2.0/users/{userId}/email_aliases`
- `create(userId:_:)`: `POST /2.0/users/{userId}/email_aliases`
- `delete(userId:emailAliasId:)`: `DELETE /2.0/users/{userId}/email_aliases/{emailAliasId}`

### `BoxContracts1.Users.Folders`

- `update(userId:folderId:_:_:)`: `PUT /2.0/users/{userId}/folders/{folderId}`

### `BoxContracts1.Users.Me`

- `get(_:)`: `GET /2.0/users/me`

### `BoxContracts1.Users.Memberships`

- `list(userId:_:)`: `GET /2.0/users/{userId}/memberships`

### `BoxContracts1.Users.TerminateSessions`

- `create(_:)`: `POST /2.0/users/terminate_sessions`

### `BoxContracts1.WebLinks`

- `getSharedLink(webLinkId:)`: `GET /2.0/web_links/{webLinkId}?fields=shared_link`
- `updateSharedLink(webLinkId:_:)`: `PUT /2.0/web_links/{webLinkId}?fields=shared_link`
- `create(_:)`: `POST /2.0/web_links`
- `get(webLinkId:_:)`: `GET /2.0/web_links/{webLinkId}`
- `restore(webLinkId:_:_:)`: `POST /2.0/web_links/{webLinkId}`
- `update(webLinkId:_:)`: `PUT /2.0/web_links/{webLinkId}`
- `delete(webLinkId:)`: `DELETE /2.0/web_links/{webLinkId}`

### `BoxContracts1.WebLinks.Trash`

- `get(webLinkId:_:)`: `GET /2.0/web_links/{webLinkId}/trash`
- `delete(webLinkId:)`: `DELETE /2.0/web_links/{webLinkId}/trash`

### `BoxContracts2.Ai.Ask`

- `create(_:)`: `POST /2.0/ai/ask`

### `BoxContracts2.Ai.Extract`

- `create(_:)`: `POST /2.0/ai/extract`

### `BoxContracts2.Ai.ExtractStructured`

- `create(_:)`: `POST /2.0/ai/extract_structured`

### `BoxContracts2.Ai.TextGen`

- `create(_:)`: `POST /2.0/ai/text_gen`

### `BoxContracts2.AiAgentDefault`

- `get(_:)`: `GET /2.0/ai_agent_default`

### `BoxContracts2.AiAgents`

- `get(_:)`: `GET /2.0/ai_agents`
- `create(_:)`: `POST /2.0/ai_agents`
- `get(agentId:_:)`: `GET /2.0/ai_agents/{agentId}`
- `update(agentId:_:)`: `PUT /2.0/ai_agents/{agentId}`
- `delete(agentId:)`: `DELETE /2.0/ai_agents/{agentId}`

### `BoxContracts2.CollaborationWhitelistEntries`

- `get(_:)`: `GET /2.0/collaboration_whitelist_entries`
- `create(_:)`: `POST /2.0/collaboration_whitelist_entries`
- `get(collaborationWhitelistEntryId:)`: `GET /2.0/collaboration_whitelist_entries/{collaborationWhitelistEntryId}`
- `delete(collaborationWhitelistEntryId:)`: `DELETE /2.0/collaboration_whitelist_entries/{collaborationWhitelistEntryId}`

### `BoxContracts2.CollaborationWhitelistExemptTargets`

- `get(_:)`: `GET /2.0/collaboration_whitelist_exempt_targets`
- `create(_:)`: `POST /2.0/collaboration_whitelist_exempt_targets`
- `get(collaborationWhitelistExemptTargetId:)`: `GET /2.0/collaboration_whitelist_exempt_targets/{collaborationWhitelistExemptTargetId}`
- `delete(collaborationWhitelistExemptTargetId:)`: `DELETE /2.0/collaboration_whitelist_exempt_targets/{collaborationWhitelistExemptTargetId}`

### `BoxContracts2.Collections`

- `list(_:)`: `GET /2.0/collections`
- `get(collectionId:)`: `GET /2.0/collections/{collectionId}`

### `BoxContracts2.Collections.Items`

- `list(collectionId:_:)`: `GET /2.0/collections/{collectionId}/items`

### `BoxContracts2.DevicePinners`

- `get(devicePinnerId:)`: `GET /2.0/device_pinners/{devicePinnerId}`
- `delete(devicePinnerId:)`: `DELETE /2.0/device_pinners/{devicePinnerId}`

### `BoxContracts2.Enterprises.DevicePinners`

- `get(enterpriseId:_:)`: `GET /2.0/enterprises/{enterpriseId}/device_pinners`

### `BoxContracts2.Events`

- `get(_:)`: `GET /2.0/events`
- `options()`: `OPTIONS /2.0/events`

### `BoxContracts2.FileVersionLegalHolds`

- `get(fileVersionLegalHoldId:)`: `GET /2.0/file_version_legal_holds/{fileVersionLegalHoldId}`
- `get(_:)`: `GET /2.0/file_version_legal_holds`

### `BoxContracts2.FileVersionRetentions`

- `get(_:)`: `GET /2.0/file_version_retentions`
- `get(fileVersionRetentionId:)`: `GET /2.0/file_version_retentions/{fileVersionRetentionId}`

### `BoxContracts2.GroupMemberships`

- `create(_:_:)`: `POST /2.0/group_memberships`
- `get(groupMembershipId:_:)`: `GET /2.0/group_memberships/{groupMembershipId}`
- `update(groupMembershipId:_:_:)`: `PUT /2.0/group_memberships/{groupMembershipId}`
- `delete(groupMembershipId:)`: `DELETE /2.0/group_memberships/{groupMembershipId}`

### `BoxContracts2.Groups`

- `list(_:)`: `GET /2.0/groups`
- `create(_:_:)`: `POST /2.0/groups`
- `get(groupId:_:)`: `GET /2.0/groups/{groupId}`
- `update(groupId:_:_:)`: `PUT /2.0/groups/{groupId}`
- `delete(groupId:)`: `DELETE /2.0/groups/{groupId}`

### `BoxContracts2.Groups.Collaborations`

- `list(groupId:_:)`: `GET /2.0/groups/{groupId}/collaborations`

### `BoxContracts2.Groups.Memberships`

- `list(groupId:_:)`: `GET /2.0/groups/{groupId}/memberships`

### `BoxContracts2.Groups.TerminateSessions`

- `create(_:)`: `POST /2.0/groups/terminate_sessions`

### `BoxContracts2.IntegrationMappings.Slack`

- `get(_:)`: `GET /2.0/integration_mappings/slack`
- `create(_:)`: `POST /2.0/integration_mappings/slack`
- `update(integrationMappingId:_:)`: `PUT /2.0/integration_mappings/slack/{integrationMappingId}`
- `delete(integrationMappingId:)`: `DELETE /2.0/integration_mappings/slack/{integrationMappingId}`

### `BoxContracts2.IntegrationMappings.Teams`

- `get(_:)`: `GET /2.0/integration_mappings/teams`
- `create(_:)`: `POST /2.0/integration_mappings/teams`
- `update(integrationMappingId:_:)`: `PUT /2.0/integration_mappings/teams/{integrationMappingId}`
- `delete(integrationMappingId:)`: `DELETE /2.0/integration_mappings/teams/{integrationMappingId}`

### `BoxContracts2.Invites`

- `create(_:_:)`: `POST /2.0/invites`
- `get(inviteId:_:)`: `GET /2.0/invites/{inviteId}`

### `BoxContracts2.LegalHoldPolicies`

- `get(_:)`: `GET /2.0/legal_hold_policies`
- `create(_:)`: `POST /2.0/legal_hold_policies`
- `get(legalHoldPolicyId:)`: `GET /2.0/legal_hold_policies/{legalHoldPolicyId}`
- `update(legalHoldPolicyId:_:)`: `PUT /2.0/legal_hold_policies/{legalHoldPolicyId}`
- `delete(legalHoldPolicyId:)`: `DELETE /2.0/legal_hold_policies/{legalHoldPolicyId}`

### `BoxContracts2.LegalHoldPolicyAssignments`

- `get(_:)`: `GET /2.0/legal_hold_policy_assignments`
- `create(_:)`: `POST /2.0/legal_hold_policy_assignments`
- `get(legalHoldPolicyAssignmentId:)`: `GET /2.0/legal_hold_policy_assignments/{legalHoldPolicyAssignmentId}`
- `delete(legalHoldPolicyAssignmentId:)`: `DELETE /2.0/legal_hold_policy_assignments/{legalHoldPolicyAssignmentId}`

### `BoxContracts2.LegalHoldPolicyAssignments.FileVersionsOnHold`

- `get(legalHoldPolicyAssignmentId:_:)`: `GET /2.0/legal_hold_policy_assignments/{legalHoldPolicyAssignmentId}/file_versions_on_hold`

### `BoxContracts2.LegalHoldPolicyAssignments.FilesOnHold`

- `get(legalHoldPolicyAssignmentId:_:)`: `GET /2.0/legal_hold_policy_assignments/{legalHoldPolicyAssignmentId}/files_on_hold`

### `BoxContracts2.MetadataTaxonomies`

- `create(_:)`: `POST /2.0/metadata_taxonomies`
- `get(namespace:_:)`: `GET /2.0/metadata_taxonomies/{namespace}`
- `get(namespace:taxonomyKey:)`: `GET /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}`
- `update(namespace:taxonomyKey:_:)`: `PATCH /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}`
- `delete(namespace:taxonomyKey:)`: `DELETE /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}`
- `levelsAppend(namespace:taxonomyKey:_:)`: `POST /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/levels:append`
- `levelsTrim(namespace:taxonomyKey:)`: `POST /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/levels:trim`

### `BoxContracts2.MetadataTaxonomies.Levels`

- `create(namespace:taxonomyKey:_:)`: `POST /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/levels`
- `update(namespace:taxonomyKey:levelIndex:_:)`: `PATCH /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/levels/{levelIndex}`

### `BoxContracts2.MetadataTaxonomies.Nodes`

- `get(namespace:taxonomyKey:_:)`: `GET /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/nodes`
- `create(namespace:taxonomyKey:_:)`: `POST /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/nodes`
- `get(namespace:taxonomyKey:nodeId:)`: `GET /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/nodes/{nodeId}`
- `update(namespace:taxonomyKey:nodeId:_:)`: `PATCH /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/nodes/{nodeId}`
- `delete(namespace:taxonomyKey:nodeId:)`: `DELETE /2.0/metadata_taxonomies/{namespace}/{taxonomyKey}/nodes/{nodeId}`

### `BoxContracts2.RecentItems`

- `get(_:)`: `GET /2.0/recent_items`

### `BoxContracts2.RetentionPolicies`

- `get(_:)`: `GET /2.0/retention_policies`
- `create(_:)`: `POST /2.0/retention_policies`
- `get(retentionPolicyId:_:)`: `GET /2.0/retention_policies/{retentionPolicyId}`
- `update(retentionPolicyId:_:)`: `PUT /2.0/retention_policies/{retentionPolicyId}`
- `delete(retentionPolicyId:)`: `DELETE /2.0/retention_policies/{retentionPolicyId}`

### `BoxContracts2.RetentionPolicies.Assignments`

- `get(retentionPolicyId:_:)`: `GET /2.0/retention_policies/{retentionPolicyId}/assignments`

### `BoxContracts2.RetentionPolicyAssignments`

- `create(_:)`: `POST /2.0/retention_policy_assignments`
- `get(retentionPolicyAssignmentId:_:)`: `GET /2.0/retention_policy_assignments/{retentionPolicyAssignmentId}`
- `delete(retentionPolicyAssignmentId:)`: `DELETE /2.0/retention_policy_assignments/{retentionPolicyAssignmentId}`

### `BoxContracts2.RetentionPolicyAssignments.FileVersionsUnderRetention`

- `get(retentionPolicyAssignmentId:_:)`: `GET /2.0/retention_policy_assignments/{retentionPolicyAssignmentId}/file_versions_under_retention`

### `BoxContracts2.RetentionPolicyAssignments.FilesUnderRetention`

- `get(retentionPolicyAssignmentId:_:)`: `GET /2.0/retention_policy_assignments/{retentionPolicyAssignmentId}/files_under_retention`

### `BoxContracts2.ShieldInformationBarrierReports`

- `get(_:)`: `GET /2.0/shield_information_barrier_reports`
- `create(_:)`: `POST /2.0/shield_information_barrier_reports`
- `get(shieldInformationBarrierReportId:)`: `GET /2.0/shield_information_barrier_reports/{shieldInformationBarrierReportId}`

### `BoxContracts2.ShieldInformationBarrierSegmentMembers`

- `get(shieldInformationBarrierSegmentMemberId:)`: `GET /2.0/shield_information_barrier_segment_members/{shieldInformationBarrierSegmentMemberId}`
- `delete(shieldInformationBarrierSegmentMemberId:)`: `DELETE /2.0/shield_information_barrier_segment_members/{shieldInformationBarrierSegmentMemberId}`
- `get(_:)`: `GET /2.0/shield_information_barrier_segment_members`
- `create(_:)`: `POST /2.0/shield_information_barrier_segment_members`

### `BoxContracts2.ShieldInformationBarrierSegmentRestrictions`

- `get(shieldInformationBarrierSegmentRestrictionId:)`: `GET /2.0/shield_information_barrier_segment_restrictions/{shieldInformationBarrierSegmentRestrictionId}`
- `delete(shieldInformationBarrierSegmentRestrictionId:)`: `DELETE /2.0/shield_information_barrier_segment_restrictions/{shieldInformationBarrierSegmentRestrictionId}`
- `get(_:)`: `GET /2.0/shield_information_barrier_segment_restrictions`
- `create(_:)`: `POST /2.0/shield_information_barrier_segment_restrictions`

### `BoxContracts2.ShieldInformationBarrierSegments`

- `get(shieldInformationBarrierSegmentId:)`: `GET /2.0/shield_information_barrier_segments/{shieldInformationBarrierSegmentId}`
- `update(shieldInformationBarrierSegmentId:_:)`: `PUT /2.0/shield_information_barrier_segments/{shieldInformationBarrierSegmentId}`
- `delete(shieldInformationBarrierSegmentId:)`: `DELETE /2.0/shield_information_barrier_segments/{shieldInformationBarrierSegmentId}`
- `get(_:)`: `GET /2.0/shield_information_barrier_segments`
- `create(_:)`: `POST /2.0/shield_information_barrier_segments`

### `BoxContracts2.ShieldInformationBarriers`

- `get(shieldInformationBarrierId:)`: `GET /2.0/shield_information_barriers/{shieldInformationBarrierId}`
- `get(_:)`: `GET /2.0/shield_information_barriers`
- `create(_:)`: `POST /2.0/shield_information_barriers`

### `BoxContracts2.ShieldInformationBarriers.ChangeStatus`

- `create(_:)`: `POST /2.0/shield_information_barriers/change_status`

### `BoxContracts2.SignRequests`

- `cancel(signRequestId:_:)`: `POST /2.0/sign_requests/{signRequestId}/cancel`
- `resend(signRequestId:)`: `POST /2.0/sign_requests/{signRequestId}/resend`
- `get(signRequestId:)`: `GET /2.0/sign_requests/{signRequestId}`
- `get(_:)`: `GET /2.0/sign_requests`
- `create(_:)`: `POST /2.0/sign_requests`

### `BoxContracts2.SignTemplates`

- `get(_:)`: `GET /2.0/sign_templates`
- `get(templateId:)`: `GET /2.0/sign_templates/{templateId}`

### `BoxContracts2.SkillInvocations`

- `update(skillId:_:)`: `PUT /2.0/skill_invocations/{skillId}`

### `BoxContracts2.StoragePolicies`

- `get(_:)`: `GET /2.0/storage_policies`
- `get(storagePolicyId:)`: `GET /2.0/storage_policies/{storagePolicyId}`

### `BoxContracts2.StoragePolicyAssignments`

- `get(_:)`: `GET /2.0/storage_policy_assignments`
- `create(_:)`: `POST /2.0/storage_policy_assignments`
- `get(storagePolicyAssignmentId:)`: `GET /2.0/storage_policy_assignments/{storagePolicyAssignmentId}`
- `update(storagePolicyAssignmentId:_:)`: `PUT /2.0/storage_policy_assignments/{storagePolicyAssignmentId}`
- `delete(storagePolicyAssignmentId:)`: `DELETE /2.0/storage_policy_assignments/{storagePolicyAssignmentId}`

### `BoxContracts2.TermsOfServiceUserStatuses`

- `list(_:)`: `GET /2.0/terms_of_service_user_statuses`
- `create(_:)`: `POST /2.0/terms_of_service_user_statuses`
- `update(termsOfServiceUserStatusId:_:)`: `PUT /2.0/terms_of_service_user_statuses/{termsOfServiceUserStatusId}`

### `BoxContracts2.TermsOfServices`

- `list(_:)`: `GET /2.0/terms_of_services`
- `create(_:)`: `POST /2.0/terms_of_services`
- `get(termsOfServiceId:)`: `GET /2.0/terms_of_services/{termsOfServiceId}`
- `update(termsOfServiceId:_:)`: `PUT /2.0/terms_of_services/{termsOfServiceId}`

### `BoxContracts2.Webhooks`

- `get(_:)`: `GET /2.0/webhooks`
- `create(_:)`: `POST /2.0/webhooks`
- `get(webhookId:)`: `GET /2.0/webhooks/{webhookId}`
- `update(webhookId:_:)`: `PUT /2.0/webhooks/{webhookId}`
- `delete(webhookId:)`: `DELETE /2.0/webhooks/{webhookId}`

### `BoxContracts2.Workflows`

- `get(_:)`: `GET /2.0/workflows`
- `start(workflowId:_:)`: `POST /2.0/workflows/{workflowId}/start`

### `BoxContracts2.ZipDownloads`

- `create(_:)`: `POST /2.0/zip_downloads`

### `BoxContracts2.ZipDownloads.Content`

- `get(zipDownloadId:)`: `GET https://dl.boxcloud.com/2.0/zip_downloads/{zipDownloadId}/content`

### `BoxContracts2.ZipDownloads.Status`

- `get(zipDownloadId:)`: `GET /2.0/zip_downloads/{zipDownloadId}/status`

## Laws

- `Box.API.Laws.reads(_:)`

## Left out

- Following a download: `file(_:).content.getReply` answers with the `302` and its `Location`, or with the content where
  the client follows redirects itself.
- The session-specific upload addresses Box returns in `session_endpoints`: the calls on an upload session go to
  `upload.box.com`.

## Notice

Box's description of its API, in `Tests/Fixtures/openapi.json`, keeps its own licence, the Apache License 2.0
(`Tests/Fixtures/LICENSE`); `Tests/Fixtures/NOTICE.md` says where it comes from and how it is corrected. The AGPL and the
commercial licence cover only what this package adds. This package is unofficial and not affiliated with Box.
