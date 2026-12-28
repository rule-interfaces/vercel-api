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

extension VercelContracts4.V1.AccessGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts4.V1.AccessGroups.Projects.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts4.V1.AccessGroups.Projects.Request.CreateQuery,
                _ request: VercelContracts4.V1.AccessGroups.Projects.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.Create
            func get(
                idOrName: String,
                projectId: String,
                _ query: VercelContracts4.V1.AccessGroups.Projects.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.Get
            func update(
                idOrName: String,
                projectId: String,
                _ query: VercelContracts4.V1.AccessGroups.Projects.Request.UpdateQuery,
                _ request: VercelContracts4.V1.AccessGroups.Projects.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.AccessGroups.Projects.Reply.Update
            func delete(idOrName: String, projectId: String, _ query: VercelContracts4.V1.AccessGroups.Projects.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects: HTTP.Interface {}

extension VercelContracts4.V1.AccessGroups.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/access-groups"
        \.idOrName
        "projects"
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/access-groups"
        \.idOrName
        "projects"
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Projects.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.AccessGroups.Projects.Request.Create.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/access-groups"
        \.idOrName
        "projects"
        \.projectId
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Projects.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/access-groups"
        \.idOrName
        "projects"
        \.projectId
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Projects.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.AccessGroups.Projects.Request.Update.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/access-groups"
        \.idOrName
        "projects"
        \.projectId
        HTTP.Query.form(VercelContracts4.V1.AccessGroups.Projects.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects {
    public enum Request {}
}

extension VercelContracts4.V1.AccessGroups.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var next: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.next = next
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Request {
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

extension VercelContracts4.V1.AccessGroups.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts4.V1.AccessGroups.Projects.Request.Create.Role

        public init(projectId: String, role: VercelContracts4.V1.AccessGroups.Projects.Request.Create.Role) {
            self.projectId = projectId
            self.role = role
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Request {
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

extension VercelContracts4.V1.AccessGroups.Projects.Request {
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

extension VercelContracts4.V1.AccessGroups.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: VercelContracts4.V1.AccessGroups.Projects.Request.Update.Role

        public init(role: VercelContracts4.V1.AccessGroups.Projects.Request.Update.Role) {
            self.role = role
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Request {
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

extension VercelContracts4.V1.AccessGroups.Projects {
    public enum Reply {}
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts4.V1.AccessGroups.Projects.Reply.List.Pagination
        public var projects: [VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects]

        public init(pagination: VercelContracts4.V1.AccessGroups.Projects.Reply.List.Pagination, projects: [VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects]) {
            self.pagination = pagination
            self.projects = projects
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts4.V1.AccessGroups.Projects.Reply.Create.Role
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(accessGroupId: String, createdAt: String, projectId: String, role: VercelContracts4.V1.AccessGroups.Projects.Reply.Create.Role, teamId: String, updatedAt: String) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.projectId = projectId
            self.role = role
            self.teamId = teamId
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts4.V1.AccessGroups.Projects.Reply.Get.Role
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(accessGroupId: String, createdAt: String, projectId: String, role: VercelContracts4.V1.AccessGroups.Projects.Reply.Get.Role, teamId: String, updatedAt: String) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.projectId = projectId
            self.role = role
            self.teamId = teamId
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts4.V1.AccessGroups.Projects.Reply.Update.Role
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(accessGroupId: String, createdAt: String, projectId: String, role: VercelContracts4.V1.AccessGroups.Projects.Reply.Update.Role, teamId: String, updatedAt: String) {
            self.accessGroupId = accessGroupId
            self.createdAt = createdAt
            self.projectId = projectId
            self.role = role
            self.teamId = teamId
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects.Role {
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

extension VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var framework: String?
        @Named("latestDeploymentId")
        public var latestDeploymentId: String?
        public var name: String?

        public init(framework: String? = nil, latestDeploymentId: String? = nil, name: String? = nil) {
            self.framework = framework
            self.latestDeploymentId = latestDeploymentId
            self.name = name
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply.List {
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

extension VercelContracts4.V1.AccessGroups.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var project: VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects.Project
        @Named("projectId")
        public var projectId: String
        public var role: VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects.Role
        @Named("updatedAt")
        public var updatedAt: String

        public init(
            createdAt: String,
            project: VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects.Project,
            projectId: String,
            role: VercelContracts4.V1.AccessGroups.Projects.Reply.List.Projects.Role,
            updatedAt: String
        ) {
            self.createdAt = createdAt
            self.project = project
            self.projectId = projectId
            self.role = role
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Request.Create.Role {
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

extension VercelContracts4.V1.AccessGroups.Projects.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case other(String)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply.Create.Role {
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

extension VercelContracts4.V1.AccessGroups.Projects.Reply.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply.Get.Role {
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

extension VercelContracts4.V1.AccessGroups.Projects.Reply.Get {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Request.Update.Role {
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

extension VercelContracts4.V1.AccessGroups.Projects.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectViewer
        case projectDeveloper
        case other(String)
    }
}

extension VercelContracts4.V1.AccessGroups.Projects.Reply.Update.Role {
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

extension VercelContracts4.V1.AccessGroups.Projects.Reply.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case projectDeveloper
        case projectGuest
        case projectViewer
        case other(String)
    }
}
