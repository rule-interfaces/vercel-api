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

extension VercelContracts11.V3.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String, _ query: VercelContracts11.V3.Teams.Members.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts11.V3.Teams.Members.Reply.List
        }
    }
}

extension VercelContracts11.V3.Teams.Members: HTTP.Interface {}

extension VercelContracts11.V3.Teams.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/teams"
        \.teamId
        "members"
        HTTP.Query.form(VercelContracts11.V3.Teams.Members.Request.ListQuery.self)
    }
}

extension VercelContracts11.V3.Teams.Members {
    public enum Request {}
}

extension VercelContracts11.V3.Teams.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var since: Double?
        public var until: Double?
        public var search: String?
        public var role: VercelContracts11.V3.Teams.Members.Request.ListQuery.Role?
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
            role: VercelContracts11.V3.Teams.Members.Request.ListQuery.Role? = nil,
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

extension VercelContracts11.V3.Teams.Members {
    public enum Reply {}
}

extension VercelContracts11.V3.Teams.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var members: [VercelContracts11.V3.Teams.Members.Reply.List.Members]
        public var pagination: VercelContracts11.V3.Teams.Members.Reply.List.Pagination
        @Named("emailInviteCodes")
        public var emailInviteCodes: [VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes]?

        public init(
            members: [VercelContracts11.V3.Teams.Members.Reply.List.Members],
            pagination: VercelContracts11.V3.Teams.Members.Reply.List.Pagination,
            emailInviteCodes: [VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes]? = nil
        ) {
            self.members = members
            self.pagination = pagination
            self.emailInviteCodes = emailInviteCodes
        }
    }
}

extension VercelContracts11.V3.Teams.Members.Request.ListQuery.Role {
    public var description: String { rawValue }
}

extension VercelContracts11.V3.Teams.Members.Request.ListQuery {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.Projects {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.Role {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamPermissions {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamRoles {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes {
    public enum Projects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom.GitUserId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-update": .accountUpdate
            case "bitbucket": .bitbucket
            case "dsync": .dsync
            case "feedback": .feedback
            case "github": .github
            case "gitlab": .gitlab
            case "import": .`import`
            case "link": .link
            case "mail": .mail
            case "nsnb-auto-approve": .nsnbAutoApprove
            case "nsnb-hobby-upgrade": .nsnbHobbyUpgrade
            case "nsnb-invite": .nsnbInvite
            case "nsnb-redeploy": .nsnbRedeploy
            case "nsnb-redeploy-attribution-card": .nsnbRedeployAttributionCard
            case "nsnb-request-access": .nsnbRequestAccess
            case "nsnb-viewer-upgrade": .nsnbViewerUpgrade
            case "org-admin-sync": .orgAdminSync
            case "organization-teams": .organizationTeams
            case "saml": .saml
            case "teams": .teams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountUpdate: "account-update"
        case .bitbucket: "bitbucket"
        case .dsync: "dsync"
        case .feedback: "feedback"
        case .github: "github"
        case .gitlab: "gitlab"
        case .`import`: "import"
        case .link: "link"
        case .mail: "mail"
        case .nsnbAutoApprove: "nsnb-auto-approve"
        case .nsnbHobbyUpgrade: "nsnb-hobby-upgrade"
        case .nsnbInvite: "nsnb-invite"
        case .nsnbRedeploy: "nsnb-redeploy"
        case .nsnbRedeployAttributionCard: "nsnb-redeploy-attribution-card"
        case .nsnbRequestAccess: "nsnb-request-access"
        case .nsnbViewerUpgrade: "nsnb-viewer-upgrade"
        case .orgAdminSync: "org-admin-sync"
        case .organizationTeams: "organization-teams"
        case .saml: "saml"
        case .teams: "teams"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountUpdate
        case bitbucket
        case dsync
        case feedback
        case github
        case gitlab
        case `import`
        case link
        case mail
        case nsnbAutoApprove
        case nsnbHobbyUpgrade
        case nsnbInvite
        case nsnbRedeploy
        case nsnbRedeployAttributionCard
        case nsnbRequestAccess
        case nsnbViewerUpgrade
        case orgAdminSync
        case organizationTeams
        case saml
        case teams
        case other(String)
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.MembershipSource {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.Projects.Role {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members.Role {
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

extension VercelContracts11.V3.Teams.Members.Reply.List.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var login: String?

        public init(login: String? = nil) {
            self.login = login
        }
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("dsyncConnectedAt")
        public var dsyncConnectedAt: Double?
        @Named("dsyncUserId")
        public var dsyncUserId: String?
        @Named("gitUserId")
        public var gitUserId: VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom.GitUserId?
        @Named("gitUserLogin")
        public var gitUserLogin: String?
        @Named("idpUserId")
        public var idpUserId: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPath")
        public var repoPath: String?
        @Named("ssoConnectedAt")
        public var ssoConnectedAt: Double?
        @Named("ssoIdFingerprint")
        public var ssoIdFingerprint: String?
        @Named("ssoUserId")
        public var ssoUserId: String?

        public init(
            origin: VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom.Origin,
            commitId: String? = nil,
            dsyncConnectedAt: Double? = nil,
            dsyncUserId: String? = nil,
            gitUserId: VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom.GitUserId? = nil,
            gitUserLogin: String? = nil,
            idpUserId: String? = nil,
            repoId: String? = nil,
            repoPath: String? = nil,
            ssoConnectedAt: Double? = nil,
            ssoIdFingerprint: String? = nil,
            ssoUserId: String? = nil
        ) {
            self.origin = origin
            self.commitId = commitId
            self.dsyncConnectedAt = dsyncConnectedAt
            self.dsyncUserId = dsyncUserId
            self.gitUserId = gitUserId
            self.gitUserLogin = gitUserLogin
            self.idpUserId = idpUserId
            self.repoId = repoId
            self.repoPath = repoPath
            self.ssoConnectedAt = ssoConnectedAt
            self.ssoIdFingerprint = ssoIdFingerprint
            self.ssoUserId = ssoUserId
        }
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members {
    public enum MembershipSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case organizationDirectory
        case teamDirectory
        case other(String)
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var role: VercelContracts11.V3.Teams.Members.Reply.List.Members.Projects.Role?

        public init(id: String, name: String, role: VercelContracts11.V3.Teams.Members.Reply.List.Members.Projects.Role? = nil) {
            self.id = id
            self.name = name
            self.role = role
        }
    }
}

extension VercelContracts11.V3.Teams.Members.Reply.List.Members {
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

extension VercelContracts11.V3.Teams.Members.Reply.List {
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
        public var projects: [String: VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.Projects]?
        public var role: VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.Role?
        @Named("teamPermissions")
        public var teamPermissions: [VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamPermissions]?
        @Named("teamRoles")
        public var teamRoles: [VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamRoles]?

        public init(
            id: String,
            isDSyncUser: Bool,
            accessGroups: [String]? = nil,
            createdAt: Double? = nil,
            email: String? = nil,
            entitlements: [String]? = nil,
            expired: Bool? = nil,
            projects: [String: VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.Projects]? = nil,
            role: VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.Role? = nil,
            teamPermissions: [VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamPermissions]? = nil,
            teamRoles: [VercelContracts11.V3.Teams.Members.Reply.List.EmailInviteCodes.TeamRoles]? = nil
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

extension VercelContracts11.V3.Teams.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var confirmed: Bool
        @Named("createdAt")
        public var createdAt: Double
        public var email: String
        @Named("membershipSource")
        public var membershipSource: VercelContracts11.V3.Teams.Members.Reply.List.Members.MembershipSource
        public var role: VercelContracts11.V3.Teams.Members.Reply.List.Members.Role
        public var uid: String
        public var username: String
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double?
        public var avatar: String?
        public var bitbucket: VercelContracts11.V3.Teams.Members.Reply.List.Members.Bitbucket?
        public var github: VercelContracts11.V3.Teams.Members.Reply.List.Members.Github?
        public var gitlab: VercelContracts11.V3.Teams.Members.Reply.List.Members.Gitlab?
        @Named("isEnterpriseManaged")
        public var isEnterpriseManaged: Bool?
        @Named("joinedFrom")
        public var joinedFrom: VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom?
        public var name: String?
        public var projects: [VercelContracts11.V3.Teams.Members.Reply.List.Members.Projects]?

        public init(
            confirmed: Bool,
            createdAt: Double,
            email: String,
            membershipSource: VercelContracts11.V3.Teams.Members.Reply.List.Members.MembershipSource,
            role: VercelContracts11.V3.Teams.Members.Reply.List.Members.Role,
            uid: String,
            username: String,
            accessRequestedAt: Double? = nil,
            avatar: String? = nil,
            bitbucket: VercelContracts11.V3.Teams.Members.Reply.List.Members.Bitbucket? = nil,
            github: VercelContracts11.V3.Teams.Members.Reply.List.Members.Github? = nil,
            gitlab: VercelContracts11.V3.Teams.Members.Reply.List.Members.Gitlab? = nil,
            isEnterpriseManaged: Bool? = nil,
            joinedFrom: VercelContracts11.V3.Teams.Members.Reply.List.Members.JoinedFrom? = nil,
            name: String? = nil,
            projects: [VercelContracts11.V3.Teams.Members.Reply.List.Members.Projects]? = nil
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

extension VercelContracts11.V3.Teams.Members.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        @Named("hasNext")
        public var hasNext: Bool
        public var next: Double?
        public var prev: Double?

        public init(count: Double, hasNext: Bool, next: Double? = nil, prev: Double? = nil) {
            self.count = count
            self.hasNext = hasNext
            self.next = next
            self.prev = prev
        }
    }
}
