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
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts5.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var cmd: VercelContracts5.V2.Sandboxes.Sessions.Cmd { get }
            var fs: VercelContracts5.V2.Sandboxes.Sessions.Fs { get }
            func list(_ query: VercelContracts5.V2.Sandboxes.Sessions.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Sessions.Reply.List
            func get(sessionId: String, _ query: VercelContracts5.V2.Sandboxes.Sessions.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Sessions.Reply.Get
            func stop(sessionId: String, _ query: VercelContracts5.V2.Sandboxes.Sessions.Request.StopQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop
            func extendTimeout(
                sessionId: String,
                _ query: VercelContracts5.V2.Sandboxes.Sessions.Request.ExtendTimeoutQuery,
                _ request: VercelContracts5.V2.Sandboxes.Sessions.Request.ExtendTimeout
            ) async throws(Vercel.Failure) -> Vercel.ExtendSessionTimeoutReply
            func networkPolicy(
                sessionId: String,
                _ query: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyQuery,
                _ request: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody
            ) async throws(Vercel.Failure) -> Vercel.ExtendSessionTimeoutReply
            func snapshot(
                sessionId: String,
                _ query: VercelContracts5.V2.Sandboxes.Sessions.Request.SnapshotQuery,
                _ request: VercelContracts5.V2.Sandboxes.Sessions.Request.Snapshot
            ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesSessionsBySessionIdSnapshotV2Reply
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions: HTTP.Interface {}

extension VercelContracts5.V2.Sandboxes.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Sessions.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/sessions"
        \.sessionId
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Sessions.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "stop"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Sessions.Request.StopQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.ExtendTimeout: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "extend-timeout"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Sessions.Request.ExtendTimeoutQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Sandboxes.Sessions.Request.ExtendTimeout.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.NetworkPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "network-policy"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Snapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/sessions"
        \.sessionId
        "snapshot"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Sessions.Request.SnapshotQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Sandboxes.Sessions.Request.Snapshot.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions {
    public enum Request {}
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var project: String?
        public var name: String?
        public var limit: Double?
        public var cursor: String?
        @Named("sortOrder")
        public var sortOrder: VercelContracts5.V2.Sandboxes.Sessions.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            project: String? = nil,
            name: String? = nil,
            limit: Double? = nil,
            cursor: String? = nil,
            sortOrder: VercelContracts5.V2.Sandboxes.Sessions.Request.ListQuery.SortOrder? = nil,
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendTimeout: Hashable, Sendable, JSON.Coded {
        public var duration: Double

        public init(duration: Double) {
            self.duration = duration
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
    public enum NetworkPolicyBody: Hashable, Sendable, JSON.Coded {
        indirect case mode(VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode)
        indirect case allow(VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var expiration: Int64?

        public init(expiration: Int64? = nil) {
            self.expiration = expiration
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions {
    public enum Reply {}
}

extension VercelContracts5.V2.Sandboxes.Sessions.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case pagination(VercelContracts5.V2.Sandboxes.Sessions.Reply.List.Pagination)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Reply {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Reply {
    public enum Stop: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop.Object)
        indirect case sandbox(VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop.Sandbox)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "sessions"]) { return .pagination(try VercelContracts5.V2.Sandboxes.Sessions.Reply.List.Pagination.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .pagination(let value): try VercelContracts5.V2.Sandboxes.Sessions.Reply.List.Pagination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination2
        public var sessions: [Vercel.Session]

        public init(pagination: Vercel.Pagination2, sessions: [Vercel.Session]) {
            self.pagination = pagination
            self.sessions = sessions
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["sandbox", "session", "snapshot"]) { return .sandbox(try VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop.Sandbox.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["session"]) { return .object(try VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop.Object.coder.json(value)
                case .sandbox(let value): try VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop.Sandbox.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var session: Vercel.Session

        public init(session: Vercel.Session) {
            self.session = session
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Reply.Stop {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.ModeValue {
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

extension VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(Vercel.Allow.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(Vercel.Allow.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [Vercel.Allow]])
        case other(JSON)
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.coder.json(value)
                case .allow(let value): try VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [Vercel.InjectionRules]?

        public init(
            mode: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [Vercel.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue?
        public var subnets: Vercel.Subnets?

        public init(allow: VercelContracts5.V2.Sandboxes.Sessions.Request.NetworkPolicyBody.Allow.AllowValue? = nil, subnets: Vercel.Subnets? = nil) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}
