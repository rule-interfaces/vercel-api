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

extension VercelContracts6.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sandboxes: Sandboxes.Interface, Sendable {
        public protocol Interface {
            var sessions: VercelContracts6.V3.Sandboxes.Sessions { get }
            func create(
                _ query: VercelContracts6.V3.Sandboxes.Request.CreateQuery,
                _ request: VercelContracts6.V3.Sandboxes.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply
            func fork(
                name: String,
                _ query: VercelContracts6.V3.Sandboxes.Request.ForkQuery,
                _ request: VercelContracts6.V3.Sandboxes.Request.Fork
            ) async throws(Vercel.Failure) -> Vercel.CreateSandboxesV2Reply
        }
    }
}

extension VercelContracts6.V3.Sandboxes: HTTP.Interface {}

extension VercelContracts6.V3.Sandboxes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sandboxes"
        HTTP.Query.form(VercelContracts6.V3.Sandboxes.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V3.Sandboxes.Request.Create.self)
    }
}

extension VercelContracts6.V3.Sandboxes.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sandboxes"
        \.name
        "fork"
        HTTP.Query.form(VercelContracts6.V3.Sandboxes.Request.ForkQuery.self)
        HTTP.Body.json(VercelContracts6.V3.Sandboxes.Request.Fork.self)
    }
}

extension VercelContracts6.V3.Sandboxes {
    public enum Request {}
}

extension VercelContracts6.V3.Sandboxes.Request {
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

extension VercelContracts6.V3.Sandboxes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("networkPolicy")
        public var networkPolicy: Vercel.NetworkPolicy?
        public var architecture: VercelContracts6.V3.Sandboxes.Request.Create.Architecture?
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
        public var region: VercelContracts6.V3.Sandboxes.Request.Create.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts6.V3.Sandboxes.Request.Create.FailoverRegions]?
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
            architecture: VercelContracts6.V3.Sandboxes.Request.Create.Architecture? = nil,
            resources: Vercel.Resources2? = nil,
            source: Vercel.Source4? = nil,
            credentials: Vercel.Credentials? = nil,
            projectId: String? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: Vercel.Mounts]? = nil,
            region: VercelContracts6.V3.Sandboxes.Request.Create.Region? = nil,
            failoverRegions: [VercelContracts6.V3.Sandboxes.Request.Create.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: Vercel.KeepLastSnapshots? = nil,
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

extension VercelContracts6.V3.Sandboxes.Request {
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

extension VercelContracts6.V3.Sandboxes.Request {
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
        public var region: VercelContracts6.V3.Sandboxes.Request.Fork.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts6.V3.Sandboxes.Request.Fork.FailoverRegions]?
        @Named("networkId")
        public var networkId: String?
        public var name: String?
        public var persistent: Bool?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Int64?
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Int64?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: Vercel.KeepLastSnapshots2?
        public var tags: [String: String]?

        public init(
            networkPolicy: Vercel.NetworkPolicy? = nil,
            resources: Vercel.Resources2? = nil,
            ports: [Int64]? = nil,
            image: String? = nil,
            timeout: Int64? = nil,
            env: [String: String]? = nil,
            mounts: [String: Vercel.Mounts]? = nil,
            region: VercelContracts6.V3.Sandboxes.Request.Fork.Region? = nil,
            failoverRegions: [VercelContracts6.V3.Sandboxes.Request.Fork.FailoverRegions]? = nil,
            networkId: String? = nil,
            name: String? = nil,
            persistent: Bool? = nil,
            snapshotExpiration: Int64? = nil,
            expiryNotificationLeadTime: Int64? = nil,
            keepLastSnapshots: Vercel.KeepLastSnapshots2? = nil,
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

extension VercelContracts6.V3.Sandboxes.Request.Create.Architecture {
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

extension VercelContracts6.V3.Sandboxes.Request.Create.Region {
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

extension VercelContracts6.V3.Sandboxes.Request.Create.FailoverRegions {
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

extension VercelContracts6.V3.Sandboxes.Request.Create {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension VercelContracts6.V3.Sandboxes.Request.Create {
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

extension VercelContracts6.V3.Sandboxes.Request.Create {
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

extension VercelContracts6.V3.Sandboxes.Request.Fork.Region {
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

extension VercelContracts6.V3.Sandboxes.Request.Fork.FailoverRegions {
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

extension VercelContracts6.V3.Sandboxes.Request.Fork {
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

extension VercelContracts6.V3.Sandboxes.Request.Fork {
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
