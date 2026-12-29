import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamedSandbox: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("currentSessionId")
        public var currentSessionId: String
        @Named("expiryNotificationLeadTime")
        public var expiryNotificationLeadTime: Double
        public var name: String
        public var persistent: Bool
        public var status: Vercel.NamedSandbox.Status
        @Named("statusUpdatedAt")
        public var statusUpdatedAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var architecture: Vercel.NamedSandbox.Architecture?
        public var credentials: Vercel.NamedSandbox.Credentials?
        @Named("currentSnapshotId")
        public var currentSnapshotId: String?
        public var cwd: String?
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("failoverRegions")
        public var failoverRegions: [Vercel.NamedSandbox.FailoverRegions]?
        public var image: String?
        @Named("keepLastSnapshots")
        public var keepLastSnapshots: Vercel.NamedSandbox.KeepLastSnapshots?
        public var memory: Double?
        public var mounts: [String: Vercel.NamedSandbox.Mounts]?
        @Named("networkId")
        public var networkId: String?
        @Named("networkPolicy")
        public var networkPolicy: Vercel.NamedSandbox.NetworkPolicy?
        public var region: String?
        public var runtime: String?
        @Named("snapshotExpiration")
        public var snapshotExpiration: Double?
        public var tags: [String: String]?
        public var timeout: Double?
        @Named("totalActiveCpuDurationMs")
        public var totalActiveCpuDurationMs: Double?
        @Named("totalDurationMs")
        public var totalDurationMs: Double?
        @Named("totalEgressBytes")
        public var totalEgressBytes: Double?
        @Named("totalIngressBytes")
        public var totalIngressBytes: Double?
        public var vcpus: Double?
        @Named("workloadType")
        public var workloadType: Vercel.NamedSandbox.WorkloadType?

        public init(
            createdAt: Double,
            currentSessionId: String,
            expiryNotificationLeadTime: Double,
            name: String,
            persistent: Bool,
            status: Vercel.NamedSandbox.Status,
            statusUpdatedAt: Double,
            updatedAt: Double,
            architecture: Vercel.NamedSandbox.Architecture? = nil,
            credentials: Vercel.NamedSandbox.Credentials? = nil,
            currentSnapshotId: String? = nil,
            cwd: String? = nil,
            expiresAt: Double? = nil,
            failoverRegions: [Vercel.NamedSandbox.FailoverRegions]? = nil,
            image: String? = nil,
            keepLastSnapshots: Vercel.NamedSandbox.KeepLastSnapshots? = nil,
            memory: Double? = nil,
            mounts: [String: Vercel.NamedSandbox.Mounts]? = nil,
            networkId: String? = nil,
            networkPolicy: Vercel.NamedSandbox.NetworkPolicy? = nil,
            region: String? = nil,
            runtime: String? = nil,
            snapshotExpiration: Double? = nil,
            tags: [String: String]? = nil,
            timeout: Double? = nil,
            totalActiveCpuDurationMs: Double? = nil,
            totalDurationMs: Double? = nil,
            totalEgressBytes: Double? = nil,
            totalIngressBytes: Double? = nil,
            vcpus: Double? = nil,
            workloadType: Vercel.NamedSandbox.WorkloadType? = nil
        ) {
            self.createdAt = createdAt
            self.currentSessionId = currentSessionId
            self.expiryNotificationLeadTime = expiryNotificationLeadTime
            self.name = name
            self.persistent = persistent
            self.status = status
            self.statusUpdatedAt = statusUpdatedAt
            self.updatedAt = updatedAt
            self.architecture = architecture
            self.credentials = credentials
            self.currentSnapshotId = currentSnapshotId
            self.cwd = cwd
            self.expiresAt = expiresAt
            self.failoverRegions = failoverRegions
            self.image = image
            self.keepLastSnapshots = keepLastSnapshots
            self.memory = memory
            self.mounts = mounts
            self.networkId = networkId
            self.networkPolicy = networkPolicy
            self.region = region
            self.runtime = runtime
            self.snapshotExpiration = snapshotExpiration
            self.tags = tags
            self.timeout = timeout
            self.totalActiveCpuDurationMs = totalActiveCpuDurationMs
            self.totalDurationMs = totalDurationMs
            self.totalEgressBytes = totalEgressBytes
            self.totalIngressBytes = totalIngressBytes
            self.vcpus = vcpus
            self.workloadType = workloadType
        }
    }
}

extension Vercel.NamedSandbox.Architecture {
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

extension Vercel.NamedSandbox.FailoverRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arn1": .arn1
            case "bom1": .bom1
            case "cdg1": .cdg1
            case "cle1": .cle1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "fra1": .fra1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "hnd1": .hnd1
            case "iad1": .iad1
            case "icn1": .icn1
            case "kix1": .kix1
            case "lhr1": .lhr1
            case "pdx1": .pdx1
            case "sfo1": .sfo1
            case "sin1": .sin1
            case "syd1": .syd1
            case "yul1": .yul1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arn1: "arn1"
        case .bom1: "bom1"
        case .cdg1: "cdg1"
        case .cle1: "cle1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .fra1: "fra1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .hnd1: "hnd1"
        case .iad1: "iad1"
        case .icn1: "icn1"
        case .kix1: "kix1"
        case .lhr1: "lhr1"
        case .pdx1: "pdx1"
        case .sfo1: "sfo1"
        case .sin1: "sin1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .other(let value): value
        }
    }
}

extension Vercel.NamedSandbox.Mounts.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read-only": .readOnly
            case "read-write": .readWrite
            case "snapshot": .snapshot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readOnly: "read-only"
        case .readWrite: "read-write"
        case .snapshot: "snapshot"
        case .other(let value): value
        }
    }
}

extension Vercel.NamedSandbox.Mounts {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readOnly
        case readWrite
        case snapshot
        case other(String)
    }
}

extension Vercel.NamedSandbox.NetworkPolicy.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow-all": .allowAll
            case "custom": .custom
            case "default-allow": .defaultAllow
            case "default-deny": .defaultDeny
            case "deny-all": .denyAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAll: "allow-all"
        case .custom: "custom"
        case .defaultAllow: "default-allow"
        case .defaultDeny: "default-deny"
        case .denyAll: "deny-all"
        case .other(let value): value
        }
    }
}

extension Vercel.NamedSandbox.NetworkPolicy {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAll
        case custom
        case defaultAllow
        case defaultDeny
        case denyAll
        case other(String)
    }
}

extension Vercel.NamedSandbox.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "stopped": .stopped
            case "stopping": .stopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .stopped: "stopped"
        case .stopping: "stopping"
        case .other(let value): value
        }
    }
}

extension Vercel.NamedSandbox.WorkloadType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sandbox": .sandbox
            case "v0": .v0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sandbox: "sandbox"
        case .v0: "v0"
        case .other(let value): value
        }
    }
}

extension Vercel.NamedSandbox {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension Vercel.NamedSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        @Named("aiGateway")
        public var aiGateway: Bool?
        public var npm: Bool?

        public init(aiGateway: Bool? = nil, npm: Bool? = nil) {
            self.aiGateway = aiGateway
            self.npm = npm
        }
    }
}

extension Vercel.NamedSandbox {
    public enum FailoverRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arn1
        case bom1
        case cdg1
        case cle1
        case cpt1
        case dub1
        case fra1
        case gru1
        case hkg1
        case hnd1
        case iad1
        case icn1
        case kix1
        case lhr1
        case pdx1
        case sfo1
        case sin1
        case syd1
        case yul1
        case other(String)
    }
}

extension Vercel.NamedSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeepLastSnapshots: Hashable, Sendable, JSON.Coded {
        public var count: Double
        @Named("deleteEvicted")
        public var deleteEvicted: Bool
        public var expiration: Double?

        public init(count: Double, deleteEvicted: Bool, expiration: Double? = nil) {
            self.count = count
            self.deleteEvicted = deleteEvicted
            self.expiration = expiration
        }
    }
}

extension Vercel.NamedSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mounts: Hashable, Sendable, JSON.Coded {
        public var drive: String
        public var mode: Vercel.NamedSandbox.Mounts.Mode?
        public var snapshot: String?

        public init(drive: String, mode: Vercel.NamedSandbox.Mounts.Mode? = nil, snapshot: String? = nil) {
            self.drive = drive
            self.mode = mode
            self.snapshot = snapshot
        }
    }
}

extension Vercel.NamedSandbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkPolicy: Hashable, Sendable, JSON.Coded {
        public var mode: Vercel.NamedSandbox.NetworkPolicy.Mode
        @Named("allowedCIDRs")
        public var allowedCidrs: [String]?
        @Named("allowedDomains")
        public var allowedDomains: [String]?
        @Named("deniedCIDRs")
        public var deniedCidrs: [String]?
        @Named("s3Key")
        public var s3Key: String?

        public init(mode: Vercel.NamedSandbox.NetworkPolicy.Mode, allowedCidrs: [String]? = nil, allowedDomains: [String]? = nil, deniedCidrs: [String]? = nil, s3Key: String? = nil) {
            self.mode = mode
            self.allowedCidrs = allowedCidrs
            self.allowedDomains = allowedDomains
            self.deniedCidrs = deniedCidrs
            self.s3Key = s3Key
        }
    }
}

extension Vercel.NamedSandbox {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case stopped
        case stopping
        case other(String)
    }
}

extension Vercel.NamedSandbox {
    public enum WorkloadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sandbox
        case v0
        case other(String)
    }
}
