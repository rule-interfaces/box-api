public import Box_Contracts_1
public import Box_Contracts_2
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BoxContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var files: BoxContracts1.Files { get }
            var folders: BoxContracts1.Folders { get }
            var webLinks: BoxContracts1.WebLinks { get }
            var authorize: BoxContracts1.Authorize { get }
            var oauth2: BoxContracts1.Oauth2 { get }
            var fileRequests: BoxContracts1.FileRequests { get }
            var folderLocks: BoxContracts1.FolderLocks { get }
            var metadataTemplates: BoxContracts1.MetadataTemplates { get }
            var metadataCascadePolicies: BoxContracts1.MetadataCascadePolicies { get }
            var metadataQueries: BoxContracts1.MetadataQueries { get }
            var comments: BoxContracts1.Comments { get }
            var collaborations: BoxContracts1.Collaborations { get }
            var search: BoxContracts1.Search { get }
            var tasks: BoxContracts1.Tasks { get }
            var taskAssignments: BoxContracts1.TaskAssignments { get }
            var sharedItems: BoxContracts1.SharedItems { get }
            var users: BoxContracts1.Users { get }
            var invites: BoxContracts2.Invites { get }
            var groups: BoxContracts2.Groups { get }
            var groupMemberships: BoxContracts2.GroupMemberships { get }
            var webhooks: BoxContracts2.Webhooks { get }
            var skillInvocations: BoxContracts2.SkillInvocations { get }
            var events: BoxContracts2.Events { get }
            var collections: BoxContracts2.Collections { get }
            var recentItems: BoxContracts2.RecentItems { get }
            var retentionPolicies: BoxContracts2.RetentionPolicies { get }
            var retentionPolicyAssignments: BoxContracts2.RetentionPolicyAssignments { get }
            var legalHoldPolicies: BoxContracts2.LegalHoldPolicies { get }
            var legalHoldPolicyAssignments: BoxContracts2.LegalHoldPolicyAssignments { get }
            var fileVersionRetentions: BoxContracts2.FileVersionRetentions { get }
            var fileVersionLegalHolds: BoxContracts2.FileVersionLegalHolds { get }
            var shieldInformationBarriers: BoxContracts2.ShieldInformationBarriers { get }
            var shieldInformationBarrierReports: BoxContracts2.ShieldInformationBarrierReports { get }
            var shieldInformationBarrierSegments: BoxContracts2.ShieldInformationBarrierSegments { get }
            var shieldInformationBarrierSegmentMembers: BoxContracts2.ShieldInformationBarrierSegmentMembers { get }
            var shieldInformationBarrierSegmentRestrictions: BoxContracts2.ShieldInformationBarrierSegmentRestrictions { get }
            var devicePinners: BoxContracts2.DevicePinners { get }
            var enterprises: BoxContracts2.Enterprises { get }
            var termsOfServices: BoxContracts2.TermsOfServices { get }
            var termsOfServiceUserStatuses: BoxContracts2.TermsOfServiceUserStatuses { get }
            var collaborationWhitelistEntries: BoxContracts2.CollaborationWhitelistEntries { get }
            var collaborationWhitelistExemptTargets: BoxContracts2.CollaborationWhitelistExemptTargets { get }
            var storagePolicies: BoxContracts2.StoragePolicies { get }
            var storagePolicyAssignments: BoxContracts2.StoragePolicyAssignments { get }
            var zipDownloads: BoxContracts2.ZipDownloads { get }
            var signRequests: BoxContracts2.SignRequests { get }
            var workflows: BoxContracts2.Workflows { get }
            var signTemplates: BoxContracts2.SignTemplates { get }
            var integrationMappings: BoxContracts2.IntegrationMappings { get }
            var ai: BoxContracts2.Ai { get }
            var aiAgentDefault: BoxContracts2.AiAgentDefault { get }
            var aiAgents: BoxContracts2.AiAgents { get }
            var metadataTaxonomies: BoxContracts2.MetadataTaxonomies { get }
        }
    }
}

extension BoxContracts.API: HTTP.Interface {}

extension BoxContracts.API {
    public typealias Files = BoxContracts1.Files
}

extension BoxContracts.API {
    public typealias Folders = BoxContracts1.Folders
}

extension BoxContracts.API {
    public typealias WebLinks = BoxContracts1.WebLinks
}

extension BoxContracts.API {
    public typealias Authorize = BoxContracts1.Authorize
}

extension BoxContracts.API {
    public typealias Oauth2 = BoxContracts1.Oauth2
}

extension BoxContracts.API {
    public typealias FileRequests = BoxContracts1.FileRequests
}

extension BoxContracts.API {
    public typealias FolderLocks = BoxContracts1.FolderLocks
}

extension BoxContracts.API {
    public typealias MetadataTemplates = BoxContracts1.MetadataTemplates
}

extension BoxContracts.API {
    public typealias MetadataCascadePolicies = BoxContracts1.MetadataCascadePolicies
}

extension BoxContracts.API {
    public typealias MetadataQueries = BoxContracts1.MetadataQueries
}

extension BoxContracts.API {
    public typealias Comments = BoxContracts1.Comments
}

extension BoxContracts.API {
    public typealias Collaborations = BoxContracts1.Collaborations
}

extension BoxContracts.API {
    public typealias Search = BoxContracts1.Search
}

extension BoxContracts.API {
    public typealias Tasks = BoxContracts1.Tasks
}

extension BoxContracts.API {
    public typealias TaskAssignments = BoxContracts1.TaskAssignments
}

extension BoxContracts.API {
    public typealias SharedItems = BoxContracts1.SharedItems
}

extension BoxContracts.API {
    public typealias Users = BoxContracts1.Users
}

extension BoxContracts.API {
    public typealias Invites = BoxContracts2.Invites
}

extension BoxContracts.API {
    public typealias Groups = BoxContracts2.Groups
}

extension BoxContracts.API {
    public typealias GroupMemberships = BoxContracts2.GroupMemberships
}

extension BoxContracts.API {
    public typealias Webhooks = BoxContracts2.Webhooks
}

extension BoxContracts.API {
    public typealias SkillInvocations = BoxContracts2.SkillInvocations
}

extension BoxContracts.API {
    public typealias Events = BoxContracts2.Events
}

extension BoxContracts.API {
    public typealias Collections = BoxContracts2.Collections
}

extension BoxContracts.API {
    public typealias RecentItems = BoxContracts2.RecentItems
}

extension BoxContracts.API {
    public typealias RetentionPolicies = BoxContracts2.RetentionPolicies
}

extension BoxContracts.API {
    public typealias RetentionPolicyAssignments = BoxContracts2.RetentionPolicyAssignments
}

extension BoxContracts.API {
    public typealias LegalHoldPolicies = BoxContracts2.LegalHoldPolicies
}

extension BoxContracts.API {
    public typealias LegalHoldPolicyAssignments = BoxContracts2.LegalHoldPolicyAssignments
}

extension BoxContracts.API {
    public typealias FileVersionRetentions = BoxContracts2.FileVersionRetentions
}

extension BoxContracts.API {
    public typealias FileVersionLegalHolds = BoxContracts2.FileVersionLegalHolds
}

extension BoxContracts.API {
    public typealias ShieldInformationBarriers = BoxContracts2.ShieldInformationBarriers
}

extension BoxContracts.API {
    public typealias ShieldInformationBarrierReports = BoxContracts2.ShieldInformationBarrierReports
}

extension BoxContracts.API {
    public typealias ShieldInformationBarrierSegments = BoxContracts2.ShieldInformationBarrierSegments
}

extension BoxContracts.API {
    public typealias ShieldInformationBarrierSegmentMembers = BoxContracts2.ShieldInformationBarrierSegmentMembers
}

extension BoxContracts.API {
    public typealias ShieldInformationBarrierSegmentRestrictions = BoxContracts2.ShieldInformationBarrierSegmentRestrictions
}

extension BoxContracts.API {
    public typealias DevicePinners = BoxContracts2.DevicePinners
}

extension BoxContracts.API {
    public typealias Enterprises = BoxContracts2.Enterprises
}

extension BoxContracts.API {
    public typealias TermsOfServices = BoxContracts2.TermsOfServices
}

extension BoxContracts.API {
    public typealias TermsOfServiceUserStatuses = BoxContracts2.TermsOfServiceUserStatuses
}

extension BoxContracts.API {
    public typealias CollaborationWhitelistEntries = BoxContracts2.CollaborationWhitelistEntries
}

extension BoxContracts.API {
    public typealias CollaborationWhitelistExemptTargets = BoxContracts2.CollaborationWhitelistExemptTargets
}

extension BoxContracts.API {
    public typealias StoragePolicies = BoxContracts2.StoragePolicies
}

extension BoxContracts.API {
    public typealias StoragePolicyAssignments = BoxContracts2.StoragePolicyAssignments
}

extension BoxContracts.API {
    public typealias ZipDownloads = BoxContracts2.ZipDownloads
}

extension BoxContracts.API {
    public typealias SignRequests = BoxContracts2.SignRequests
}

extension BoxContracts.API {
    public typealias Workflows = BoxContracts2.Workflows
}

extension BoxContracts.API {
    public typealias SignTemplates = BoxContracts2.SignTemplates
}

extension BoxContracts.API {
    public typealias IntegrationMappings = BoxContracts2.IntegrationMappings
}

extension BoxContracts.API {
    public typealias Ai = BoxContracts2.Ai
}

extension BoxContracts.API {
    public typealias AiAgentDefault = BoxContracts2.AiAgentDefault
}

extension BoxContracts.API {
    public typealias AiAgents = BoxContracts2.AiAgents
}

extension BoxContracts.API {
    public typealias MetadataTaxonomies = BoxContracts2.MetadataTaxonomies
}
