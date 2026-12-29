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
public import Vercel_Types_3

extension VercelContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Perimeters: Perimeters.Interface, Sendable {
        public protocol Interface {
            var versions: VercelContracts1.V1.Perimeters.Versions { get }
            func list(_ query: VercelContracts1.V1.Perimeters.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Perimeters.Reply.List
            func create(_ query: VercelContracts1.V1.Perimeters.Request.CreateQuery, _ request: VercelContracts1.V1.Perimeters.Request.Create) async throws(Vercel.Failure) -> Vercel.Perimeter
            func rollback(
                perimeterId: String,
                _ query: VercelContracts1.V1.Perimeters.Request.RollbackQuery,
                _ request: VercelContracts1.V1.Perimeters.Request.Rollback
            ) async throws(Vercel.Failure) -> Vercel.Perimeter
            func rename(
                perimeterId: String,
                _ query: VercelContracts1.V1.Perimeters.Request.RenameQuery,
                _ request: VercelContracts1.V1.Perimeters.Request.Rename
            ) async throws(Vercel.Failure) -> Vercel.Perimeter
            func get(perimeterId: String, _ query: VercelContracts1.V1.Perimeters.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Perimeter
            func replace(
                perimeterId: String,
                _ query: VercelContracts1.V1.Perimeters.Request.ReplaceQuery,
                _ request: VercelContracts1.V1.Perimeters.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.Perimeter
            func delete(perimeterId: String, _ query: VercelContracts1.V1.Perimeters.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Perimeters: HTTP.Interface {}

extension VercelContracts1.V1.Perimeters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Perimeters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/perimeters"
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Perimeters.Request.Create.self)
    }
}

extension VercelContracts1.V1.Perimeters.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/perimeters"
        \.perimeterId
        "rollback"
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Request.RollbackQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Perimeters.Request.Rollback.self)
    }
}

extension VercelContracts1.V1.Perimeters.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/perimeters"
        \.perimeterId
        "rename"
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Request.RenameQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Perimeters.Request.Rename.self)
    }
}

extension VercelContracts1.V1.Perimeters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        \.perimeterId
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Perimeters.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/perimeters"
        \.perimeterId
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Perimeters.Request.Replace.self)
    }
}

extension VercelContracts1.V1.Perimeters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/perimeters"
        \.perimeterId
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Perimeters {
    public enum Request {}
}

extension VercelContracts1.V1.Perimeters.Request {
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

extension VercelContracts1.V1.Perimeters.Request {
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

extension VercelContracts1.V1.Perimeters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: VercelContracts1.V1.Perimeters.Request.Create.Metadata
        @Named("defaultRoute")
        public var defaultRoute: Vercel.DefaultRoute2
        public var policy: JSON?
        @Named("authorizedWorkloads")
        public var authorizedWorkloads: [Vercel.AuthorizedWorkloads]?
        public var routes: [Vercel.Routes]?

        public init(
            metadata: VercelContracts1.V1.Perimeters.Request.Create.Metadata,
            defaultRoute: Vercel.DefaultRoute2,
            policy: JSON? = nil,
            authorizedWorkloads: [Vercel.AuthorizedWorkloads]? = nil,
            routes: [Vercel.Routes]? = nil
        ) {
            self.metadata = metadata
            self.defaultRoute = defaultRoute
            self.policy = policy
            self.authorizedWorkloads = authorizedWorkloads
            self.routes = routes
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RollbackQuery: Hashable, Sendable, Form.Coded {
        @Named("previousVersion")
        public var previousVersion: Int64
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(previousVersion: Int64, teamId: String? = nil, slug: String? = nil) {
            self.previousVersion = previousVersion
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollback: Hashable, Sendable, JSON.Coded {
        @Named("sourceVersion")
        public var sourceVersion: Int64
        public var description: String?

        public init(sourceVersion: Int64, description: String? = nil) {
            self.sourceVersion = sourceVersion
            self.description = description
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenameQuery: Hashable, Sendable, Form.Coded {
        @Named("previousVersion")
        public var previousVersion: Int64
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(previousVersion: Int64, teamId: String? = nil, slug: String? = nil) {
            self.previousVersion = previousVersion
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request {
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

extension VercelContracts1.V1.Perimeters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("previousVersion")
        public var previousVersion: Int64
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(previousVersion: Int64, teamId: String? = nil, slug: String? = nil) {
            self.previousVersion = previousVersion
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("authorizedWorkloads")
        public var authorizedWorkloads: [Vercel.AuthorizedWorkloads]
        @Named("defaultRoute")
        public var defaultRoute: Vercel.DefaultRoute2
        public var policy: JSON?
        public var routes: [Vercel.Routes]?
        public var description: String?

        public init(authorizedWorkloads: [Vercel.AuthorizedWorkloads], defaultRoute: Vercel.DefaultRoute2, policy: JSON? = nil, routes: [Vercel.Routes]? = nil, description: String? = nil) {
            self.authorizedWorkloads = authorizedWorkloads
            self.defaultRoute = defaultRoute
            self.policy = policy
            self.routes = routes
            self.description = description
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("previousVersion")
        public var previousVersion: Int64
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(previousVersion: Int64, teamId: String? = nil, slug: String? = nil) {
            self.previousVersion = previousVersion
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Perimeters {
    public enum Reply {}
}

extension VercelContracts1.V1.Perimeters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination2
        public var perimeters: [VercelContracts1.V1.Perimeters.Reply.List.Perimeters]

        public init(pagination: Vercel.Pagination2, perimeters: [VercelContracts1.V1.Perimeters.Reply.List.Perimeters]) {
            self.pagination = pagination
            self.perimeters = perimeters
        }
    }
}

extension VercelContracts1.V1.Perimeters.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Perimeters: Hashable, Sendable, JSON.Coded {
        public var metadata: Vercel.PerimeterMetadata

        public init(metadata: Vercel.PerimeterMetadata) {
            self.metadata = metadata
        }
    }
}

extension VercelContracts1.V1.Perimeters.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
