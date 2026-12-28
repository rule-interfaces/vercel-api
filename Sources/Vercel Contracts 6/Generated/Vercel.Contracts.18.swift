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

extension VercelContracts6.V1.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var teams: VercelContracts6.V1.Teams.Members.Teams { get }
            func update(teamId: String, uid: String, _ request: VercelContracts6.V1.Teams.Members.Request.Update) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Members.Reply.Update
            func delete(teamId: String, uid: String, _ query: VercelContracts6.V1.Teams.Members.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.Teams.Members.Reply.Delete
        }
    }
}

extension VercelContracts6.V1.Teams.Members: HTTP.Interface {}

extension VercelContracts6.V1.Teams.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/teams"
        \.teamId
        "members"
        \.uid
        HTTP.Body.json(VercelContracts6.V1.Teams.Members.Request.Update.self)
    }
}

extension VercelContracts6.V1.Teams.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/teams"
        \.teamId
        "members"
        \.uid
        HTTP.Query.form(VercelContracts6.V1.Teams.Members.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V1.Teams.Members {
    public enum Request {}
}

extension VercelContracts6.V1.Teams.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var confirmed: Bool?
        public var role: String?
        @Named("teamPermissions")
        public var teamPermissions: [VercelContracts6.V1.Teams.Members.Request.Update.TeamPermissions]?
        public var projects: [VercelContracts6.V1.Teams.Members.Request.Update.Projects]?
        @Named("joinedFrom")
        public var joinedFrom: VercelContracts6.V1.Teams.Members.Request.Update.JoinedFrom?

        public init(
            confirmed: Bool? = nil,
            role: String? = nil,
            teamPermissions: [VercelContracts6.V1.Teams.Members.Request.Update.TeamPermissions]? = nil,
            projects: [VercelContracts6.V1.Teams.Members.Request.Update.Projects]? = nil,
            joinedFrom: VercelContracts6.V1.Teams.Members.Request.Update.JoinedFrom? = nil
        ) {
            self.confirmed = confirmed
            self.role = role
            self.teamPermissions = teamPermissions
            self.projects = projects
            self.joinedFrom = joinedFrom
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("newDefaultTeamId")
        public var newDefaultTeamId: String?

        public init(newDefaultTeamId: String? = nil) {
            self.newDefaultTeamId = newDefaultTeamId
        }
    }
}

extension VercelContracts6.V1.Teams.Members {
    public enum Reply {}
}

extension VercelContracts6.V1.Teams.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Request.Update.TeamPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ConnectorManager": .connectorManager
            case "ConnectorProjectDeveloper": .connectorProjectDeveloper
            case "IntegrationManager": .integrationManager
            case "CreateProject": .createProject
            case "FullProductionDeployment": .fullProductionDeployment
            case "UsageViewer": .usageViewer
            case "EnvVariableManager": .envVariableManager
            case "EnvironmentManager": .environmentManager
            case "WorkflowDecryptor": .workflowDecryptor
            case "OrgAdmin": .orgAdmin
            case "OrgViewer": .orgViewer
            case "AiGatewaySettings": .aiGatewaySettings
            case "AiGatewayCredits": .aiGatewayCredits
            case "AiGatewayUser": .aiGatewayUser
            case "AiGatewayBudgetManager": .aiGatewayBudgetManager
            case "AiGatewayTranscriptsManager": .aiGatewayTranscriptsManager
            case "AiGatewayTranscriptsViewer": .aiGatewayTranscriptsViewer
            case "AiTranscriptsFromTeamViewer": .aiTranscriptsFromTeamViewer
            case "V0Builder": .v0Builder
            case "V0Chatter": .v0Chatter
            case "V0Viewer": .v0Viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connectorManager: "ConnectorManager"
        case .connectorProjectDeveloper: "ConnectorProjectDeveloper"
        case .integrationManager: "IntegrationManager"
        case .createProject: "CreateProject"
        case .fullProductionDeployment: "FullProductionDeployment"
        case .usageViewer: "UsageViewer"
        case .envVariableManager: "EnvVariableManager"
        case .environmentManager: "EnvironmentManager"
        case .workflowDecryptor: "WorkflowDecryptor"
        case .orgAdmin: "OrgAdmin"
        case .orgViewer: "OrgViewer"
        case .aiGatewaySettings: "AiGatewaySettings"
        case .aiGatewayCredits: "AiGatewayCredits"
        case .aiGatewayUser: "AiGatewayUser"
        case .aiGatewayBudgetManager: "AiGatewayBudgetManager"
        case .aiGatewayTranscriptsManager: "AiGatewayTranscriptsManager"
        case .aiGatewayTranscriptsViewer: "AiGatewayTranscriptsViewer"
        case .aiTranscriptsFromTeamViewer: "AiTranscriptsFromTeamViewer"
        case .v0Builder: "V0Builder"
        case .v0Chatter: "V0Chatter"
        case .v0Viewer: "V0Viewer"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Request.Update.Projects.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "PROJECT_VIEWER": .projectViewer
            case "PROJECT_DEVELOPER": .projectDeveloper
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .projectViewer: "PROJECT_VIEWER"
        case .projectDeveloper: "PROJECT_DEVELOPER"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Request.Update.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case other(String)
    }
}

extension VercelContracts6.V1.Teams.Members.Request.Update {
    public enum TeamPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connectorManager
        case connectorProjectDeveloper
        case integrationManager
        case createProject
        case fullProductionDeployment
        case usageViewer
        case envVariableManager
        case environmentManager
        case workflowDecryptor
        case orgAdmin
        case orgViewer
        case aiGatewaySettings
        case aiGatewayCredits
        case aiGatewayUser
        case aiGatewayBudgetManager
        case aiGatewayTranscriptsManager
        case aiGatewayTranscriptsViewer
        case aiTranscriptsFromTeamViewer
        case v0Builder
        case v0Chatter
        case v0Viewer
        case other(String)
    }
}

extension VercelContracts6.V1.Teams.Members.Request.Update {
    @Coded(keys: .snake)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts6.V1.Teams.Members.Request.Update.Projects.Role?

        public init(projectId: String, role: VercelContracts6.V1.Teams.Members.Request.Update.Projects.Role? = nil) {
            self.projectId = projectId
            self.role = role
        }
    }
}

extension VercelContracts6.V1.Teams.Members.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        @Named("ssoUserId")
        public var ssoUserId: JSON?

        public init(ssoUserId: JSON? = nil) {
            self.ssoUserId = ssoUserId
        }
    }
}
