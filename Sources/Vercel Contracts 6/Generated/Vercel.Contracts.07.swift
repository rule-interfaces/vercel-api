import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2

extension VercelContracts6.V3.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: VercelContracts6.V3.Teams.Members.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V3.Teams.Members.Reply.List
        }
    }
}

extension VercelContracts6.V3.Teams.Members: HTTP.Interface {}

extension VercelContracts6.V3.Teams.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/teams"
        \.teamId
        "members"
        HTTP.Query.form(VercelContracts6.V3.Teams.Members.Request.ListQuery.self)
    }
}

extension VercelContracts6.V3.Teams.Members {
    public enum Request {}
}

extension VercelContracts6.V3.Teams.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var since: Double?
        public var until: Double?
        public var search: String?
        public var role: VercelContracts6.V3.Teams.Members.Request.ListQuery.Role?
        @Named("excludeProject")
        public var excludeProject: String?
        @Named("eligibleMembersForProjectId")
        public var eligibleMembersForProjectId: String?
        public var slug: String?

        public init(
            limit: Double? = nil,
            since: Double? = nil,
            until: Double? = nil,
            search: String? = nil,
            role: VercelContracts6.V3.Teams.Members.Request.ListQuery.Role? = nil,
            excludeProject: String? = nil,
            eligibleMembersForProjectId: String? = nil,
            slug: String? = nil
        ) {
            self.limit = limit
            self.since = since
            self.until = until
            self.search = search
            self.role = role
            self.excludeProject = excludeProject
            self.eligibleMembersForProjectId = eligibleMembersForProjectId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V3.Teams.Members {
    public enum Reply {}
}

extension VercelContracts6.V3.Teams.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var members: [VercelContracts6.V3.Teams.Members.Reply.List.Members]
        public var pagination: Vercel.Pagination6
        @Named("emailInviteCodes")
        public var emailInviteCodes: [VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes]?

        public init(
            members: [VercelContracts6.V3.Teams.Members.Reply.List.Members],
            pagination: Vercel.Pagination6,
            emailInviteCodes: [VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes]? = nil
        ) {
            self.members = members
            self.pagination = pagination
            self.emailInviteCodes = emailInviteCodes
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Request.ListQuery.Role {
    public var description: String { rawValue }
}

extension VercelContracts6.V3.Teams.Members.Request.ListQuery {
    public enum Role: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case owner = "OWNER"
        case member = "MEMBER"
        case developer = "DEVELOPER"
        case security = "SECURITY"
        case billing = "BILLING"
        case viewer = "VIEWER"
        case viewerForPlus = "VIEWER_FOR_PLUS"
        case contributor = "CONTRIBUTOR"
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.Projects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "PROJECT_DEVELOPER": .projectDeveloper
            case "PROJECT_GUEST": .projectGuest
            case "PROJECT_VIEWER": .projectViewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .projectDeveloper: "PROJECT_DEVELOPER"
        case .projectGuest: "PROJECT_GUEST"
        case .projectViewer: "PROJECT_VIEWER"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AiGatewayBudgetManager": .aiGatewayBudgetManager
            case "AiGatewayCredits": .aiGatewayCredits
            case "AiGatewaySettings": .aiGatewaySettings
            case "AiGatewayTranscriptsManager": .aiGatewayTranscriptsManager
            case "AiGatewayTranscriptsViewer": .aiGatewayTranscriptsViewer
            case "AiGatewayUser": .aiGatewayUser
            case "AiTranscriptsFromTeamViewer": .aiTranscriptsFromTeamViewer
            case "ConnectorManager": .connectorManager
            case "ConnectorProjectDeveloper": .connectorProjectDeveloper
            case "CreateProject": .createProject
            case "EnvVariableManager": .envVariableManager
            case "EnvironmentManager": .environmentManager
            case "FullProductionDeployment": .fullProductionDeployment
            case "IntegrationManager": .integrationManager
            case "OrgAdmin": .orgAdmin
            case "OrgViewer": .orgViewer
            case "UsageViewer": .usageViewer
            case "V0Builder": .v0Builder
            case "V0Chatter": .v0Chatter
            case "V0Viewer": .v0Viewer
            case "WorkflowDecryptor": .workflowDecryptor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiGatewayBudgetManager: "AiGatewayBudgetManager"
        case .aiGatewayCredits: "AiGatewayCredits"
        case .aiGatewaySettings: "AiGatewaySettings"
        case .aiGatewayTranscriptsManager: "AiGatewayTranscriptsManager"
        case .aiGatewayTranscriptsViewer: "AiGatewayTranscriptsViewer"
        case .aiGatewayUser: "AiGatewayUser"
        case .aiTranscriptsFromTeamViewer: "AiTranscriptsFromTeamViewer"
        case .connectorManager: "ConnectorManager"
        case .connectorProjectDeveloper: "ConnectorProjectDeveloper"
        case .createProject: "CreateProject"
        case .envVariableManager: "EnvVariableManager"
        case .environmentManager: "EnvironmentManager"
        case .fullProductionDeployment: "FullProductionDeployment"
        case .integrationManager: "IntegrationManager"
        case .orgAdmin: "OrgAdmin"
        case .orgViewer: "OrgViewer"
        case .usageViewer: "UsageViewer"
        case .v0Builder: "V0Builder"
        case .v0Chatter: "V0Chatter"
        case .v0Viewer: "V0Viewer"
        case .workflowDecryptor: "WorkflowDecryptor"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes {
    public enum Projects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes {
    public enum TeamPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiGatewayBudgetManager
        case aiGatewayCredits
        case aiGatewaySettings
        case aiGatewayTranscriptsManager
        case aiGatewayTranscriptsViewer
        case aiGatewayUser
        case aiTranscriptsFromTeamViewer
        case connectorManager
        case connectorProjectDeveloper
        case createProject
        case envVariableManager
        case environmentManager
        case fullProductionDeployment
        case integrationManager
        case orgAdmin
        case orgViewer
        case usageViewer
        case v0Builder
        case v0Chatter
        case v0Viewer
        case workflowDecryptor
        case other(String)
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes {
    public enum TeamRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.Members.MembershipSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "organization-directory": .organizationDirectory
            case "team-directory": .teamDirectory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .organizationDirectory: "organization-directory"
        case .teamDirectory: "team-directory"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.Members.Projects.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "PROJECT_DEVELOPER": .projectDeveloper
            case "PROJECT_GUEST": .projectGuest
            case "PROJECT_VIEWER": .projectViewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .projectDeveloper: "PROJECT_DEVELOPER"
        case .projectGuest: "PROJECT_GUEST"
        case .projectViewer: "PROJECT_VIEWER"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.Members.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.Members.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.Members {
    public enum MembershipSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case organizationDirectory
        case teamDirectory
        case other(String)
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var role: VercelContracts6.V3.Teams.Members.Reply.List.Members.Projects.Role?

        public init(id: String, name: String, role: VercelContracts6.V3.Teams.Members.Reply.List.Members.Projects.Role? = nil) {
            self.id = id
            self.name = name
            self.role = role
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List.Members {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailInviteCodes: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("isDSyncUser")
        public var isDSyncUser: Bool
        @Named("accessGroups")
        public var accessGroups: [String]?
        @Named("createdAt")
        public var createdAt: Double?
        public var email: String?
        public var entitlements: [String]?
        public var expired: Bool?
        public var projects: [String: VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.Projects]?
        public var role: VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.Role?
        @Named("teamPermissions")
        public var teamPermissions: [VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamPermissions]?
        @Named("teamRoles")
        public var teamRoles: [VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamRoles]?

        public init(
            id: String,
            isDSyncUser: Bool,
            accessGroups: [String]? = nil,
            createdAt: Double? = nil,
            email: String? = nil,
            entitlements: [String]? = nil,
            expired: Bool? = nil,
            projects: [String: VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.Projects]? = nil,
            role: VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.Role? = nil,
            teamPermissions: [VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamPermissions]? = nil,
            teamRoles: [VercelContracts6.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamRoles]? = nil
        ) {
            self.id = id
            self.isDSyncUser = isDSyncUser
            self.accessGroups = accessGroups
            self.createdAt = createdAt
            self.email = email
            self.entitlements = entitlements
            self.expired = expired
            self.projects = projects
            self.role = role
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
        }
    }
}

extension VercelContracts6.V3.Teams.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var confirmed: Bool
        @Named("createdAt")
        public var createdAt: Double
        public var email: String
        @Named("membershipSource")
        public var membershipSource: VercelContracts6.V3.Teams.Members.Reply.List.Members.MembershipSource
        public var role: VercelContracts6.V3.Teams.Members.Reply.List.Members.Role
        public var uid: String
        public var username: String
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double?
        public var avatar: String?
        public var bitbucket: Vercel.Bitbucket?
        public var github: Vercel.Bitbucket?
        public var gitlab: Vercel.Bitbucket?
        @Named("isEnterpriseManaged")
        public var isEnterpriseManaged: Bool?
        @Named("joinedFrom")
        public var joinedFrom: Vercel.JoinedFrom?
        public var name: String?
        public var projects: [VercelContracts6.V3.Teams.Members.Reply.List.Members.Projects]?

        public init(
            confirmed: Bool,
            createdAt: Double,
            email: String,
            membershipSource: VercelContracts6.V3.Teams.Members.Reply.List.Members.MembershipSource,
            role: VercelContracts6.V3.Teams.Members.Reply.List.Members.Role,
            uid: String,
            username: String,
            accessRequestedAt: Double? = nil,
            avatar: String? = nil,
            bitbucket: Vercel.Bitbucket? = nil,
            github: Vercel.Bitbucket? = nil,
            gitlab: Vercel.Bitbucket? = nil,
            isEnterpriseManaged: Bool? = nil,
            joinedFrom: Vercel.JoinedFrom? = nil,
            name: String? = nil,
            projects: [VercelContracts6.V3.Teams.Members.Reply.List.Members.Projects]? = nil
        ) {
            self.confirmed = confirmed
            self.createdAt = createdAt
            self.email = email
            self.membershipSource = membershipSource
            self.role = role
            self.uid = uid
            self.username = username
            self.accessRequestedAt = accessRequestedAt
            self.avatar = avatar
            self.bitbucket = bitbucket
            self.github = github
            self.gitlab = gitlab
            self.isEnterpriseManaged = isEnterpriseManaged
            self.joinedFrom = joinedFrom
            self.name = name
            self.projects = projects
        }
    }
}
