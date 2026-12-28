public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_2

extension VercelContracts11.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var sessions: VercelContracts11.V3.Sandboxes.Sessions { get }
            func create(
                _ query: VercelContracts11.V3.Sandboxes.Request.CreateQuery,
                _ request: VercelContracts11.V3.Sandboxes.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts11.V3.Sandboxes.Reply.Create
            func fork(
                name: String,
                _ query: VercelContracts11.V3.Sandboxes.Request.ForkQuery,
                _ request: VercelContracts11.V3.Sandboxes.Request.Fork
            ) async throws(Vercel.Failure) -> VercelContracts11.V3.Sandboxes.Reply.Fork
        }
    }
}

extension VercelContracts11.V3.Sandboxes: HTTP.Interface {}

extension VercelContracts11.V3.Sandboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sandboxes"
        HTTP.Query.form(VercelContracts11.V3.Sandboxes.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts11.V3.Sandboxes.Request.Create.self)
    }
}

extension VercelContracts11.V3.Sandboxes.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sandboxes"
        \.name
        "fork"
        HTTP.Query.form(VercelContracts11.V3.Sandboxes.Request.ForkQuery.self)
        HTTP.Body.json(VercelContracts11.V3.Sandboxes.Request.Fork.self)
    }
}

extension VercelContracts11.V3.Sandboxes {
    public enum Request {}
}

extension VercelContracts11.V3.Sandboxes.Request {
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

extension VercelContracts11.V3.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("networkPolicy")
        public var networkPolicy: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy?
        public var architecture: VercelContracts11.V3.Sandboxes.Request.Create.Architecture?
        public var resources: VercelContracts11.V3.Sandboxes.Request.Create.Resources?
        public var source: VercelContracts11.V3.Sandboxes.Request.Create.Source?
        public var credentials: VercelContracts11.V3.Sandboxes.Request.Create.Credentials?
        @Named("projectId")
        public var projectId: String?
        public var ports: [Int64]?
        public var image: String?
        public var timeout: Int64?
        public var env: [String: String]?
        public var mounts: [String: VercelContracts11.V3.Sandboxes.Request.Create.Mounts]?
        public var region: VercelContracts11.V3.Sandboxes.Request.Create.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts11.V3.Sandboxes.Request.Create.FailoverRegions]?
        @Named("networkId")
        public var networkId: String?
        public var name: String?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: VercelContracts11.V3.Sandboxes.Request.Create.KeepLastSnapshots?
        public var tags: [String: String]?

        public init(
            networkPolicy: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy? = nil,
            architecture: VercelContracts11.V3.Sandboxes.Request.Create.Architecture? = nil,
            resources: VercelContracts11.V3.Sandboxes.Request.Create.Resources? = nil,
            source: VercelContracts11.V3.Sandboxes.Request.Create.Source? = nil,
            credentials: VercelContracts11.V3.Sandboxes.Request.Create.Credentials? = nil,
            projectId: String? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: VercelContracts11.V3.Sandboxes.Request.Create.Mounts]? = nil,
            region: VercelContracts11.V3.Sandboxes.Request.Create.Region? = nil,
            failoverRegions: [VercelContracts11.V3.Sandboxes.Request.Create.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: VercelContracts11.V3.Sandboxes.Request.Create.KeepLastSnapshots? = nil,
            tags: [String: String]? = nil
        ) {
            self.networkPolicy = networkPolicy
            self.architecture = architecture
            self.resources = resources
            self.source = source
            self.credentials = credentials
            self.projectId = projectId
            self.ports = ports
            self.image = image
            self.timeout = timeout
            self.env = env
            self.mounts = mounts
            self.region = region
            self.failoverRegions = failoverRegions
            self.networkId = networkId
            self.name = name
            self.persistent = persistent
            self.snapshotExpiration = snapshotExpiration
            self.expiryNotificationLeadTime = expiryNotificationLeadTime
            self.keepLastSnapshots = keepLastSnapshots
            self.tags = tags
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ForkQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        @Named("networkPolicy")
        public var networkPolicy: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy?
        public var resources: VercelContracts11.V3.Sandboxes.Request.Fork.Resources?
        public var ports: [Int64]?
        public var image: String?
        public var timeout: Int64?
        public var env: [String: String]?
        public var mounts: [String: VercelContracts11.V3.Sandboxes.Request.Fork.Mounts]?
        public var region: VercelContracts11.V3.Sandboxes.Request.Fork.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts11.V3.Sandboxes.Request.Fork.FailoverRegions]?
        @Named("networkId")
        public var networkId: String?
        public var name: String?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: VercelContracts11.V3.Sandboxes.Request.Fork.KeepLastSnapshots?
        public var tags: [String: String]?

        public init(
            networkPolicy: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy? = nil,
            resources: VercelContracts11.V3.Sandboxes.Request.Fork.Resources? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: VercelContracts11.V3.Sandboxes.Request.Fork.Mounts]? = nil,
            region: VercelContracts11.V3.Sandboxes.Request.Fork.Region? = nil,
            failoverRegions: [VercelContracts11.V3.Sandboxes.Request.Fork.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: VercelContracts11.V3.Sandboxes.Request.Fork.KeepLastSnapshots? = nil,
            tags: [String: String]? = nil
        ) {
            self.networkPolicy = networkPolicy
            self.resources = resources
            self.ports = ports
            self.image = image
            self.timeout = timeout
            self.env = env
            self.mounts = mounts
            self.region = region
            self.failoverRegions = failoverRegions
            self.networkId = networkId
            self.name = name
            self.persistent = persistent
            self.snapshotExpiration = snapshotExpiration
            self.expiryNotificationLeadTime = expiryNotificationLeadTime
            self.keepLastSnapshots = keepLastSnapshots
            self.tags = tags
        }
    }
}

extension VercelContracts11.V3.Sandboxes {
    public enum Reply {}
}

extension VercelContracts11.V3.Sandboxes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var routes: [Vercel.SandboxPublicRoute]
        public var sandbox: Vercel.NamedSandbox
        public var session: Vercel.Session

        @inline(never)
        public init(routes: [Vercel.SandboxPublicRoute], sandbox: Vercel.NamedSandbox, session: Vercel.Session) {
            self.routes = routes
            self.sandbox = sandbox
            self.session = session
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var routes: [Vercel.SandboxPublicRoute]
        public var sandbox: Vercel.NamedSandbox
        public var session: Vercel.Session

        @inline(never)
        public init(routes: [Vercel.SandboxPublicRoute], sandbox: Vercel.NamedSandbox, session: Vercel.Session) {
            self.routes = routes
            self.sandbox = sandbox
            self.session = session
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.ModeValue {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString]?
        public var headers: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers]?

        public init(
            path: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString]? = nil,
            headers: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionRules: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var headers: [String: String]
        public var match: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match?

        public init(domain: String, headers: [String: String], match: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match? = nil) {
            self.domain = domain
            self.headers = headers
            self.match = match
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]?
        public var headers: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]?

        public init(
            path: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]? = nil,
            headers: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match?
        public var transform: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Transform]?
        @Named("forwardURL")
        public var forwardUrl: String?
        public var response: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Response?

        public init(
            match: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match? = nil,
            transform: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Transform]? = nil,
            forwardUrl: String? = nil,
            response: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Response? = nil
        ) {
            self.match = match
            self.transform = transform
            self.forwardUrl = forwardUrl
            self.response = response
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object]])
        case other(JSON)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow {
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

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.coder.json(value)
                case .allow(let value): try VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules]?

        public init(
            mode: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue?
        public var subnets: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.Subnets?

        public init(
            allow: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue? = nil,
            subnets: VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow.Subnets? = nil
        ) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amd64": .amd64
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amd64: "amd64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "url"]) {
                    do throws(JSON.Error) {
                        return .username(try VercelContracts11.V3.Sandboxes.Request.Create.Source.Username.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["type", "url"]) { return .object(try VercelContracts11.V3.Sandboxes.Request.Create.Source.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "snapshotId"]) { return .snapshotId(try VercelContracts11.V3.Sandboxes.Request.Create.Source.SnapshotId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .username(let value): try VercelContracts11.V3.Sandboxes.Request.Create.Source.Username.coder.json(value)
                case .object(let value): try VercelContracts11.V3.Sandboxes.Request.Create.Source.Object.coder.json(value)
                case .snapshotId(let value): try VercelContracts11.V3.Sandboxes.Request.Create.Source.SnapshotId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Username: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var username: String?
        public var password: String?
        public var depth: Int64?
        public var revision: String?

        public init(type: JSON, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, username: String? = nil, password: String? = nil, depth: Int64? = nil, revision: String? = nil) {
            self.type = type
            self.url = url
            self.username = username
            self.password = password
            self.depth = depth
            self.revision = revision
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(type: JSON, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.url = url
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotId: Hashable, Sendable, JSON.Coded {
        public var type: JSON
        @Named("snapshotId")
        public var snapshotId: String

        public init(type: JSON, snapshotId: String) {
            self.type = type
            self.snapshotId = snapshotId
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Mounts.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "snapshot": .snapshot
            case "read-write": .readWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .snapshot: "snapshot"
        case .readWrite: "read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Mounts {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case readWrite
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create.FailoverRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case mode(VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Mode)
        indirect case allow(VercelContracts11.V3.Sandboxes.Request.Create.NetworkPolicy.Allow)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var vcpus: Int64?
        public var memory: Int64?

        public init(vcpus: Int64? = nil, memory: Int64? = nil) {
            self.vcpus = vcpus
            self.memory = memory
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case username(VercelContracts11.V3.Sandboxes.Request.Create.Source.Username)
        indirect case object(VercelContracts11.V3.Sandboxes.Request.Create.Source.Object)
        indirect case snapshotId(VercelContracts11.V3.Sandboxes.Request.Create.Source.SnapshotId)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var npm: JSON?
        @Named("aiGateway")
        public var aiGateway: JSON?

        public init(npm: JSON? = nil, aiGateway: JSON? = nil) {
            self.npm = npm
            self.aiGateway = aiGateway
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mounts: Hashable, Sendable, JSON.Coded {
        public var drive: String
        public var snapshot: String?
        public var mode: VercelContracts11.V3.Sandboxes.Request.Create.Mounts.Mode?

        public init(drive: String, snapshot: String? = nil, mode: VercelContracts11.V3.Sandboxes.Request.Create.Mounts.Mode? = nil) {
            self.drive = drive
            self.snapshot = snapshot
            self.mode = mode
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    public enum FailoverRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeepLastSnapshots: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var expiration: Int64?
        @Named("deleteEvicted")
        public var deleteEvicted: Bool?

        public init(count: Int64, expiration: Int64? = nil, deleteEvicted: Bool? = nil) {
            self.count = count
            self.expiration = expiration
            self.deleteEvicted = deleteEvicted
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.ModeValue {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString]?
        public var headers: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers]?

        public init(
            path: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString]? = nil,
            headers: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionRules: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var headers: [String: String]
        public var match: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match?

        public init(domain: String, headers: [String: String], match: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match? = nil) {
            self.domain = domain
            self.headers = headers
            self.match = match
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key?
        public var value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value?

        public init(
            key: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key? = nil,
            value: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]?
        public var headers: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]?

        public init(
            path: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]? = nil,
            headers: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match?
        public var transform: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Transform]?
        @Named("forwardURL")
        public var forwardUrl: String?
        public var response: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Response?

        public init(
            match: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match? = nil,
            transform: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Transform]? = nil,
            forwardUrl: String? = nil,
            response: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Response? = nil
        ) {
            self.match = match
            self.transform = transform
            self.forwardUrl = forwardUrl
            self.response = response
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object]])
        case other(JSON)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow {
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

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.coder.json(value)
                case .allow(let value): try VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules]?

        public init(
            mode: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue?
        public var subnets: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.Subnets?

        public init(allow: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue? = nil, subnets: VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow.Subnets? = nil) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.Mounts.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "snapshot": .snapshot
            case "read-write": .readWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .snapshot: "snapshot"
        case .readWrite: "read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.Mounts {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case readWrite
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.FailoverRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.KeepLastSnapshots {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["count"]) { return .object(try VercelContracts11.V3.Sandboxes.Request.Fork.KeepLastSnapshots.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts11.V3.Sandboxes.Request.Fork.KeepLastSnapshots.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork.KeepLastSnapshots {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var expiration: Int64?
        @Named("deleteEvicted")
        public var deleteEvicted: Bool?

        public init(count: Int64, expiration: Int64? = nil, deleteEvicted: Bool? = nil) {
            self.count = count
            self.expiration = expiration
            self.deleteEvicted = deleteEvicted
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case mode(VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Mode)
        indirect case allow(VercelContracts11.V3.Sandboxes.Request.Fork.NetworkPolicy.Allow)
        case other(JSON)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var vcpus: Int64?
        public var memory: Int64?

        public init(vcpus: Int64? = nil, memory: Int64? = nil) {
            self.vcpus = vcpus
            self.memory = memory
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mounts: Hashable, Sendable, JSON.Coded {
        public var drive: String
        public var snapshot: String?
        public var mode: VercelContracts11.V3.Sandboxes.Request.Fork.Mounts.Mode?

        public init(drive: String, snapshot: String? = nil, mode: VercelContracts11.V3.Sandboxes.Request.Fork.Mounts.Mode? = nil) {
            self.drive = drive
            self.snapshot = snapshot
            self.mode = mode
        }
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork {
    public enum FailoverRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts11.V3.Sandboxes.Request.Fork {
    public enum KeepLastSnapshots: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts11.V3.Sandboxes.Request.Fork.KeepLastSnapshots.Object)
        case other(JSON)
    }
}
