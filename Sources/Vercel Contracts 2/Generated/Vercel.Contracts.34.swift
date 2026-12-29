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

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            var generate: VercelContracts2.V1.Projects.Routes.Generate { get }
            var versions: VercelContracts2.V1.Projects.Routes.Versions { get }
            func list(idOrName: String, _ query: VercelContracts2.V1.Projects.Routes.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Routes.Request.CreateQuery,
                _ request: VercelContracts2.V1.Projects.Routes.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Create
            func replace(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Routes.Request.ReplaceQuery,
                _ request: VercelContracts2.V1.Projects.Routes.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.StageRoutesReply
            func delete(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Routes.Request.DeleteQuery,
                _ request: VercelContracts2.V1.Projects.Routes.Request.Delete
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Delete
            func update(
                idOrName: String,
                routeId: String,
                _ query: VercelContracts2.V1.Projects.Routes.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.Routes.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Update
        }
    }
}

extension VercelContracts2.V1.Projects.Routes: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Routes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "routes"
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Projects.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "routes"
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Routes.Request.Create.self)
    }
}

extension VercelContracts2.V1.Projects.Routes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.idOrName
        "routes"
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Routes.Request.Replace.self)
    }
}

extension VercelContracts2.V1.Projects.Routes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "routes"
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Routes.Request.Delete.self)
    }
}

extension VercelContracts2.V1.Projects.Routes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "routes"
        \.routeId
        HTTP.Query.form(VercelContracts2.V1.Projects.Routes.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Routes.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.Routes {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Routes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("versionId")
        public var versionId: String?
        public var q: String?
        public var filter: VercelContracts2.V1.Projects.Routes.Request.ListQuery.Filter?
        public var diff: VercelContracts2.V1.Projects.Routes.Request.ListQuery.Diff?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            versionId: String? = nil,
            q: String? = nil,
            filter: VercelContracts2.V1.Projects.Routes.Request.ListQuery.Filter? = nil,
            diff: VercelContracts2.V1.Projects.Routes.Request.ListQuery.Diff? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.versionId = versionId
            self.q = q
            self.filter = filter
            self.diff = diff
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request {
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

extension VercelContracts2.V1.Projects.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var route: Vercel.Route2
        public var position: VercelContracts2.V1.Projects.Routes.Request.Create.Position?

        public init(route: Vercel.Route2, position: VercelContracts2.V1.Projects.Routes.Request.Create.Position? = nil) {
            self.route = route
            self.position = position
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var overwrite: Bool?
        public var routes: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes]?

        public init(overwrite: Bool? = nil, routes: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes]? = nil) {
            self.overwrite = overwrite
            self.routes = routes
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request {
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

extension VercelContracts2.V1.Projects.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("routeIds")
        public var routeIds: [String]

        public init(routeIds: [String]) {
            self.routeIds = routeIds
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request {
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

extension VercelContracts2.V1.Projects.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var route: Vercel.Route2?
        public var restore: Bool?

        public init(route: Vercel.Route2? = nil, restore: Bool? = nil) {
            self.route = route
            self.restore = restore
        }
    }
}

extension VercelContracts2.V1.Projects.Routes {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.Routes.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case diffCount(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount)
        indirect case object2(VercelContracts2.V1.Projects.Routes.Reply.List.Object2)
        indirect case limit(VercelContracts2.V1.Projects.Routes.Reply.List.Limit)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var route: Vercel.Routes3
        public var version: Vercel.Version2

        public init(route: Vercel.Routes3, version: Vercel.Version2) {
            self.route = route
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deletedCount")
        public var deletedCount: Double
        public var version: Vercel.Version2

        public init(deletedCount: Double, version: Vercel.Version2) {
            self.deletedCount = deletedCount
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var version: Vercel.Version2
        public var route: Vercel.Routes3?

        public init(version: Vercel.Version2, route: Vercel.Routes3? = nil) {
            self.version = version
            self.route = route
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.ListQuery.Filter {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Request.ListQuery.Diff {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Bool.fields, node) { return .flag(value) }
                if let value = Vercel.read(String.fields, node) { return .only(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .only(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.ListQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rewrite
        case redirect
        case setStatus = "set_status"
        case transform
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.ListQuery {
    public indirect enum Diff: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case only(String)
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LimitValue: Hashable, Sendable, JSON.Coded {
        @Named("currentRoutes")
        public var currentRoutes: Double
        @Named("maxRoutes")
        public var maxRoutes: Double

        public init(currentRoutes: Double, maxRoutes: Double) {
            self.currentRoutes = currentRoutes
            self.maxRoutes = maxRoutes
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["diffCount", "routes", "version"]) { return .diffCount(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["limit", "routes", "version"]) { return .limit(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["routes", "version"]) { return .object2(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .diffCount(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.coder.json(value)
                case .object2(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.coder.json(value)
                case .limit(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiffCount: Hashable, Sendable, JSON.Coded {
        @Named("diffCount")
        public var diffCount: Double
        public var routes: [Vercel.Routes3]
        public var version: Vercel.Version2

        public init(diffCount: Double, routes: [Vercel.Routes3], version: Vercel.Version2) {
            self.diffCount = diffCount
            self.routes = routes
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var routes: [Vercel.Routes3]
        public var version: Vercel.Version2

        public init(routes: [Vercel.Routes3], version: Vercel.Version2) {
            self.routes = routes
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limit: Hashable, Sendable, JSON.Coded {
        public var limit: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.LimitValue
        public var routes: [Vercel.Routes3]
        public var version: Vercel.Version2

        public init(limit: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.LimitValue, routes: [Vercel.Routes3], version: Vercel.Version2) {
            self.limit = limit
            self.routes = routes
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Position.Placement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "start": .start
            case "end": .end
            case "after": .after
            case "before": .before
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "start"
        case .end: "end"
        case .after: "after"
        case .before: "before"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Position {
    public enum Placement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case end
        case after
        case before
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Position: Hashable, Sendable, JSON.Coded {
        public var placement: VercelContracts2.V1.Projects.Routes.Request.Create.Position.Placement?
        @Named("referenceId")
        public var referenceId: String?

        public init(placement: VercelContracts2.V1.Projects.Routes.Request.Create.Position.Placement? = nil, referenceId: String? = nil) {
            self.placement = placement
            self.referenceId = referenceId
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: Vercel.Route
        public var description: String?
        public var enabled: Bool?

        public init(id: String, name: String, route: Vercel.Route, description: String? = nil, enabled: Bool? = nil) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
        }
    }
}
