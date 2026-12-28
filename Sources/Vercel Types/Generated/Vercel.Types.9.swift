import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var cwd: String
        public var id: String
        public var memory: Double
        @Named("projectId")
        public var projectId: String
        public var region: String
        @Named("requestedAt")
        public var requestedAt: Double
        public var runtime: String
        @Named("sourceSandboxName")
        public var sourceSandboxName: String
        public var status: Vercel.Session.Status
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var vcpus: Double
        @Named("abortedAt")
        public var abortedAt: Double?
        @Named("activeCpuDurationMs")
        public var activeCpuDurationMs: Double?
        public var architecture: Vercel.Session.Architecture?
        public var duration: Double?
        @Named("networkPolicy")
        public var networkPolicy: Vercel.SandboxNetworkPolicy?
        @Named("networkTransfer")
        public var networkTransfer: Vercel.Session.NetworkTransfer?
        @Named("requestedStopAt")
        public var requestedStopAt: Double?
        @Named("snapshottedAt")
        public var snapshottedAt: Double?
        @Named("sourceSnapshotId")
        public var sourceSnapshotId: String?
        @Named("startedAt")
        public var startedAt: Double?
        @Named("stoppedAt")
        public var stoppedAt: Double?
        @Named("stopReason")
        public var stopReason: Vercel.Session.StopReason?
        @Named("workloadType")
        public var workloadType: Vercel.Session.WorkloadType?

        public init(
            createdAt: Double,
            cwd: String,
            id: String,
            memory: Double,
            projectId: String,
            region: String,
            requestedAt: Double,
            runtime: String,
            sourceSandboxName: String,
            status: Vercel.Session.Status,
            timeout: Double,
            updatedAt: Double,
            vcpus: Double,
            abortedAt: Double? = nil,
            activeCpuDurationMs: Double? = nil,
            architecture: Vercel.Session.Architecture? = nil,
            duration: Double? = nil,
            networkPolicy: Vercel.SandboxNetworkPolicy? = nil,
            networkTransfer: Vercel.Session.NetworkTransfer? = nil,
            requestedStopAt: Double? = nil,
            snapshottedAt: Double? = nil,
            sourceSnapshotId: String? = nil,
            startedAt: Double? = nil,
            stoppedAt: Double? = nil,
            stopReason: Vercel.Session.StopReason? = nil,
            workloadType: Vercel.Session.WorkloadType? = nil
        ) {
            self.createdAt = createdAt
            self.cwd = cwd
            self.id = id
            self.memory = memory
            self.projectId = projectId
            self.region = region
            self.requestedAt = requestedAt
            self.runtime = runtime
            self.sourceSandboxName = sourceSandboxName
            self.status = status
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.vcpus = vcpus
            self.abortedAt = abortedAt
            self.activeCpuDurationMs = activeCpuDurationMs
            self.architecture = architecture
            self.duration = duration
            self.networkPolicy = networkPolicy
            self.networkTransfer = networkTransfer
            self.requestedStopAt = requestedStopAt
            self.snapshottedAt = snapshottedAt
            self.sourceSnapshotId = sourceSnapshotId
            self.startedAt = startedAt
            self.stoppedAt = stoppedAt
            self.stopReason = stopReason
            self.workloadType = workloadType
        }
    }
}

extension Vercel.Session.Architecture {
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

extension Vercel.Session.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aborted": .aborted
            case "failed": .failed
            case "pending": .pending
            case "running": .running
            case "snapshotting": .snapshotting
            case "stopped": .stopped
            case "stopping": .stopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aborted: "aborted"
        case .failed: "failed"
        case .pending: "pending"
        case .running: "running"
        case .snapshotting: "snapshotting"
        case .stopped: "stopped"
        case .stopping: "stopping"
        case .other(let value): value
        }
    }
}

extension Vercel.Session.StopReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "exited": .exited
            case "requested": .requested
            case "snapshot": .snapshot
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .exited: "exited"
        case .requested: "requested"
        case .snapshot: "snapshot"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Vercel.Session.WorkloadType {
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

extension Vercel.Session {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension Vercel.Session {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTransfer: Hashable, Sendable, JSON.Coded {
        public var egress: Double
        public var ingress: Double

        public init(egress: Double, ingress: Double) {
            self.egress = egress
            self.ingress = ingress
        }
    }
}

extension Vercel.Session {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aborted
        case failed
        case pending
        case running
        case snapshotting
        case stopped
        case stopping
        case other(String)
    }
}

extension Vercel.Session {
    public enum StopReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case exited
        case requested
        case snapshot
        case timeout
        case other(String)
    }
}

extension Vercel.Session {
    public enum WorkloadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sandbox
        case v0
        case other(String)
    }
}
