import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLimited: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("directorySyncSource")
        public var directorySyncSource: Vercel.TeamLimited.DirectorySyncSource
        public var id: String
        public let limited: Vercel.TeamLimited.Limited
        @Named("limitedBy")
        public var limitedBy: [Vercel.TeamLimited.LimitedBy]
        public var slug: String
        public var avatar: String?
        @Named("directorySyncType")
        public var directorySyncType: String?
        public var membership: Vercel.TeamLimited.Membership?
        public var name: String?
        @Named("orgRootTeamId")
        public var orgRootTeamId: String?
        @Named("parentId")
        public var parentId: String?
        public var saml: Vercel.TeamLimited.Saml?

        @inline(never)
        public init(
            createdAt: Double,
            directorySyncSource: Vercel.TeamLimited.DirectorySyncSource,
            id: String,
            limitedBy: [Vercel.TeamLimited.LimitedBy],
            slug: String,
            avatar: String? = nil,
            directorySyncType: String? = nil,
            membership: Vercel.TeamLimited.Membership? = nil,
            name: String? = nil,
            orgRootTeamId: String? = nil,
            parentId: String? = nil,
            saml: Vercel.TeamLimited.Saml? = nil
        ) {
            self.createdAt = createdAt
            self.directorySyncSource = directorySyncSource
            self.id = id
            self.limitedBy = limitedBy
            self.slug = slug
            self.avatar = avatar
            self.directorySyncType = directorySyncType
            self.membership = membership
            self.name = name
            self.orgRootTeamId = orgRootTeamId
            self.parentId = parentId
            self.saml = saml
            self.limited = .`true`
        }

        private init(
            createdAt: Double,
            directorySyncSource: Vercel.TeamLimited.DirectorySyncSource,
            id: String,
            limited: Vercel.TeamLimited.Limited,
            limitedBy: [Vercel.TeamLimited.LimitedBy],
            slug: String,
            avatar: String?,
            directorySyncType: String?,
            membership: Vercel.TeamLimited.Membership?,
            name: String?,
            orgRootTeamId: String?,
            parentId: String?,
            saml: Vercel.TeamLimited.Saml?
        ) {
            self.createdAt = createdAt
            self.directorySyncSource = directorySyncSource
            self.id = id
            self.limited = limited
            self.limitedBy = limitedBy
            self.slug = slug
            self.avatar = avatar
            self.directorySyncType = directorySyncType
            self.membership = membership
            self.name = name
            self.orgRootTeamId = orgRootTeamId
            self.parentId = parentId
            self.saml = saml
        }
    }
}

extension Vercel.TeamLimited.DirectorySyncSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.TeamLimited.Limited {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.TeamLimited.LimitedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalidated": .invalidated
            case "mfa": .mfa
            case "scope": .scope
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidated: "invalidated"
        case .mfa: "mfa"
        case .scope: "scope"
        case .other(let value): value
        }
    }
}

extension Vercel.TeamLimited.Membership.Confirmed {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.TeamLimited.Membership.JoinedFrom.GitUserId {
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

extension Vercel.TeamLimited.Membership.JoinedFrom.Origin {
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

extension Vercel.TeamLimited.Membership.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.TeamLimited.Membership.JoinedFrom {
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

extension Vercel.TeamLimited.Membership.Role {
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

extension Vercel.TeamLimited.Membership.TeamPermissions {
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

extension Vercel.TeamLimited.Membership.TeamRoles {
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

extension Vercel.TeamLimited.Membership {
    public enum Confirmed: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.TeamLimited.Membership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entitlements: Hashable, Sendable, JSON.Coded {
        public var entitlement: String

        public init(entitlement: String) {
            self.entitlement = entitlement
        }
    }
}

extension Vercel.TeamLimited.Membership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: Vercel.TeamLimited.Membership.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("dsyncConnectedAt")
        public var dsyncConnectedAt: Double?
        @Named("dsyncUserId")
        public var dsyncUserId: String?
        @Named("gitUserId")
        public var gitUserId: Vercel.TeamLimited.Membership.JoinedFrom.GitUserId?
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
            origin: Vercel.TeamLimited.Membership.JoinedFrom.Origin,
            commitId: String? = nil,
            dsyncConnectedAt: Double? = nil,
            dsyncUserId: String? = nil,
            gitUserId: Vercel.TeamLimited.Membership.JoinedFrom.GitUserId? = nil,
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

extension Vercel.TeamLimited.Membership {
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

extension Vercel.TeamLimited.Membership {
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

extension Vercel.TeamLimited.Membership {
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

extension Vercel.TeamLimited.Saml.Connection.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SETUP": .setup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .setup: "SETUP"
        case .other(let value): value
        }
    }
}

extension Vercel.TeamLimited.Saml.Connection {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case setup
        case other(String)
    }
}

extension Vercel.TeamLimited.Saml.Directory.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SETUP": .setup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .setup: "SETUP"
        case .other(let value): value
        }
    }
}

extension Vercel.TeamLimited.Saml.Directory {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case setup
        case other(String)
    }
}

extension Vercel.TeamLimited.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        @Named("connectedAt")
        public var connectedAt: Double
        public var state: String
        public var type: String
        public var status: String
        @Named("lastReceivedWebhookEvent")
        public var lastReceivedWebhookEvent: Double?
        @Named("lastSyncedAt")
        public var lastSyncedAt: Double?
        @Named("syncState")
        public var syncState: Vercel.TeamLimited.Saml.Connection.SyncState?

        public init(
            connectedAt: Double,
            state: String,
            type: String,
            status: String,
            lastReceivedWebhookEvent: Double? = nil,
            lastSyncedAt: Double? = nil,
            syncState: Vercel.TeamLimited.Saml.Connection.SyncState? = nil
        ) {
            self.connectedAt = connectedAt
            self.state = state
            self.type = type
            self.status = status
            self.lastReceivedWebhookEvent = lastReceivedWebhookEvent
            self.lastSyncedAt = lastSyncedAt
            self.syncState = syncState
        }
    }
}

extension Vercel.TeamLimited.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Directory: Hashable, Sendable, JSON.Coded {
        @Named("connectedAt")
        public var connectedAt: Double
        public var state: String
        public var type: String
        @Named("lastReceivedWebhookEvent")
        public var lastReceivedWebhookEvent: Double?
        @Named("lastSyncedAt")
        public var lastSyncedAt: Double?
        @Named("syncState")
        public var syncState: Vercel.TeamLimited.Saml.Directory.SyncState?

        public init(
            connectedAt: Double,
            state: String,
            type: String,
            lastReceivedWebhookEvent: Double? = nil,
            lastSyncedAt: Double? = nil,
            syncState: Vercel.TeamLimited.Saml.Directory.SyncState? = nil
        ) {
            self.connectedAt = connectedAt
            self.state = state
            self.type = type
            self.lastReceivedWebhookEvent = lastReceivedWebhookEvent
            self.lastSyncedAt = lastSyncedAt
            self.syncState = syncState
        }
    }
}

extension Vercel.TeamLimited {
    public enum DirectorySyncSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case organization
        case team
        case other(String)
    }
}

extension Vercel.TeamLimited {
    public enum Limited: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.TeamLimited {
    public enum LimitedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidated
        case mfa
        case scope
        case other(String)
    }
}

extension Vercel.TeamLimited {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Membership: Hashable, Sendable, JSON.Coded {
        public let confirmed: Vercel.TeamLimited.Membership.Confirmed
        public var created: Double
        @Named("createdAt")
        public var createdAt: Double
        public var role: Vercel.TeamLimited.Membership.Role
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double?
        public var entitlements: [Vercel.TeamLimited.Membership.Entitlements]?
        @Named("isOrgBackingTeamMembership")
        public var isOrgBackingTeamMembership: Bool?
        @Named("joinedFrom")
        public var joinedFrom: Vercel.TeamLimited.Membership.JoinedFrom?
        @Named("organizationId")
        public var organizationId: String?
        @Named("teamId")
        public var teamId: String?
        @Named("teamPermissions")
        public var teamPermissions: [Vercel.TeamLimited.Membership.TeamPermissions]?
        @Named("teamRoles")
        public var teamRoles: [Vercel.TeamLimited.Membership.TeamRoles]?
        public var uid: String?

        public init(
            created: Double,
            createdAt: Double,
            role: Vercel.TeamLimited.Membership.Role,
            accessRequestedAt: Double? = nil,
            entitlements: [Vercel.TeamLimited.Membership.Entitlements]? = nil,
            isOrgBackingTeamMembership: Bool? = nil,
            joinedFrom: Vercel.TeamLimited.Membership.JoinedFrom? = nil,
            organizationId: String? = nil,
            teamId: String? = nil,
            teamPermissions: [Vercel.TeamLimited.Membership.TeamPermissions]? = nil,
            teamRoles: [Vercel.TeamLimited.Membership.TeamRoles]? = nil,
            uid: String? = nil
        ) {
            self.created = created
            self.createdAt = createdAt
            self.role = role
            self.accessRequestedAt = accessRequestedAt
            self.entitlements = entitlements
            self.isOrgBackingTeamMembership = isOrgBackingTeamMembership
            self.joinedFrom = joinedFrom
            self.organizationId = organizationId
            self.teamId = teamId
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
            self.uid = uid
            self.confirmed = .`true`
        }

        private init(
            confirmed: Vercel.TeamLimited.Membership.Confirmed,
            created: Double,
            createdAt: Double,
            role: Vercel.TeamLimited.Membership.Role,
            accessRequestedAt: Double?,
            entitlements: [Vercel.TeamLimited.Membership.Entitlements]?,
            isOrgBackingTeamMembership: Bool?,
            joinedFrom: Vercel.TeamLimited.Membership.JoinedFrom?,
            organizationId: String?,
            teamId: String?,
            teamPermissions: [Vercel.TeamLimited.Membership.TeamPermissions]?,
            teamRoles: [Vercel.TeamLimited.Membership.TeamRoles]?,
            uid: String?
        ) {
            self.confirmed = confirmed
            self.created = created
            self.createdAt = createdAt
            self.role = role
            self.accessRequestedAt = accessRequestedAt
            self.entitlements = entitlements
            self.isOrgBackingTeamMembership = isOrgBackingTeamMembership
            self.joinedFrom = joinedFrom
            self.organizationId = organizationId
            self.teamId = teamId
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
            self.uid = uid
        }
    }
}

extension Vercel.TeamLimited {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool
        public var connection: Vercel.TeamLimited.Saml.Connection?
        public var directory: Vercel.TeamLimited.Saml.Directory?

        public init(enforced: Bool, connection: Vercel.TeamLimited.Saml.Connection? = nil, directory: Vercel.TeamLimited.Saml.Directory? = nil) {
            self.enforced = enforced
            self.connection = connection
            self.directory = directory
        }
    }
}
