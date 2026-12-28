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

extension VercelContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Perimeters: Perimeters.Interface, Sendable {
        public protocol Interface {
            var versions: VercelContracts4.V1.Perimeters.Versions { get }
            func list(_ query: VercelContracts4.V1.Perimeters.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Perimeters.Reply.List
            func create(_ query: VercelContracts4.V1.Perimeters.Request.CreateQuery, _ request: VercelContracts4.V1.Perimeters.Request.Create) async throws(Vercel.Failure) -> Vercel.Perimeter
            func rollback(
                perimeterId: String,
                _ query: VercelContracts4.V1.Perimeters.Request.RollbackQuery,
                _ request: VercelContracts4.V1.Perimeters.Request.Rollback
            ) async throws(Vercel.Failure) -> Vercel.Perimeter
            func rename(
                perimeterId: String,
                _ query: VercelContracts4.V1.Perimeters.Request.RenameQuery,
                _ request: VercelContracts4.V1.Perimeters.Request.Rename
            ) async throws(Vercel.Failure) -> Vercel.Perimeter
            func get(perimeterId: String, _ query: VercelContracts4.V1.Perimeters.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Perimeter
            func replace(
                perimeterId: String,
                _ query: VercelContracts4.V1.Perimeters.Request.ReplaceQuery,
                _ request: VercelContracts4.V1.Perimeters.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.Perimeter
            func delete(perimeterId: String, _ query: VercelContracts4.V1.Perimeters.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts4.V1.Perimeters: HTTP.Interface {}

extension VercelContracts4.V1.Perimeters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Perimeters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/perimeters"
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Perimeters.Request.Create.self)
    }
}

extension VercelContracts4.V1.Perimeters.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/perimeters"
        \.perimeterId
        "rollback"
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Request.RollbackQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Perimeters.Request.Rollback.self)
    }
}

extension VercelContracts4.V1.Perimeters.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/perimeters"
        \.perimeterId
        "rename"
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Request.RenameQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Perimeters.Request.Rename.self)
    }
}

extension VercelContracts4.V1.Perimeters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        \.perimeterId
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Perimeters.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/perimeters"
        \.perimeterId
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Perimeters.Request.Replace.self)
    }
}

extension VercelContracts4.V1.Perimeters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/perimeters"
        \.perimeterId
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Perimeters {
    public enum Request {}
}

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: VercelContracts4.V1.Perimeters.Request.Create.Metadata
        @Named("defaultRoute")
        public var defaultRoute: VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute
        public var policy: JSON?
        @Named("authorizedWorkloads")
        public var authorizedWorkloads: [VercelContracts4.V1.Perimeters.Request.Create.AuthorizedWorkloads]?
        public var routes: [VercelContracts4.V1.Perimeters.Request.Create.Routes]?

        public init(
            metadata: VercelContracts4.V1.Perimeters.Request.Create.Metadata,
            defaultRoute: VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute,
            policy: JSON? = nil,
            authorizedWorkloads: [VercelContracts4.V1.Perimeters.Request.Create.AuthorizedWorkloads]? = nil,
            routes: [VercelContracts4.V1.Perimeters.Request.Create.Routes]? = nil
        ) {
            self.metadata = metadata
            self.defaultRoute = defaultRoute
            self.policy = policy
            self.authorizedWorkloads = authorizedWorkloads
            self.routes = routes
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("authorizedWorkloads")
        public var authorizedWorkloads: [VercelContracts4.V1.Perimeters.Request.Replace.AuthorizedWorkloads]
        @Named("defaultRoute")
        public var defaultRoute: VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute
        public var policy: JSON?
        public var routes: [VercelContracts4.V1.Perimeters.Request.Replace.Routes]?
        public var description: String?

        public init(
            authorizedWorkloads: [VercelContracts4.V1.Perimeters.Request.Replace.AuthorizedWorkloads],
            defaultRoute: VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute,
            policy: JSON? = nil,
            routes: [VercelContracts4.V1.Perimeters.Request.Replace.Routes]? = nil,
            description: String? = nil
        ) {
            self.authorizedWorkloads = authorizedWorkloads
            self.defaultRoute = defaultRoute
            self.policy = policy
            self.routes = routes
            self.description = description
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request {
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

extension VercelContracts4.V1.Perimeters {
    public enum Reply {}
}

extension VercelContracts4.V1.Perimeters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts4.V1.Perimeters.Reply.List.Pagination
        public var perimeters: [VercelContracts4.V1.Perimeters.Reply.List.Perimeters]

        public init(pagination: VercelContracts4.V1.Perimeters.Reply.List.Pagination, perimeters: [VercelContracts4.V1.Perimeters.Reply.List.Perimeters]) {
            self.pagination = pagination
            self.perimeters = perimeters
        }
    }
}

extension VercelContracts4.V1.Perimeters.Reply.List {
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

extension VercelContracts4.V1.Perimeters.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Perimeters: Hashable, Sendable, JSON.Coded {
        public var metadata: Vercel.PerimeterMetadata

        public init(metadata: Vercel.PerimeterMetadata) {
            self.metadata = metadata
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute.SecureCompute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        @Named("networkId")
        public var networkId: String
        public var region: String

        public init(networkId: String, region: String) {
            self.networkId = networkId
            self.region = region
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["directInternet"]) { return .directInternet(try JSON.coder.parse(json: json["directInternet"])) }
                if Vercel.has(json, ["secureCompute"]) { return .secureCompute(try VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute.SecureCompute.coder.parse(json: json["secureCompute"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): .object([("directInternet", try JSON.coder.json(value))])
                case .secureCompute(let value): .object([("secureCompute", try VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute.SecureCompute.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        public var networks: [VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute.SecureCompute.Networks]

        public init(networks: [VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute.SecureCompute.Networks]) {
            self.networks = networks
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.Routes.Route.SecureCompute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        @Named("networkId")
        public var networkId: String
        public var region: String

        public init(networkId: String, region: String) {
            self.networkId = networkId
            self.region = region
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.Routes.Route {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["directInternet"]) { return .directInternet(try JSON.coder.parse(json: json["directInternet"])) }
                if Vercel.has(json, ["secureCompute"]) { return .secureCompute(try VercelContracts4.V1.Perimeters.Request.Create.Routes.Route.SecureCompute.coder.parse(json: json["secureCompute"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): .object([("directInternet", try JSON.coder.json(value))])
                case .secureCompute(let value): .object([("secureCompute", try VercelContracts4.V1.Perimeters.Request.Create.Routes.Route.SecureCompute.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        public var networks: [VercelContracts4.V1.Perimeters.Request.Create.Routes.Route.SecureCompute.Networks]

        public init(networks: [VercelContracts4.V1.Perimeters.Request.Create.Routes.Route.SecureCompute.Networks]) {
            self.networks = networks
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?
        public var cidrs: [String]?

        public init(domains: [String]? = nil, cidrs: [String]? = nil) {
            self.domains = domains
            self.cidrs = cidrs
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create.Routes {
    public enum Route: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(JSON)
        indirect case secureCompute(VercelContracts4.V1.Perimeters.Request.Create.Routes.Route.SecureCompute)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedWorkloads: Hashable, Sendable, JSON.Coded {
        @Named("ownerId")
        public var ownerId: String
        @Named("workloadType")
        public var workloadType: String
        @Named("projectId")
        public var projectId: String?
        @Named("allProjects")
        public var allProjects: Bool?

        public init(ownerId: String, workloadType: String, projectId: String? = nil, allProjects: Bool? = nil) {
            self.ownerId = ownerId
            self.workloadType = workloadType
            self.projectId = projectId
            self.allProjects = allProjects
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create {
    public enum DefaultRoute: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(JSON)
        indirect case secureCompute(VercelContracts4.V1.Perimeters.Request.Create.DefaultRoute.SecureCompute)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Perimeters.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts4.V1.Perimeters.Request.Create.Routes.Match
        @Named("useDefault")
        public var useDefault: JSON?
        public var route: VercelContracts4.V1.Perimeters.Request.Create.Routes.Route?

        public init(match: VercelContracts4.V1.Perimeters.Request.Create.Routes.Match, useDefault: JSON? = nil, route: VercelContracts4.V1.Perimeters.Request.Create.Routes.Route? = nil) {
            self.match = match
            self.useDefault = useDefault
            self.route = route
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute.SecureCompute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        @Named("networkId")
        public var networkId: String
        public var region: String

        public init(networkId: String, region: String) {
            self.networkId = networkId
            self.region = region
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["directInternet"]) { return .directInternet(try JSON.coder.parse(json: json["directInternet"])) }
                if Vercel.has(json, ["secureCompute"]) {
                    return .secureCompute(try VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute.SecureCompute.coder.parse(json: json["secureCompute"]))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): .object([("directInternet", try JSON.coder.json(value))])
                case .secureCompute(let value): .object([("secureCompute", try VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute.SecureCompute.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        public var networks: [VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute.SecureCompute.Networks]

        public init(networks: [VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute.SecureCompute.Networks]) {
            self.networks = networks
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route.SecureCompute {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Networks: Hashable, Sendable, JSON.Coded {
        @Named("networkId")
        public var networkId: String
        public var region: String

        public init(networkId: String, region: String) {
            self.networkId = networkId
            self.region = region
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["directInternet"]) { return .directInternet(try JSON.coder.parse(json: json["directInternet"])) }
                if Vercel.has(json, ["secureCompute"]) {
                    return .secureCompute(try VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route.SecureCompute.coder.parse(json: json["secureCompute"]))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directInternet(let value): .object([("directInternet", try JSON.coder.json(value))])
                case .secureCompute(let value): .object([("secureCompute", try VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route.SecureCompute.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureCompute: Hashable, Sendable, JSON.Coded {
        public var networks: [VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route.SecureCompute.Networks]

        public init(networks: [VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route.SecureCompute.Networks]) {
            self.networks = networks
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var domains: [String]?
        public var cidrs: [String]?

        public init(domains: [String]? = nil, cidrs: [String]? = nil) {
            self.domains = domains
            self.cidrs = cidrs
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace.Routes {
    public enum Route: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(JSON)
        indirect case secureCompute(VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route.SecureCompute)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedWorkloads: Hashable, Sendable, JSON.Coded {
        @Named("ownerId")
        public var ownerId: String
        @Named("workloadType")
        public var workloadType: String
        @Named("projectId")
        public var projectId: String?
        @Named("allProjects")
        public var allProjects: Bool?

        public init(ownerId: String, workloadType: String, projectId: String? = nil, allProjects: Bool? = nil) {
            self.ownerId = ownerId
            self.workloadType = workloadType
            self.projectId = projectId
            self.allProjects = allProjects
        }
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace {
    public enum DefaultRoute: Hashable, Sendable, JSON.Coded {
        indirect case directInternet(JSON)
        indirect case secureCompute(VercelContracts4.V1.Perimeters.Request.Replace.DefaultRoute.SecureCompute)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Perimeters.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts4.V1.Perimeters.Request.Replace.Routes.Match
        @Named("useDefault")
        public var useDefault: JSON?
        public var route: VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route?

        public init(match: VercelContracts4.V1.Perimeters.Request.Replace.Routes.Match, useDefault: JSON? = nil, route: VercelContracts4.V1.Perimeters.Request.Replace.Routes.Route? = nil) {
            self.match = match
            self.useDefault = useDefault
            self.route = route
        }
    }
}
