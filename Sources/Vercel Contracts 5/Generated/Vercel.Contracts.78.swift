import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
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
public import Vercel_Types_4

extension VercelContracts5.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var drives: VercelContracts5.V2.Sandboxes.Drives { get }
            var snapshots: VercelContracts5.V2.Sandboxes.Snapshots { get }
            var sessions: VercelContracts5.V2.Sandboxes.Sessions { get }
            func list(_ query: VercelContracts5.V2.Sandboxes.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.List
            func create(
                _ query: VercelContracts5.V2.Sandboxes.Request.CreateQuery,
                _ request: VercelContracts5.V2.Sandboxes.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply
            func get(name: String, _ query: VercelContracts5.V2.Sandboxes.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Get
            func update(
                name: String,
                _ query: VercelContracts5.V2.Sandboxes.Request.UpdateQuery,
                _ request: VercelContracts5.V2.Sandboxes.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Update
            func delete(name: String, _ query: VercelContracts5.V2.Sandboxes.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Reply.Delete
            func fork(
                name: String,
                _ query: VercelContracts5.V2.Sandboxes.Request.ForkQuery,
                _ request: VercelContracts5.V2.Sandboxes.Request.Fork
            ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply
        }
    }
}

extension VercelContracts5.V2.Sandboxes: HTTP.Interface {}

extension VercelContracts5.V2.Sandboxes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Sandboxes.Request.Create.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/sandboxes/drives", "v2/sandboxes/sessions", "v2/sandboxes/snapshots")
        "v2/sandboxes"
        \.name
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/sandboxes"
        \.name
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Sandboxes.Request.Update.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/sandboxes"
        \.name
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v2/sandboxes/drives/{}")
        "v2/sandboxes"
        \.name
        "fork"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Request.ForkQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Sandboxes.Request.Fork.self)
    }
}

extension VercelContracts5.V2.Sandboxes {
    public enum Request {}
}

extension VercelContracts5.V2.Sandboxes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var project: String?
        public var limit: Double?
        @Named("sortBy")
        public var sortBy: VercelContracts5.V2.Sandboxes.Request.ListQuery.SortBy?
        @Named("namePrefix")
        public var namePrefix: String?
        public var cursor: String?
        @Named("sortOrder")
        public var sortOrder: VercelContracts5.V2.Sandboxes.Request.ListQuery.SortOrder?
        public var status: VercelContracts5.V2.Sandboxes.Request.ListQuery.Status?
        public var tags: VercelContracts5.V2.Sandboxes.Request.ListQuery.Tags?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            project: String? = nil,
            limit: Double? = nil,
            sortBy: VercelContracts5.V2.Sandboxes.Request.ListQuery.SortBy? = nil,
            namePrefix: String? = nil,
            cursor: String? = nil,
            sortOrder: VercelContracts5.V2.Sandboxes.Request.ListQuery.SortOrder? = nil,
            status: VercelContracts5.V2.Sandboxes.Request.ListQuery.Status? = nil,
            tags: VercelContracts5.V2.Sandboxes.Request.ListQuery.Tags? = nil,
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

extension VercelContracts5.V2.Sandboxes.Request {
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

extension VercelContracts5.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("networkPolicy")
        public var networkPolicy: Vercel.NetworkPolicy?
        public var runtime: VercelContracts5.V2.Sandboxes.Request.Create.Runtime?
        public var architecture: VercelContracts5.V2.Sandboxes.Request.Create.Architecture?
        public var resources: Vercel.Resources2?
        public var source: Vercel.Source4?
        public var credentials: Vercel.Credentials?
        @Named("projectId")
        public var projectId: String?
        public var ports: [Int64]?
        public var image: String?
        public var timeout: Int64?
        public var env: [String: String]?
        public var mounts: [String: Vercel.Mounts]?
        public var region: VercelContracts5.V2.Sandboxes.Request.Create.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Create.FailoverRegions]?
        @Named("networkId")
        public var networkId: String?
        public var name: String?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: Vercel.KeepLastSnapshots?
        public var tags: [String: String]?

        public init(
            networkPolicy: Vercel.NetworkPolicy? = nil,
            runtime: VercelContracts5.V2.Sandboxes.Request.Create.Runtime? = nil,
            architecture: VercelContracts5.V2.Sandboxes.Request.Create.Architecture? = nil,
            resources: Vercel.Resources2? = nil,
            source: Vercel.Source4? = nil,
            credentials: Vercel.Credentials? = nil,
            projectId: String? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: Vercel.Mounts]? = nil,
            region: VercelContracts5.V2.Sandboxes.Request.Create.Region? = nil,
            failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Create.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: Vercel.KeepLastSnapshots? = nil,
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

extension VercelContracts5.V2.Sandboxes.Request {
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

extension VercelContracts5.V2.Sandboxes.Request {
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

extension VercelContracts5.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var resources: VercelContracts5.V2.Sandboxes.Request.Update.Resources?
        public var runtime: VercelContracts5.V2.Sandboxes.Request.Update.Runtime?
        public var timeout: Int64?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: Vercel.KeepLastSnapshots2?
        @Named("networkPolicy")
        public var networkPolicy: Vercel.NetworkPolicy?
        public var region: VercelContracts5.V2.Sandboxes.Request.Update.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Update.FailoverRegions]?
        public var mounts: [String: Vercel.Mounts]?
        @Named("networkId")
        public var networkId: VercelContracts5.V2.Sandboxes.Request.Update.NetworkId?
        public var env: [String: String]?
        public var ports: [Int64]?
        @Named("currentSnapshotId")
        public var currentSnapshotId: String?
        public var tags: [String: String]?

        public init(
            resources: VercelContracts5.V2.Sandboxes.Request.Update.Resources? = nil,
            runtime: VercelContracts5.V2.Sandboxes.Request.Update.Runtime? = nil,
            timeout: Int64? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: Vercel.KeepLastSnapshots2? = nil,
            networkPolicy: Vercel.NetworkPolicy? = nil,
            region: VercelContracts5.V2.Sandboxes.Request.Update.Region? = nil,
            failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Update.FailoverRegions]? = nil,
            mounts: [String: Vercel.Mounts]? = nil,
            networkId: VercelContracts5.V2.Sandboxes.Request.Update.NetworkId? = nil,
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

extension VercelContracts5.V2.Sandboxes.Request {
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

extension VercelContracts5.V2.Sandboxes.Request {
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

extension VercelContracts5.V2.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        @Named("networkPolicy")
        public var networkPolicy: Vercel.NetworkPolicy?
        public var resources: Vercel.Resources2?
        public var ports: [Int64]?
        public var image: String?
        public var timeout: Int64?
        public var env: [String: String]?
        public var mounts: [String: Vercel.Mounts]?
        public var region: VercelContracts5.V2.Sandboxes.Request.Fork.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Fork.FailoverRegions]?
        @Named("networkId")
        public var networkId: String?
        public var name: String?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: Vercel.KeepLastSnapshots?
        public var tags: [String: String]?

        public init(
            networkPolicy: Vercel.NetworkPolicy? = nil,
            resources: Vercel.Resources2? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: Vercel.Mounts]? = nil,
            region: VercelContracts5.V2.Sandboxes.Request.Fork.Region? = nil,
            failoverRegions: [VercelContracts5.V2.Sandboxes.Request.Fork.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: Vercel.KeepLastSnapshots? = nil,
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

extension VercelContracts5.V2.Sandboxes {
    public enum Reply {}
}

extension VercelContracts5.V2.Sandboxes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination2
        public var sandboxes: [Vercel.NamedSandbox]

        public init(pagination: Vercel.Pagination2, sandboxes: [Vercel.NamedSandbox]) {
            self.pagination = pagination
            self.sandboxes = sandboxes
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Reply {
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

extension VercelContracts5.V2.Sandboxes.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V2.Sandboxes.Reply.Update.Object)
        indirect case resumed(VercelContracts5.V2.Sandboxes.Reply.Update.Resumed)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Sandboxes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var sandbox: Vercel.NamedSandbox

        public init(sandbox: Vercel.NamedSandbox) {
            self.sandbox = sandbox
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Sandboxes.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Sandboxes.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Sandboxes.Request.ListQuery.Tags {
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

extension VercelContracts5.V2.Sandboxes.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt
        case name
        case statusUpdatedAt
        case currentSnapshotId
    }
}

extension VercelContracts5.V2.Sandboxes.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts5.V2.Sandboxes.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case running
        case stopping
        case stopped
    }
}

extension VercelContracts5.V2.Sandboxes.Request.ListQuery {
    public indirect enum Tags: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension VercelContracts5.V2.Sandboxes.Request.Create.Runtime {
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

extension VercelContracts5.V2.Sandboxes.Request.Create.Architecture {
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

extension VercelContracts5.V2.Sandboxes.Request.Create.Region {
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

extension VercelContracts5.V2.Sandboxes.Request.Create.FailoverRegions {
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

extension VercelContracts5.V2.Sandboxes.Request.Create {
    public enum Runtime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case node22
        case node24
        case node26
        case python313
        case other(String)
    }
}

extension VercelContracts5.V2.Sandboxes.Request.Create {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension VercelContracts5.V2.Sandboxes.Request.Create {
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

extension VercelContracts5.V2.Sandboxes.Request.Create {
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

extension VercelContracts5.V2.Sandboxes.Request.Update.Runtime {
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

extension VercelContracts5.V2.Sandboxes.Request.Update.Region {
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

extension VercelContracts5.V2.Sandboxes.Request.Update.FailoverRegions {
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

extension VercelContracts5.V2.Sandboxes.Request.Update.NetworkId {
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

extension VercelContracts5.V2.Sandboxes.Request.Update {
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

extension VercelContracts5.V2.Sandboxes.Request.Update {
    public enum Runtime: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case node22
        case node24
        case node26
        case python313
        case other(String)
    }
}

extension VercelContracts5.V2.Sandboxes.Request.Update {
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

extension VercelContracts5.V2.Sandboxes.Request.Update {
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

extension VercelContracts5.V2.Sandboxes.Request.Update {
    public enum NetworkId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Sandboxes.Reply.Update {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["resumed", "routes", "sandbox", "session"]) { return .resumed(try VercelContracts5.V2.Sandboxes.Reply.Update.Resumed.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["routes", "sandbox"]) { return .object(try VercelContracts5.V2.Sandboxes.Reply.Update.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V2.Sandboxes.Reply.Update.Object.coder.json(value)
                case .resumed(let value): try VercelContracts5.V2.Sandboxes.Reply.Update.Resumed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Sandboxes.Reply.Update {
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

extension VercelContracts5.V2.Sandboxes.Reply.Update {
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

extension VercelContracts5.V2.Sandboxes.Request.Fork.Region {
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

extension VercelContracts5.V2.Sandboxes.Request.Fork.FailoverRegions {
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

extension VercelContracts5.V2.Sandboxes.Request.Fork {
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

extension VercelContracts5.V2.Sandboxes.Request.Fork {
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
