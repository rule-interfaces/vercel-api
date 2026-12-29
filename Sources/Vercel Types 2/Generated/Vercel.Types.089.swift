import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Next10: Hashable, Sendable, JSON.Coded {
        indirect case accessGroupId(Vercel.Next10.AccessGroupId)
        indirect case teamRoles(Vercel.Next10.TeamRoles)
        indirect case choice(Vercel.Next10.Choice)
        case other(JSON)
    }
}

extension Vercel.Next10.TeamRoles.TeamPermissions {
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

extension Vercel.Next10.TeamRoles.TeamRolesValue {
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

extension Vercel.Next10.TeamRoles {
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

extension Vercel.Next10.TeamRoles {
    public enum TeamRolesValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Vercel.Next10.Choice {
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

extension Vercel.Next10 {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["accessGroupId"]) { return .accessGroupId(try Vercel.Next10.AccessGroupId.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["teamRoles"]) { return .teamRoles(try Vercel.Next10.TeamRoles.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("BILLING"),
                        .string("CONTRIBUTOR"),
                        .string("DEVELOPER"),
                        .string("MEMBER"),
                        .string("OWNER"),
                        .string("SECURITY"),
                        .string("VIEWER"),
                        .string("VIEWER_FOR_PLUS"),
                    ].contains(json)
                {
                    return .choice(try Vercel.Next10.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessGroupId(let value): try Vercel.Next10.AccessGroupId.coder.json(value)
                case .teamRoles(let value): try Vercel.Next10.TeamRoles.coder.json(value)
                case .choice(let value): try Vercel.Next10.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Next10 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGroupId: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String

        public init(accessGroupId: String) {
            self.accessGroupId = accessGroupId
        }
    }
}

extension Vercel.Next10 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoles: Hashable, Sendable, JSON.Coded {
        @Named("teamRoles")
        public var teamRoles: [Vercel.Next10.TeamRoles.TeamRolesValue]
        @Named("teamPermissions")
        public var teamPermissions: [Vercel.Next10.TeamRoles.TeamPermissions]?

        public init(teamRoles: [Vercel.Next10.TeamRoles.TeamRolesValue], teamPermissions: [Vercel.Next10.TeamRoles.TeamPermissions]? = nil) {
            self.teamRoles = teamRoles
            self.teamPermissions = teamPermissions
        }
    }
}

extension Vercel.Next10 {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
