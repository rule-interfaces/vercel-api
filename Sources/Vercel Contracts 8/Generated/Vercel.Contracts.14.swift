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
public import Vercel_Types_2

extension VercelContracts8.V1.Vcr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Repository: Repository.Interface, Sendable {
        public protocol Interface {
            var images: VercelContracts8.V1.Vcr.Repository.Images { get }
            var permissions: VercelContracts8.V1.Vcr.Repository.Permissions { get }
            var tags: VercelContracts8.V1.Vcr.Repository.Tags { get }
            func list(_ query: VercelContracts8.V1.Vcr.Repository.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.VcrRepositoryList
            func create(
                _ query: VercelContracts8.V1.Vcr.Repository.Request.CreateQuery,
                _ request: VercelContracts8.V1.Vcr.Repository.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.Vcr.Repository.Reply.Create
            func get(idOrName: String, _ query: VercelContracts8.V1.Vcr.Repository.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts8.V1.Vcr.Repository.Reply.Get
            func delete(idOrName: String, _ query: VercelContracts8.V1.Vcr.Repository.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts8.V1.Vcr.Repository: HTTP.Interface {}

extension VercelContracts8.V1.Vcr.Repository.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vcr/repository"
        HTTP.Query.form(VercelContracts8.V1.Vcr.Repository.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.Vcr.Repository.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vcr/repository"
        HTTP.Query.form(VercelContracts8.V1.Vcr.Repository.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts8.V1.Vcr.Repository.Request.Create.self)
    }
}

extension VercelContracts8.V1.Vcr.Repository.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vcr/repository"
        \.idOrName
        HTTP.Query.form(VercelContracts8.V1.Vcr.Repository.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.Vcr.Repository.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vcr/repository"
        \.idOrName
        HTTP.Query.form(VercelContracts8.V1.Vcr.Repository.Request.DeleteQuery.self)
    }
}

extension VercelContracts8.V1.Vcr.Repository {
    public enum Request {}
}

extension VercelContracts8.V1.Vcr.Repository.Request {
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

extension VercelContracts8.V1.Vcr.Repository.Request {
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

extension VercelContracts8.V1.Vcr.Repository.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var name: String

        public init(projectId: String, name: String) {
            self.projectId = projectId
            self.name = name
        }
    }
}

extension VercelContracts8.V1.Vcr.Repository.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension VercelContracts8.V1.Vcr.Repository.Request {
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

extension VercelContracts8.V1.Vcr.Repository {
    public enum Reply {}
}

extension VercelContracts8.V1.Vcr.Repository.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var repository: Vercel.VcrRepository

        public init(repository: Vercel.VcrRepository) {
            self.repository = repository
        }
    }
}

extension VercelContracts8.V1.Vcr.Repository.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var repository: Vercel.VcrRepository

        public init(repository: Vercel.VcrRepository) {
            self.repository = repository
        }
    }
}
