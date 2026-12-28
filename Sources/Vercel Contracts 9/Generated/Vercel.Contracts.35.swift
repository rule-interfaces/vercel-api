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

extension VercelContracts9.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var cmd: VercelContracts9.V2.Sandboxes.Sessions.Cmd { get }
            var fs: VercelContracts9.V2.Sandboxes.Sessions.Fs { get }
            func list(_ query: VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.List
            func get(sessionId: String, _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.Get
            func stop(sessionId: String, _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.StopQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop
            func extendTimeout(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.ExtendTimeoutQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Request.ExtendTimeout
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.ExtendTimeout
            func networkPolicy(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.NetworkPolicy
            func snapshot(
                sessionId: String,
                _ query: VercelContracts9.V2.Sandboxes.Sessions.Request.SnapshotQuery,
                _ request: VercelContracts9.V2.Sandboxes.Sessions.Request.Snapshot
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Sessions.Reply.Snapshot
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        \.sessionId
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Request.GetQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "stop"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Request.StopQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.ExtendTimeout: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "extend-timeout"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Request.ExtendTimeoutQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Request.ExtendTimeout.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.NetworkPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "network-policy"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Snapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "snapshot"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Sessions.Request.SnapshotQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Sessions.Request.Snapshot.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var project: String?
        public var name: String?
        public var limit: Double?
        public var cursor: String?
        @Named("sortOrder")
        public var sortOrder: VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            project: String? = nil,
            name: String? = nil,
            limit: Double? = nil,
            cursor: String? = nil,
            sortOrder: VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery.SortOrder? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.project = project
            self.name = name
            self.limit = limit
            self.cursor = cursor
            self.sortOrder = sortOrder
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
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

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExtendTimeoutQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendTimeout: Hashable, Sendable, JSON.Coded {
        public var duration: Double

        public init(duration: Double) {
            self.duration = duration
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct NetworkPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    public enum NetworkPolicyBody: Hashable, Sendable, JSON.Coded {
        indirect case mode(VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode)
        indirect case allow(VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SnapshotQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?

        public init(expiration: Int64? = nil) {
            self.expiration = expiration
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions {
    public enum Reply {}
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case pagination(VercelContracts9.V2.Sandboxes.Sessions.Reply.List.Pagination)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var routes: [Vercel.SandboxPublicRoute]
        public var session: Vercel.Session

        public init(routes: [Vercel.SandboxPublicRoute], session: Vercel.Session) {
            self.routes = routes
            self.session = session
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop.Object)
        indirect case sandbox(VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop.Sandbox)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendTimeout: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session

        public init(session: Vercel.Session) {
            self.session = session
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkPolicy: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session

        public init(session: Vercel.Session) {
            self.session = session
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session
        public var snapshot: Vercel.Snapshot

        @inline(never)
        public init(session: Vercel.Session, snapshot: Vercel.Snapshot) {
            self.session = session
            self.snapshot = snapshot
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply.List.Pagination {
    @Coded(keys: .snake)
    public struct PaginationValue: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "sessions"]) { return .pagination(try VercelContracts9.V2.Sandboxes.Sessions.Reply.List.Pagination.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .pagination(let value): try VercelContracts9.V2.Sandboxes.Sessions.Reply.List.Pagination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts9.V2.Sandboxes.Sessions.Reply.List.Pagination.PaginationValue
        public var sessions: [Vercel.Session]

        public init(pagination: VercelContracts9.V2.Sandboxes.Sessions.Reply.List.Pagination.PaginationValue, sessions: [Vercel.Session]) {
            self.pagination = pagination
            self.sessions = sessions
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["sandbox", "session", "snapshot"]) { return .sandbox(try VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop.Sandbox.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["session"]) { return .object(try VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop.Object.coder.json(value)
                case .sandbox(let value): try VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop.Sandbox.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session

        public init(session: Vercel.Session) {
            self.session = session
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Reply.Stop {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sandbox: Hashable, Sendable, JSON.Coded {
        public var sandbox: Vercel.NamedSandbox
        public var session: Vercel.Session
        public var snapshot: Vercel.Snapshot

        @inline(never)
        public init(sandbox: Vercel.NamedSandbox, session: Vercel.Session, snapshot: Vercel.Snapshot) {
            self.sandbox = sandbox
            self.session = session
            self.snapshot = snapshot
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.ModeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow-all": .allowAll
            case "deny-all": .denyAll
            case "custom": .custom
            case "default-allow": .defaultAllow
            case "default-deny": .defaultDeny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "allow-all"
        case .denyAll: "deny-all"
        case .custom: "custom"
        case .defaultAllow: "default-allow"
        case .defaultDeny: "default-deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Path: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionRules: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var headers: [String: String]
        public var match: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match?

        public init(domain: String, headers: [String: String], match: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules.Match? = nil) {
            self.domain = domain
            self.headers = headers
            self.match = match
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Path: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: Int64
        public var headers: [String: String]?
        public var body: String?
        @Named("contentType")
        public var contentType: String?

        public init(statusCode: Int64, headers: [String: String]? = nil, body: String? = nil, contentType: String? = nil) {
            self.statusCode = statusCode
            self.headers = headers
            self.body = body
            self.contentType = contentType
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match?
        public var transform: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Transform]?
        @Named("forwardURL")
        public var forwardUrl: String?
        public var response: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Response?

        public init(
            match: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Match? = nil,
            transform: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Transform]? = nil,
            forwardUrl: String? = nil,
            response: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object.Response? = nil
        ) {
            self.match = match
            self.transform = transform
            self.forwardUrl = forwardUrl
            self.response = response
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue.Object]])
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subnets: Hashable, Sendable, JSON.Coded {
        public var allow: [String]?
        public var deny: [String]?

        public init(allow: [String]? = nil, deny: [String]? = nil) {
            self.allow = allow
            self.deny = deny
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.coder.json(value)
                case .allow(let value): try VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules]?

        public init(
            mode: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue?
        public var subnets: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.Subnets?

        public init(
            allow: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue? = nil,
            subnets: VercelContracts9.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.Subnets? = nil
        ) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}
