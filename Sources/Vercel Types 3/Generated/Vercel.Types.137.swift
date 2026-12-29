import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Membership: Hashable, Sendable, JSON.Coded {
        public let confirmed: Vercel.Membership.Confirmed
        public var created: Double
        @Named("createdAt")
        public var createdAt: Double
        public var role: Vercel.Membership.Role
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double?
        public var entitlements: [Vercel.Membership.Entitlements]?
        @Named("isOrgBackingTeamMembership")
        public var isOrgBackingTeamMembership: Bool?
        @Named("joinedFrom")
        public var joinedFrom: Vercel.JoinedFrom?
        @Named("organizationId")
        public var organizationId: String?
        @Named("teamId")
        public var teamId: String?
        @Named("teamPermissions")
        public var teamPermissions: [Vercel.Membership.TeamPermissions]?
        @Named("teamRoles")
        public var teamRoles: [Vercel.Membership.TeamRoles]?
        public var uid: String?

        public init(
            created: Double,
            createdAt: Double,
            role: Vercel.Membership.Role,
            accessRequestedAt: Double? = nil,
            entitlements: [Vercel.Membership.Entitlements]? = nil,
            isOrgBackingTeamMembership: Bool? = nil,
            joinedFrom: Vercel.JoinedFrom? = nil,
            organizationId: String? = nil,
            teamId: String? = nil,
            teamPermissions: [Vercel.Membership.TeamPermissions]? = nil,
            teamRoles: [Vercel.Membership.TeamRoles]? = nil,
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
            confirmed: Vercel.Membership.Confirmed,
            created: Double,
            createdAt: Double,
            role: Vercel.Membership.Role,
            accessRequestedAt: Double?,
            entitlements: [Vercel.Membership.Entitlements]?,
            isOrgBackingTeamMembership: Bool?,
            joinedFrom: Vercel.JoinedFrom?,
            organizationId: String?,
            teamId: String?,
            teamPermissions: [Vercel.Membership.TeamPermissions]?,
            teamRoles: [Vercel.Membership.TeamRoles]?,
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

extension Vercel.Membership.Confirmed {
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

extension Vercel.Membership.Role {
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

extension Vercel.Membership.TeamPermissions {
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

extension Vercel.Membership.TeamRoles {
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

extension Vercel.Membership {
    public enum Confirmed: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Membership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entitlements: Hashable, Sendable, JSON.Coded {
        public var entitlement: String

        public init(entitlement: String) {
            self.entitlement = entitlement
        }
    }
}

extension Vercel.Membership {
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

extension Vercel.Membership {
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

extension Vercel.Membership {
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
