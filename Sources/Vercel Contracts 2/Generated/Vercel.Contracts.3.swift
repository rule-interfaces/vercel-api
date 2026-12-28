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
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Routes.Reply.Replace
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
        public var route: VercelContracts2.V1.Projects.Routes.Request.Create.Route
        public var position: VercelContracts2.V1.Projects.Routes.Request.Create.Position?

        public init(route: VercelContracts2.V1.Projects.Routes.Request.Create.Route, position: VercelContracts2.V1.Projects.Routes.Request.Create.Position? = nil) {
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
        public var route: VercelContracts2.V1.Projects.Routes.Request.Update.Route?
        public var restore: Bool?

        public init(route: VercelContracts2.V1.Projects.Routes.Request.Update.Route? = nil, restore: Bool? = nil) {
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
        public var route: VercelContracts2.V1.Projects.Routes.Reply.Create.Route
        public var version: VercelContracts2.V1.Projects.Routes.Reply.Create.Version

        public init(route: VercelContracts2.V1.Projects.Routes.Reply.Create.Route, version: VercelContracts2.V1.Projects.Routes.Reply.Create.Version) {
            self.route = route
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts2.V1.Projects.Routes.Reply.Replace.Version

        public init(version: VercelContracts2.V1.Projects.Routes.Reply.Replace.Version) {
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deletedCount")
        public var deletedCount: Double
        public var version: VercelContracts2.V1.Projects.Routes.Reply.Delete.Version

        public init(deletedCount: Double, version: VercelContracts2.V1.Projects.Routes.Reply.Delete.Version) {
            self.deletedCount = deletedCount
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts2.V1.Projects.Routes.Reply.Update.Version
        public var route: VercelContracts2.V1.Projects.Routes.Reply.Update.Route?

        public init(version: VercelContracts2.V1.Projects.Routes.Reply.Update.Version, route: VercelContracts2.V1.Projects.Routes.Reply.Update.Route? = nil) {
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

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key

        public init(key: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") {
                    return .set(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) {
                    return .target(try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.coder.json(value)
                case .set(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.Op
        public var target: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TypeValue
        public var args: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.Op,
            target: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TargetValue,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.TypeValue,
            args: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.Op
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.Op,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Mitigate.Action

        public init(action: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Target)
        indirect case set(VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms.Set)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.RouteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "set_status": .setStatus
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .setStatus: "set_status"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Destination?
        public var env: [String]?
        public var has: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing]?
        public var mitigate: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Destination? = nil,
            env: [String]? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Missing]? = nil,
            mitigate: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes {
    public enum RouteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case rewrite
        case setStatus
        case transform
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route
        public var description: String?
        public var enabled: Bool?
        @Named("rawDest")
        public var rawDest: String?
        @Named("rawSrc")
        public var rawSrc: String?
        @Named("routeType")
        public var routeType: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.RouteType?
        @Named("srcSyntax")
        public var srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.SrcSyntax?
        public var staged: Bool?

        public init(
            id: String,
            name: String,
            route: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.Route,
            description: String? = nil,
            enabled: Bool? = nil,
            rawDest: String? = nil,
            rawSrc: String? = nil,
            routeType: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.RouteType? = nil,
            srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes.SrcSyntax? = nil,
            staged: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.rawDest = rawDest
            self.rawSrc = rawSrc
            self.routeType = routeType
            self.srcSyntax = srcSyntax
            self.staged = staged
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key

        public init(key: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") {
                    return .set(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) {
                    return .target(try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.coder.json(value)
                case .set(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.Op
        public var target: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TypeValue
        public var args: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.Op,
            target: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TargetValue,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.TypeValue,
            args: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.Op
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.Op,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Mitigate.Action

        public init(action: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Target)
        indirect case set(VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms.Set)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.RouteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "set_status": .setStatus
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .setStatus: "set_status"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Destination?
        public var env: [String]?
        public var has: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing]?
        public var mitigate: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Destination? = nil,
            env: [String]? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Missing]? = nil,
            mitigate: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes {
    public enum RouteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case rewrite
        case setStatus
        case transform
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route
        public var description: String?
        public var enabled: Bool?
        @Named("rawDest")
        public var rawDest: String?
        @Named("rawSrc")
        public var rawSrc: String?
        @Named("routeType")
        public var routeType: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.RouteType?
        @Named("srcSyntax")
        public var srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.SrcSyntax?
        public var staged: Bool?

        public init(
            id: String,
            name: String,
            route: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.Route,
            description: String? = nil,
            enabled: Bool? = nil,
            rawDest: String? = nil,
            rawSrc: String? = nil,
            routeType: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.RouteType? = nil,
            srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes.SrcSyntax? = nil,
            staged: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.rawDest = rawDest
            self.rawSrc = rawSrc
            self.routeType = routeType
            self.srcSyntax = srcSyntax
            self.staged = staged
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key

        public init(key: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") {
                    return .set(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) {
                    return .target(try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.coder.json(value)
                case .set(let value): try VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.Op
        public var target: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue
        public var type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TypeValue
        public var args: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.Op,
            target: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TargetValue,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.TypeValue,
            args: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.Op
        public let type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.Op,
            type: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Mitigate.Action

        public init(action: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Target)
        indirect case set(VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms.Set)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.RouteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "set_status": .setStatus
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .setStatus: "set_status"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Destination?
        public var env: [String]?
        public var has: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing]?
        public var mitigate: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Destination? = nil,
            env: [String]? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Missing]? = nil,
            mitigate: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes {
    public enum RouteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case rewrite
        case setStatus
        case transform
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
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

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route
        public var description: String?
        public var enabled: Bool?
        @Named("rawDest")
        public var rawDest: String?
        @Named("rawSrc")
        public var rawSrc: String?
        @Named("routeType")
        public var routeType: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.RouteType?
        @Named("srcSyntax")
        public var srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.SrcSyntax?
        public var staged: Bool?

        public init(
            id: String,
            name: String,
            route: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.Route,
            description: String? = nil,
            enabled: Bool? = nil,
            rawDest: String? = nil,
            rawSrc: String? = nil,
            routeType: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.RouteType? = nil,
            srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes.SrcSyntax? = nil,
            staged: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.rawDest = rawDest
            self.rawSrc = rawSrc
            self.routeType = routeType
            self.srcSyntax = srcSyntax
            self.staged = staged
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List.Limit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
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
        public var routes: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes]
        public var version: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Version

        public init(diffCount: Double, routes: [VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Routes], version: VercelContracts2.V1.Projects.Routes.Reply.List.DiffCount.Version) {
            self.diffCount = diffCount
            self.routes = routes
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var routes: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes]
        public var version: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Version

        public init(routes: [VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Routes], version: VercelContracts2.V1.Projects.Routes.Reply.List.Object2.Version) {
            self.routes = routes
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limit: Hashable, Sendable, JSON.Coded {
        public var limit: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.LimitValue
        public var routes: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes]
        public var version: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Version

        public init(
            limit: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.LimitValue,
            routes: [VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Routes],
            version: VercelContracts2.V1.Projects.Routes.Reply.List.Limit.Version
        ) {
            self.limit = limit
            self.routes = routes
            self.version = version
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Has.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "header": .header
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .header: "header"
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Has {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case header
        case cookie
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Missing.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "header": .header
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .header: "header"
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Missing {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case header
        case cookie
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "set": .set
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .set: "set"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case set
        case delete
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Has.TypeValue?
        public var key: String?
        public var value: String?

        public init(type: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Has.TypeValue? = nil, key: String? = nil, value: String? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Missing: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Missing.TypeValue?
        public var key: String?
        public var value: String?

        public init(type: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Missing.TypeValue? = nil, key: String? = nil, value: String? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms.TypeValue?
        public var op: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms.Op?
        public var target: JSON?
        public var args: JSON?
        public var env: [String]?

        public init(
            type: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms.TypeValue? = nil,
            op: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms.Op? = nil,
            target: JSON? = nil,
            args: JSON? = nil,
            env: [String]? = nil
        ) {
            self.type = type
            self.op = op
            self.target = target
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Create.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteValue: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var dest: String?
        public var headers: JSON?
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var status: Int64?
        public var has: [VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Has]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Missing]?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms]?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?

        public init(
            src: String,
            dest: String? = nil,
            headers: JSON? = nil,
            caseSensitive: Bool? = nil,
            status: Int64? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Has]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Missing]? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue.Transforms]? = nil,
            respectOriginCacheControl: Bool? = nil
        ) {
            self.src = src
            self.dest = dest
            self.headers = headers
            self.caseSensitive = caseSensitive
            self.status = status
            self.has = has
            self.missing = missing
            self.transforms = transforms
            self.respectOriginCacheControl = respectOriginCacheControl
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
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue
        public var description: String?
        public var enabled: Bool?
        @Named("srcSyntax")
        public var srcSyntax: VercelContracts2.V1.Projects.Routes.Request.Create.Route.SrcSyntax?

        public init(
            name: String,
            route: VercelContracts2.V1.Projects.Routes.Request.Create.Route.RouteValue,
            description: String? = nil,
            enabled: Bool? = nil,
            srcSyntax: VercelContracts2.V1.Projects.Routes.Request.Create.Route.SrcSyntax? = nil
        ) {
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.srcSyntax = srcSyntax
        }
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

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key

        public init(key: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") {
                    return .set(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) {
                    return .target(try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.coder.json(value)
                case .set(let value): try VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.Op
        public var target: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue
        public var type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TypeValue
        public var args: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.Op,
            target: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TargetValue,
            type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.TypeValue,
            args: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.Op
        public let type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.Op,
            type: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Mitigate.Action

        public init(action: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Target)
        indirect case set(VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms.Set)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "set_status": .setStatus
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .setStatus: "set_status"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteValue: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Destination?
        public var env: [String]?
        public var has: [VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing]?
        public var mitigate: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Destination? = nil,
            env: [String]? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Missing]? = nil,
            mitigate: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route {
    public enum RouteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case rewrite
        case setStatus
        case transform
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create.Route {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue
        public var description: String?
        public var enabled: Bool?
        @Named("rawDest")
        public var rawDest: String?
        @Named("rawSrc")
        public var rawSrc: String?
        @Named("routeType")
        public var routeType: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteType?
        @Named("srcSyntax")
        public var srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.SrcSyntax?
        public var staged: Bool?

        public init(
            id: String,
            name: String,
            route: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteValue,
            description: String? = nil,
            enabled: Bool? = nil,
            rawDest: String? = nil,
            rawSrc: String? = nil,
            routeType: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.RouteType? = nil,
            srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.Create.Route.SrcSyntax? = nil,
            staged: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.rawDest = rawDest
            self.rawSrc = rawSrc
            self.routeType = routeType
            self.srcSyntax = srcSyntax
            self.staged = staged
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Has.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "header": .header
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .header: "header"
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Has {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case header
        case cookie
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Missing.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "header": .header
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .header: "header"
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Missing {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case header
        case cookie
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "set": .set
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .set: "set"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case set
        case delete
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Has.TypeValue?
        public var key: String?
        public var value: String?

        public init(type: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Has.TypeValue? = nil, key: String? = nil, value: String? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Missing: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Missing.TypeValue?
        public var key: String?
        public var value: String?

        public init(type: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Missing.TypeValue? = nil, key: String? = nil, value: String? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms.TypeValue?
        public var op: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms.Op?
        public var target: JSON?
        public var args: JSON?
        public var env: [String]?

        public init(
            type: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms.TypeValue? = nil,
            op: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms.Op? = nil,
            target: JSON? = nil,
            args: JSON? = nil,
            env: [String]? = nil
        ) {
            self.type = type
            self.op = op
            self.target = target
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var dest: String?
        public var headers: JSON?
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var status: Int64?
        public var has: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Has]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Missing]?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms]?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?

        public init(
            src: String,
            dest: String? = nil,
            headers: JSON? = nil,
            caseSensitive: Bool? = nil,
            status: Int64? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Has]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Missing]? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route.Transforms]? = nil,
            respectOriginCacheControl: Bool? = nil
        ) {
            self.src = src
            self.dest = dest
            self.headers = headers
            self.caseSensitive = caseSensitive
            self.status = status
            self.has = has
            self.missing = missing
            self.transforms = transforms
            self.respectOriginCacheControl = respectOriginCacheControl
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route
        public var description: String?
        public var enabled: Bool?

        public init(id: String, name: String, route: VercelContracts2.V1.Projects.Routes.Request.Replace.Routes.Route, description: String? = nil, enabled: Bool? = nil) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Has.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "header": .header
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .header: "header"
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Has {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case header
        case cookie
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Missing.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "header": .header
            case "cookie": .cookie
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .header: "header"
        case .cookie: "cookie"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Missing {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case header
        case cookie
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "set": .set
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .set: "set"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case set
        case delete
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Has.TypeValue?
        public var key: String?
        public var value: String?

        public init(type: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Has.TypeValue? = nil, key: String? = nil, value: String? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Missing: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Missing.TypeValue?
        public var key: String?
        public var value: String?

        public init(type: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Missing.TypeValue? = nil, key: String? = nil, value: String? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms.TypeValue?
        public var op: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms.Op?
        public var target: JSON?
        public var args: JSON?
        public var env: [String]?

        public init(
            type: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms.TypeValue? = nil,
            op: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms.Op? = nil,
            target: JSON? = nil,
            args: JSON? = nil,
            env: [String]? = nil
        ) {
            self.type = type
            self.op = op
            self.target = target
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteValue: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var dest: String?
        public var headers: JSON?
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var status: Int64?
        public var has: [VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Has]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Missing]?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms]?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?

        public init(
            src: String,
            dest: String? = nil,
            headers: JSON? = nil,
            caseSensitive: Bool? = nil,
            status: Int64? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Has]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Missing]? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue.Transforms]? = nil,
            respectOriginCacheControl: Bool? = nil
        ) {
            self.src = src
            self.dest = dest
            self.headers = headers
            self.caseSensitive = caseSensitive
            self.status = status
            self.has = has
            self.missing = missing
            self.transforms = transforms
            self.respectOriginCacheControl = respectOriginCacheControl
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue
        public var description: String?
        public var enabled: Bool?
        @Named("srcSyntax")
        public var srcSyntax: VercelContracts2.V1.Projects.Routes.Request.Update.Route.SrcSyntax?

        public init(
            name: String,
            route: VercelContracts2.V1.Projects.Routes.Request.Update.Route.RouteValue,
            description: String? = nil,
            enabled: Bool? = nil,
            srcSyntax: VercelContracts2.V1.Projects.Routes.Request.Update.Route.SrcSyntax? = nil
        ) {
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.srcSyntax = srcSyntax
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Destination {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["service"]) {
                    return .service(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Destination.Service.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .service(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Destination.Service.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var path: String?
        public var type: String?

        public init(service: String, path: String? = nil, type: String? = nil) {
            self.service = service
            self.path = path
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "header": .header
            case "query": .query
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .header: "header"
        case .query: "query"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var re: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            re: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.re = re
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case header
        case query
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type"]) { return .key(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .host(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.coder.json(value)
                case .key(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value

        public init(value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.TypeValue
        public var value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.TypeValue,
            value: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key.Value? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.Args {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "append": .append
            case "delete": .delete
            case "set": .set
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .append: "append"
        case .delete: "delete"
        case .set: "set"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.Eq {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key.Object {
    public enum Eq: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.Eq?
        public var gt: Double?
        public var gte: Double?
        public var inc: [String]?
        public var lt: Double?
        public var lte: Double?
        public var neq: String?
        public var ninc: [String]?
        public var pre: String?
        public var suf: String?

        public init(
            eq: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key.Object.Eq? = nil,
            gt: Double? = nil,
            gte: Double? = nil,
            inc: [String]? = nil,
            lt: Double? = nil,
            lte: Double? = nil,
            neq: String? = nil,
            ninc: [String]? = nil,
            pre: String? = nil,
            suf: String? = nil
        ) {
            self.eq = eq
            self.gt = gt
            self.gte = gte
            self.inc = inc
            self.lt = lt
            self.lte = lte
            self.neq = neq
            self.ninc = ninc
            self.pre = pre
            self.suf = suf
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue {
    public enum Key: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request.headers": .requestHeaders
            case "request.query": .requestQuery
            case "response.headers": .responseHeaders
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestHeaders: "request.headers"
        case .requestQuery: "request.query"
        case .responseHeaders: "response.headers"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target {
    public enum Args: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case append
        case delete
        case set
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetValue: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key

        public init(key: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue.Key) {
            self.key = key
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestHeaders
        case requestQuery
        case responseHeaders
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.Op {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["op"] == .string("set") && json["type"] == .string("request.path") {
                    return .set(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["op", "target", "type"]) {
                    return .target(try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.coder.json(value)
                case .set(let value): try VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.Op
        public var target: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue
        public var type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TypeValue
        public var args: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.Args?
        public var env: [String]?

        public init(
            op: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.Op,
            target: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TargetValue,
            type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.TypeValue,
            args: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target.Args? = nil,
            env: [String]? = nil
        ) {
            self.op = op
            self.target = target
            self.type = type
            self.args = args
            self.env = env
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.Op
        public let type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.Op,
            type: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case service(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Destination.Service)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue {
    public enum Has: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var cookie: String?
        public var redirect: [String: String]?

        public init(cookie: String? = nil, redirect: [String: String]? = nil) {
            self.cookie = cookie
            self.redirect = redirect
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue {
    public enum Missing: Hashable, Sendable, JSON.Coded {
        indirect case host(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Host)
        indirect case key(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing.Key)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Mitigate.Action

        public init(action: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue {
    public enum Transforms: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Target)
        indirect case set(VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms.Set)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "redirect": .redirect
            case "rewrite": .rewrite
            case "set_status": .setStatus
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .redirect: "redirect"
        case .rewrite: "rewrite"
        case .setStatus: "set_status"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route.SrcSyntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "path-to-regexp": .pathToRegexp
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .pathToRegexp: "path-to-regexp"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteValue: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Destination?
        public var env: [String]?
        public var has: [VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing]?
        public var mitigate: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Destination? = nil,
            env: [String]? = nil,
            has: [VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Missing]? = nil,
            mitigate: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route {
    public enum RouteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case redirect
        case rewrite
        case setStatus
        case transform
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update.Route {
    public enum SrcSyntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case pathToRegexp
        case regex
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var route: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue
        public var description: String?
        public var enabled: Bool?
        @Named("rawDest")
        public var rawDest: String?
        @Named("rawSrc")
        public var rawSrc: String?
        @Named("routeType")
        public var routeType: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteType?
        @Named("srcSyntax")
        public var srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.SrcSyntax?
        public var staged: Bool?

        public init(
            id: String,
            name: String,
            route: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteValue,
            description: String? = nil,
            enabled: Bool? = nil,
            rawDest: String? = nil,
            rawSrc: String? = nil,
            routeType: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.RouteType? = nil,
            srcSyntax: VercelContracts2.V1.Projects.Routes.Reply.Update.Route.SrcSyntax? = nil,
            staged: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.route = route
            self.description = description
            self.enabled = enabled
            self.rawDest = rawDest
            self.rawSrc = rawSrc
            self.routeType = routeType
            self.srcSyntax = srcSyntax
            self.staged = staged
        }
    }
}

extension VercelContracts2.V1.Projects.Routes.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        @Named("s3Key")
        public var s3Key: String
        public var alias: String?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        @Named("ruleCount")
        public var ruleCount: Double?

        public init(createdBy: String, id: String, lastModified: Double, s3Key: String, alias: String? = nil, isLive: Bool? = nil, isStaging: Bool? = nil, ruleCount: Double? = nil) {
            self.createdBy = createdBy
            self.id = id
            self.lastModified = lastModified
            self.s3Key = s3Key
            self.alias = alias
            self.isLive = isLive
            self.isStaging = isStaging
            self.ruleCount = ruleCount
        }
    }
}
