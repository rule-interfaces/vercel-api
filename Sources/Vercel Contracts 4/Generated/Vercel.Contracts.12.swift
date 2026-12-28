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

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessGroups: AccessGroups.Interface, Sendable {
        public protocol Interface {
            var members: VercelContracts4.V1.AccessGroups.Members { get }
            var projects: VercelContracts4.V1.AccessGroups.Projects { get }
            func get(idOrName: String, _ query: VercelContracts4.V1.AccessGroups.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.Get
            func update(
                idOrName: String,
                _ query: VercelContracts4.V1.AccessGroups.Request.UpdateQuery,
                _ request: VercelContracts4.V1.AccessGroups.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.Update
            func delete(idOrName: String, _ query: VercelContracts4.V1.AccessGroups.Request.DeleteQuery) async throws(Vercel.Failure)
            func list(_ query: VercelContracts4.V1.AccessGroups.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.List
            func create(
                _ query: VercelContracts4.V1.AccessGroups.Request.CreateQuery,
                _ request: VercelContracts4.V1.AccessGroups.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Reply.Create
        }
    }
}

extension VercelContracts4.V1.AccessGroups: HTTP.Interface {}

extension VercelContracts4.V1.AccessGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/access-groups"
        \.idOrName
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/access-groups"
        \.idOrName
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.AccessGroups.Request.Update.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/access-groups"
        \.idOrName
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.AccessGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/access-groups"
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/access-groups"
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.AccessGroups.Request.Create.self)
    }
}

extension VercelContracts4.V1.AccessGroups {
    public enum Request {}
}

extension VercelContracts4.V1.AccessGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var projects: [VercelContracts4.V1.AccessGroups.Request.Update.Projects]?
        @Named("membersToAdd")
        public var membersToAdd: [String]?
        @Named("membersToRemove")
        public var membersToRemove: [String]?

        public init(name: String? = nil, projects: [VercelContracts4.V1.AccessGroups.Request.Update.Projects]? = nil, membersToAdd: [String]? = nil, membersToRemove: [String]? = nil) {
            self.name = name
            self.projects = projects
            self.membersToAdd = membersToAdd
            self.membersToRemove = membersToRemove
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var search: String?
        @Named("membersLimit")
        public var membersLimit: Int64?
        @Named("projectsLimit")
        public var projectsLimit: Int64?
        public var limit: Int64?
        public var next: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String? = nil,
            search: String? = nil,
            membersLimit: Int64? = nil,
            projectsLimit: Int64? = nil,
            limit: Int64? = nil,
            next: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.search = search
            self.membersLimit = membersLimit
            self.projectsLimit = projectsLimit
            self.limit = limit
            self.next = next
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var projects: [VercelContracts4.V1.AccessGroups.Request.Create.Projects]?
        @Named("membersToAdd")
        public var membersToAdd: [String]?

        public init(name: String, projects: [VercelContracts4.V1.AccessGroups.Request.Create.Projects]? = nil, membersToAdd: [String]? = nil) {
            self.name = name
            self.projects = projects
            self.membersToAdd = membersToAdd
        }
    }
}

extension VercelContracts4.V1.AccessGroups {
    public enum Reply {}
}

extension VercelContracts4.V1.AccessGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("isDsyncManaged")
        public var isDsyncManaged: Bool
        @Named("membersCount")
        public var membersCount: Double
        public var name: String
        @Named("projectsCount")
        public var projectsCount: Double
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        public var entitlements: [String]?
        @Named("teamPermissions")
        public var teamPermissions: [VercelContracts4.V1.AccessGroups.Reply.Get.TeamPermissions]?
        @Named("teamRoles")
        public var teamRoles: [String]?

        public init(
            accessGroupId: String,
            createdAt: String,
            isDsyncManaged: Bool,
            membersCount: Double,
            name: String,
            projectsCount: Double,
            teamId: String,
            updatedAt: String,
            entitlements: [String]? = nil,
            teamPermissions: [VercelContracts4.V1.AccessGroups.Reply.Get.TeamPermissions]? = nil,
            teamRoles: [String]? = nil
        ) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.isDsyncManaged = isDsyncManaged
            self.membersCount = membersCount
            self.name = name
            self.projectsCount = projectsCount
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.entitlements = entitlements
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        public var entitlements: [String]
        @Named("membersCount")
        public var membersCount: Double
        public var name: String
        @Named("projectsCount")
        public var projectsCount: Double
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("teamPermissions")
        public var teamPermissions: [String]?
        @Named("teamRoles")
        public var teamRoles: [String]?

        public init(
            accessGroupId: String,
            createdAt: String,
            entitlements: [String],
            membersCount: Double,
            name: String,
            projectsCount: Double,
            teamId: String,
            updatedAt: String,
            teamPermissions: [String]? = nil,
            teamRoles: [String]? = nil
        ) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.entitlements = entitlements
            self.membersCount = membersCount
            self.name = name
            self.projectsCount = projectsCount
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case accessGroups(VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups)
        case other(JSON)
    }
}

extension VercelContracts4.V1.AccessGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        public var entitlements: [String]
        @Named("membersCount")
        public var membersCount: Double
        public var name: String
        @Named("projectsCount")
        public var projectsCount: Double
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("teamPermissions")
        public var teamPermissions: [String]?
        @Named("teamRoles")
        public var teamRoles: [String]?

        public init(
            accessGroupId: String,
            createdAt: String,
            entitlements: [String],
            membersCount: Double,
            name: String,
            projectsCount: Double,
            teamId: String,
            updatedAt: String,
            teamPermissions: [String]? = nil,
            teamRoles: [String]? = nil
        ) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.entitlements = entitlements
            self.membersCount = membersCount
            self.name = name
            self.projectsCount = projectsCount
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Reply.Get.TeamPermissions {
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

extension VercelContracts4.V1.AccessGroups.Reply.Get {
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

extension VercelContracts4.V1.AccessGroups.Request.Update.Projects.Role {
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

extension VercelContracts4.V1.AccessGroups.Request.Update.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case other(String)
    }
}

extension VercelContracts4.V1.AccessGroups.Request.Update {
    @Coded(keys: .snake)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts4.V1.AccessGroups.Request.Update.Projects.Role?

        public init(projectId: String, role: VercelContracts4.V1.AccessGroups.Request.Update.Projects.Role? = nil) {
            self.projectId = projectId
            self.role = role
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGroupsValue: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("isDsyncManaged")
        public var isDsyncManaged: Bool
        @Named("membersCount")
        public var membersCount: Double
        public var name: String
        @Named("projectsCount")
        public var projectsCount: Double
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        public var entitlements: [String]?
        public var members: [String]?
        public var projects: [String]?
        @Named("teamPermissions")
        public var teamPermissions: [String]?
        @Named("teamRoles")
        public var teamRoles: [String]?

        public init(
            accessGroupId: String,
            createdAt: String,
            isDsyncManaged: Bool,
            membersCount: Double,
            name: String,
            projectsCount: Double,
            teamId: String,
            updatedAt: String,
            entitlements: [String]? = nil,
            members: [String]? = nil,
            projects: [String]? = nil,
            teamPermissions: [String]? = nil,
            teamRoles: [String]? = nil
        ) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.isDsyncManaged = isDsyncManaged
            self.membersCount = membersCount
            self.name = name
            self.projectsCount = projectsCount
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.entitlements = entitlements
            self.members = members
            self.projects = projects
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["accessGroups", "pagination"]) { return .accessGroups(try VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .accessGroups(let value): try VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.AccessGroups.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGroups: Hashable, Sendable, JSON.Coded {
        @Named("accessGroups")
        public var accessGroups: [VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups.AccessGroupsValue]
        public var pagination: VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups.Pagination

        public init(accessGroups: [VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups.AccessGroupsValue], pagination: VercelContracts4.V1.AccessGroups.Reply.List.AccessGroups.Pagination) {
            self.accessGroups = accessGroups
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Request.Create.Projects.Role {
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

extension VercelContracts4.V1.AccessGroups.Request.Create.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case other(String)
    }
}

extension VercelContracts4.V1.AccessGroups.Request.Create {
    @Coded(keys: .snake)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts4.V1.AccessGroups.Request.Create.Projects.Role?

        public init(projectId: String, role: VercelContracts4.V1.AccessGroups.Request.Create.Projects.Role? = nil) {
            self.projectId = projectId
            self.role = role
        }
    }
}
