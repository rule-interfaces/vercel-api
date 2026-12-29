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
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts4.V1.Vcr.Repository {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            var all: VercelContracts4.V1.Vcr.Repository.Permissions.All { get }
            func list(idOrName: String, _ query: VercelContracts4.V1.Vcr.Repository.Permissions.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.VcrRepositoryPermissionList
            func create(
                idOrName: String,
                _ query: VercelContracts4.V1.Vcr.Repository.Permissions.Request.CreateQuery,
                _ request: VercelContracts4.V1.Vcr.Repository.Permissions.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Vcr.Repository.Permissions.Reply.Create
            func delete(
                idOrName: String,
                _ query: VercelContracts4.V1.Vcr.Repository.Permissions.Request.DeleteQuery,
                _ request: VercelContracts4.V1.Vcr.Repository.Permissions.Request.Delete
            ) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions: HTTP.Interface {}

extension VercelContracts4.V1.Vcr.Repository.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vcr/repository"
        \.idOrName
        "permissions"
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Permissions.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vcr/repository"
        \.idOrName
        "permissions"
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Permissions.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Vcr.Repository.Permissions.Request.Create.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vcr/repository"
        \.idOrName
        "permissions"
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Permissions.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Vcr.Repository.Permissions.Request.Delete.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions {
    public enum Request {}
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("teamId")
        public var teamId: String?
        @Named("teamSlug")
        public var teamSlug: String?

        public init(teamId: String? = nil, teamSlug: String? = nil) {
            self.teamId = teamId
            self.teamSlug = teamSlug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("teamId")
        public var teamId: String?
        @Named("teamSlug")
        public var teamSlug: String?

        public init(teamId: String? = nil, teamSlug: String? = nil) {
            self.teamId = teamId
            self.teamSlug = teamSlug
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Permissions {
    public enum Reply {}
}

extension VercelContracts4.V1.Vcr.Repository.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var permission: Vercel.VcrRepositoryPermission

        public init(permission: Vercel.VcrRepositoryPermission) {
            self.permission = permission
        }
    }
}
