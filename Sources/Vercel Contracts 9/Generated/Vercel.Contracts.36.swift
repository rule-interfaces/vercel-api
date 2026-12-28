public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension VercelContracts9.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var drives: VercelContracts9.V2.Sandboxes.Drives { get }
            var snapshots: VercelContracts9.V2.Sandboxes.Snapshots { get }
            var sessions: VercelContracts9.V2.Sandboxes.Sessions { get }
            func list(_ query: VercelContracts9.V2.Sandboxes.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.List
            func create(
                _ query: VercelContracts9.V2.Sandboxes.Request.CreateQuery,
                _ request: VercelContracts9.V2.Sandboxes.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.Create
            func get(name: String, _ query: VercelContracts9.V2.Sandboxes.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.Get
            func update(
                name: String,
                _ query: VercelContracts9.V2.Sandboxes.Request.UpdateQuery,
                _ request: VercelContracts9.V2.Sandboxes.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.Update
            func delete(name: String, _ query: VercelContracts9.V2.Sandboxes.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.Delete
            func fork(
                name: String,
                _ query: VercelContracts9.V2.Sandboxes.Request.ForkQuery,
                _ request: VercelContracts9.V2.Sandboxes.Request.Fork
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Reply.Fork
        }
    }
}

extension VercelContracts9.V2.Sandboxes: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Request.Create.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/sandboxes/drives", "v2/sandboxes/sessions", "v2/sandboxes/snapshots")
        "v2/sandboxes"
        \.name
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Request.GetQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/sandboxes"
        \.name
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Request.Update.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/sandboxes"
        \.name
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Request.DeleteQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v2/sandboxes/drives/{}")
        "v2/sandboxes"
        \.name
        "fork"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Request.ForkQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Request.Fork.self)
    }
}

extension VercelContracts9.V2.Sandboxes {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var project: String?
        public var limit: Double?
        @Named("sortBy")
        public var sortBy: VercelContracts9.V2.Sandboxes.Request.ListQuery.SortBy?
        @Named("namePrefix")
        public var namePrefix: String?
        public var cursor: String?
        @Named("sortOrder")
        public var sortOrder: VercelContracts9.V2.Sandboxes.Request.ListQuery.SortOrder?
        public var status: VercelContracts9.V2.Sandboxes.Request.ListQuery.Status?
        public var tags: VercelContracts9.V2.Sandboxes.Request.ListQuery.Tags?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            project: String? = nil,
            limit: Double? = nil,
            sortBy: VercelContracts9.V2.Sandboxes.Request.ListQuery.SortBy? = nil,
            namePrefix: String? = nil,
            cursor: String? = nil,
            sortOrder: VercelContracts9.V2.Sandboxes.Request.ListQuery.SortOrder? = nil,
            status: VercelContracts9.V2.Sandboxes.Request.ListQuery.Status? = nil,
            tags: VercelContracts9.V2.Sandboxes.Request.ListQuery.Tags? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.project = project
            self.limit = limit
            self.sortBy = sortBy
            self.namePrefix = namePrefix
            self.cursor = cursor
            self.sortOrder = sortOrder
            self.status = status
            self.tags = tags
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request {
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

extension VercelContracts9.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("networkPolicy")
        public var networkPolicy: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy?
        public var runtime: VercelContracts9.V2.Sandboxes.Request.Create.Runtime?
        public var architecture: VercelContracts9.V2.Sandboxes.Request.Create.Architecture?
        public var resources: VercelContracts9.V2.Sandboxes.Request.Create.Resources?
        public var source: VercelContracts9.V2.Sandboxes.Request.Create.Source?
        public var credentials: VercelContracts9.V2.Sandboxes.Request.Create.Credentials?
        @Named("projectId")
        public var projectId: String?
        public var ports: [Int64]?
        public var image: String?
        public var timeout: Int64?
        public var env: [String: String]?
        public var mounts: [String: VercelContracts9.V2.Sandboxes.Request.Create.Mounts]?
        public var region: VercelContracts9.V2.Sandboxes.Request.Create.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts9.V2.Sandboxes.Request.Create.FailoverRegions]?
        @Named("networkId")
        public var networkId: String?
        public var name: String?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: VercelContracts9.V2.Sandboxes.Request.Create.KeepLastSnapshots?
        public var tags: [String: String]?

        public init(
            networkPolicy: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy? = nil,
            runtime: VercelContracts9.V2.Sandboxes.Request.Create.Runtime? = nil,
            architecture: VercelContracts9.V2.Sandboxes.Request.Create.Architecture? = nil,
            resources: VercelContracts9.V2.Sandboxes.Request.Create.Resources? = nil,
            source: VercelContracts9.V2.Sandboxes.Request.Create.Source? = nil,
            credentials: VercelContracts9.V2.Sandboxes.Request.Create.Credentials? = nil,
            projectId: String? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: VercelContracts9.V2.Sandboxes.Request.Create.Mounts]? = nil,
            region: VercelContracts9.V2.Sandboxes.Request.Create.Region? = nil,
            failoverRegions: [VercelContracts9.V2.Sandboxes.Request.Create.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: VercelContracts9.V2.Sandboxes.Request.Create.KeepLastSnapshots? = nil,
            tags: [String: String]? = nil
        ) {
            self.networkPolicy = networkPolicy
            self.runtime = runtime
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

extension VercelContracts9.V2.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var resume: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, resume: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.resume = resume
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var resume: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, resume: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.resume = resume
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var resources: VercelContracts9.V2.Sandboxes.Request.Update.Resources?
        public var runtime: VercelContracts9.V2.Sandboxes.Request.Update.Runtime?
        public var timeout: Int64?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: VercelContracts9.V2.Sandboxes.Request.Update.KeepLastSnapshots?
        @Named("networkPolicy")
        public var networkPolicy: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy?
        public var region: VercelContracts9.V2.Sandboxes.Request.Update.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts9.V2.Sandboxes.Request.Update.FailoverRegions]?
        public var mounts: [String: VercelContracts9.V2.Sandboxes.Request.Update.Mounts]?
        @Named("networkId")
        public var networkId: VercelContracts9.V2.Sandboxes.Request.Update.NetworkId?
        public var env: [String: String]?
        public var ports: [Int64]?
        @Named("currentSnapshotId")
        public var currentSnapshotId: String?
        public var tags: [String: String]?

        public init(
            resources: VercelContracts9.V2.Sandboxes.Request.Update.Resources? = nil,
            runtime: VercelContracts9.V2.Sandboxes.Request.Update.Runtime? = nil,
            timeout: Int64? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: VercelContracts9.V2.Sandboxes.Request.Update.KeepLastSnapshots? = nil,
            networkPolicy: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy? = nil,
            region: VercelContracts9.V2.Sandboxes.Request.Update.Region? = nil,
            failoverRegions: [VercelContracts9.V2.Sandboxes.Request.Update.FailoverRegions]? = nil,
            mounts: [String: VercelContracts9.V2.Sandboxes.Request.Update.Mounts]? = nil,
            networkId: VercelContracts9.V2.Sandboxes.Request.Update.NetworkId? = nil,
            env: [String: String]? = nil,
            ports: [Int64]? = nil,
            currentSnapshotId: String? = nil,
            tags: [String: String]? = nil
        ) {
            self.resources = resources
            self.runtime = runtime
            self.timeout = timeout
            self.persistent = persistent
            self.snapshotExpiration = snapshotExpiration
            self.expiryNotificationLeadTime = expiryNotificationLeadTime
            self.keepLastSnapshots = keepLastSnapshots
            self.networkPolicy = networkPolicy
            self.region = region
            self.failoverRegions = failoverRegions
            self.mounts = mounts
            self.networkId = networkId
            self.env = env
            self.ports = ports
            self.currentSnapshotId = currentSnapshotId
            self.tags = tags
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("deleteOrphanSnapshots")
        public var deleteOrphanSnapshots: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, deleteOrphanSnapshots: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.deleteOrphanSnapshots = deleteOrphanSnapshots
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request {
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

extension VercelContracts9.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        @Named("networkPolicy")
        public var networkPolicy: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy?
        public var resources: VercelContracts9.V2.Sandboxes.Request.Fork.Resources?
        public var ports: [Int64]?
        public var image: String?
        public var timeout: Int64?
        public var env: [String: String]?
        public var mounts: [String: VercelContracts9.V2.Sandboxes.Request.Fork.Mounts]?
        public var region: VercelContracts9.V2.Sandboxes.Request.Fork.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts9.V2.Sandboxes.Request.Fork.FailoverRegions]?
        @Named("networkId")
        public var networkId: String?
        public var name: String?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: VercelContracts9.V2.Sandboxes.Request.Fork.KeepLastSnapshots?
        public var tags: [String: String]?

        public init(
            networkPolicy: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy? = nil,
            resources: VercelContracts9.V2.Sandboxes.Request.Fork.Resources? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: VercelContracts9.V2.Sandboxes.Request.Fork.Mounts]? = nil,
            region: VercelContracts9.V2.Sandboxes.Request.Fork.Region? = nil,
            failoverRegions: [VercelContracts9.V2.Sandboxes.Request.Fork.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: VercelContracts9.V2.Sandboxes.Request.Fork.KeepLastSnapshots? = nil,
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

extension VercelContracts9.V2.Sandboxes {
    public enum Reply {}
}

extension VercelContracts9.V2.Sandboxes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts9.V2.Sandboxes.Reply.List.Pagination
        public var sandboxes: [Vercel.NamedSandbox]

        public init(pagination: VercelContracts9.V2.Sandboxes.Reply.List.Pagination, sandboxes: [Vercel.NamedSandbox]) {
            self.pagination = pagination
            self.sandboxes = sandboxes
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Reply {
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

extension VercelContracts9.V2.Sandboxes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var resumed: Bool
        public var routes: [Vercel.SandboxPublicRoute]
        public var sandbox: Vercel.NamedSandbox
        public var session: Vercel.Session

        @inline(never)
        public init(resumed: Bool, routes: [Vercel.SandboxPublicRoute], sandbox: Vercel.NamedSandbox, session: Vercel.Session) {
            self.resumed = resumed
            self.routes = routes
            self.sandbox = sandbox
            self.session = session
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts9.V2.Sandboxes.Reply.Update.Object)
        indirect case resumed(VercelContracts9.V2.Sandboxes.Reply.Update.Resumed)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var sandbox: Vercel.NamedSandbox

        public init(sandbox: Vercel.NamedSandbox) {
            self.sandbox = sandbox
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Reply {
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

extension VercelContracts9.V2.Sandboxes.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Request.ListQuery.Tags {
    public static var fields: Vercel.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Vercel.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Vercel.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt
        case name
        case statusUpdatedAt
        case currentSnapshotId
    }
}

extension VercelContracts9.V2.Sandboxes.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts9.V2.Sandboxes.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case running
        case stopping
        case stopped
    }
}

extension VercelContracts9.V2.Sandboxes.Request.ListQuery {
    public indirect enum Tags: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension VercelContracts9.V2.Sandboxes.Reply.List {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.ModeValue {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionRules: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var headers: [String: String]
        public var match: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match?

        public init(domain: String, headers: [String: String], match: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules.Match? = nil) {
            self.domain = domain
            self.headers = headers
            self.match = match
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match?
        public var transform: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Transform]?
        @Named("forwardURL")
        public var forwardUrl: String?
        public var response: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Response?

        public init(
            match: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Match? = nil,
            transform: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Transform]? = nil,
            forwardUrl: String? = nil,
            response: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object.Response? = nil
        ) {
            self.match = match
            self.transform = transform
            self.forwardUrl = forwardUrl
            self.response = response
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue.Object]])
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.coder.json(value)
                case .allow(let value): try VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules]?

        public init(
            mode: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue?
        public var subnets: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.Subnets?

        public init(
            allow: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.AllowValue? = nil,
            subnets: VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow.Subnets? = nil
        ) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.Runtime {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "node22": .node22
            case "node24": .node24
            case "node26": .node26
            case "python3.13": .python313
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .node22: "node22"
        case .node24: "node24"
        case .node26: "node26"
        case .python313: "python3.13"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.Architecture {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "url"]) {
                    do throws(JSON.Error) {
                        return .username(try VercelContracts9.V2.Sandboxes.Request.Create.Source.Username.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["type", "url"]) { return .object(try VercelContracts9.V2.Sandboxes.Request.Create.Source.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "snapshotId"]) { return .snapshotId(try VercelContracts9.V2.Sandboxes.Request.Create.Source.SnapshotId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .username(let value): try VercelContracts9.V2.Sandboxes.Request.Create.Source.Username.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Sandboxes.Request.Create.Source.Object.coder.json(value)
                case .snapshotId(let value): try VercelContracts9.V2.Sandboxes.Request.Create.Source.SnapshotId.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.Source {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.Source {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.Source {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.Mounts.Mode {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.Mounts {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case readWrite
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create.Region {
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

extension VercelContracts9.V2.Sandboxes.Request.Create.FailoverRegions {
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

extension VercelContracts9.V2.Sandboxes.Request.Create {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case mode(VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Mode)
        indirect case allow(VercelContracts9.V2.Sandboxes.Request.Create.NetworkPolicy.Allow)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create {
    public enum Runtime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case node22
        case node24
        case node26
        case python313
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create {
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

extension VercelContracts9.V2.Sandboxes.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case username(VercelContracts9.V2.Sandboxes.Request.Create.Source.Username)
        indirect case object(VercelContracts9.V2.Sandboxes.Request.Create.Source.Object)
        indirect case snapshotId(VercelContracts9.V2.Sandboxes.Request.Create.Source.SnapshotId)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create {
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

extension VercelContracts9.V2.Sandboxes.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mounts: Hashable, Sendable, JSON.Coded {
        public var drive: String
        public var snapshot: String?
        public var mode: VercelContracts9.V2.Sandboxes.Request.Create.Mounts.Mode?

        public init(drive: String, snapshot: String? = nil, mode: VercelContracts9.V2.Sandboxes.Request.Create.Mounts.Mode? = nil) {
            self.drive = drive
            self.snapshot = snapshot
            self.mode = mode
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Create {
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

extension VercelContracts9.V2.Sandboxes.Request.Create {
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

extension VercelContracts9.V2.Sandboxes.Request.Create {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.Runtime {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "node22": .node22
            case "node24": .node24
            case "node26": .node26
            case "python3.13": .python313
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .node22: "node22"
        case .node24: "node24"
        case .node26: "node26"
        case .python313: "python3.13"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.KeepLastSnapshots {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["count"]) { return .object(try VercelContracts9.V2.Sandboxes.Request.Update.KeepLastSnapshots.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts9.V2.Sandboxes.Request.Update.KeepLastSnapshots.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.KeepLastSnapshots {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.ModeValue {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionRules: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var headers: [String: String]
        public var match: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match?

        public init(domain: String, headers: [String: String], match: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules.Match? = nil) {
            self.domain = domain
            self.headers = headers
            self.match = match
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match?
        public var transform: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Transform]?
        @Named("forwardURL")
        public var forwardUrl: String?
        public var response: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Response?

        public init(
            match: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Match? = nil,
            transform: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Transform]? = nil,
            forwardUrl: String? = nil,
            response: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object.Response? = nil
        ) {
            self.match = match
            self.transform = transform
            self.forwardUrl = forwardUrl
            self.response = response
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue.Object]])
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.coder.json(value)
                case .allow(let value): try VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules]?

        public init(
            mode: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue?
        public var subnets: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.Subnets?

        public init(
            allow: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.AllowValue? = nil,
            subnets: VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow.Subnets? = nil
        ) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.Region {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.FailoverRegions {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.Mounts.Mode {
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

extension VercelContracts9.V2.Sandboxes.Request.Update.Mounts {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case readWrite
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update.NetworkId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update {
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

extension VercelContracts9.V2.Sandboxes.Request.Update {
    public enum Runtime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case node22
        case node24
        case node26
        case python313
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update {
    public enum KeepLastSnapshots: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts9.V2.Sandboxes.Request.Update.KeepLastSnapshots.Object)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case mode(VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Mode)
        indirect case allow(VercelContracts9.V2.Sandboxes.Request.Update.NetworkPolicy.Allow)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update {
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

extension VercelContracts9.V2.Sandboxes.Request.Update {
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

extension VercelContracts9.V2.Sandboxes.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mounts: Hashable, Sendable, JSON.Coded {
        public var drive: String
        public var snapshot: String?
        public var mode: VercelContracts9.V2.Sandboxes.Request.Update.Mounts.Mode?

        public init(drive: String, snapshot: String? = nil, mode: VercelContracts9.V2.Sandboxes.Request.Update.Mounts.Mode? = nil) {
            self.drive = drive
            self.snapshot = snapshot
            self.mode = mode
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Update {
    public enum NetworkId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Reply.Update {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["resumed", "routes", "sandbox", "session"]) { return .resumed(try VercelContracts9.V2.Sandboxes.Reply.Update.Resumed.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["routes", "sandbox"]) { return .object(try VercelContracts9.V2.Sandboxes.Reply.Update.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts9.V2.Sandboxes.Reply.Update.Object.coder.json(value)
                case .resumed(let value): try VercelContracts9.V2.Sandboxes.Reply.Update.Resumed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var routes: [Vercel.SandboxPublicRoute]
        public var sandbox: Vercel.NamedSandbox

        public init(routes: [Vercel.SandboxPublicRoute], sandbox: Vercel.NamedSandbox) {
            self.routes = routes
            self.sandbox = sandbox
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resumed: Hashable, Sendable, JSON.Coded {
        public var resumed: Bool
        public var routes: [Vercel.SandboxPublicRoute]
        public var sandbox: Vercel.NamedSandbox
        public var session: Vercel.Session

        @inline(never)
        public init(resumed: Bool, routes: [Vercel.SandboxPublicRoute], sandbox: Vercel.NamedSandbox, session: Vercel.Session) {
            self.resumed = resumed
            self.routes = routes
            self.sandbox = sandbox
            self.session = session
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.ModeValue {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode {
    public enum ModeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case denyAll
        case custom
        case defaultAllow
        case defaultDeny
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionRules: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var headers: [String: String]
        public var match: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match?

        public init(domain: String, headers: [String: String], match: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules.Match? = nil) {
            self.domain = domain
            self.headers = headers
            self.match = match
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryString: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key?
        public var value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value?

        public init(
            key: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Key? = nil,
            value: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers.Value? = nil
        ) {
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var path: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Path?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]?
        public var headers: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]?

        public init(
            path: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Path? = nil,
            method: [String]? = nil,
            queryString: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.QueryString]? = nil,
            headers: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match.Headers]? = nil
        ) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(JSON.Array(VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var match: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match?
        public var transform: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Transform]?
        @Named("forwardURL")
        public var forwardUrl: String?
        public var response: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Response?

        public init(
            match: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Match? = nil,
            transform: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Transform]? = nil,
            forwardUrl: String? = nil,
            response: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object.Response? = nil
        ) {
            self.match = match
            self.transform = transform
            self.forwardUrl = forwardUrl
            self.response = response
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow {
    public enum AllowValue: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue.Object]])
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["mode"]) { return .mode(try VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.coder.parse(json: json)) }
                if json.isObject { return .allow(try VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mode(let value): try VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.coder.json(value)
                case .allow(let value): try VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mode: Hashable, Sendable, JSON.Coded {
        public var mode: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.ModeValue
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("injectionRules")
        public var injectionRules: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules]?

        public init(
            mode: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.ModeValue,
            allowedDomains: [String]? = nil,
            allowedCidrs: [String]? = nil,
            deniedCidrs: [String]? = nil,
            injectionRules: [VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode.InjectionRules]? = nil
        ) {
            self.mode = mode
            self.allowedDomains = allowedDomains
            self.allowedCidrs = allowedCidrs
            self.deniedCidrs = deniedCidrs
            self.injectionRules = injectionRules
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var allow: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue?
        public var subnets: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.Subnets?

        public init(allow: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.AllowValue? = nil, subnets: VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow.Subnets? = nil) {
            self.allow = allow
            self.subnets = subnets
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.Mounts.Mode {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.Mounts {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case snapshot
        case readWrite
        case other(String)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork.Region {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork.FailoverRegions {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case mode(VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Mode)
        indirect case allow(VercelContracts9.V2.Sandboxes.Request.Fork.NetworkPolicy.Allow)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mounts: Hashable, Sendable, JSON.Coded {
        public var drive: String
        public var snapshot: String?
        public var mode: VercelContracts9.V2.Sandboxes.Request.Fork.Mounts.Mode?

        public init(drive: String, snapshot: String? = nil, mode: VercelContracts9.V2.Sandboxes.Request.Fork.Mounts.Mode? = nil) {
            self.drive = drive
            self.snapshot = snapshot
            self.mode = mode
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Request.Fork {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork {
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

extension VercelContracts9.V2.Sandboxes.Request.Fork {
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
