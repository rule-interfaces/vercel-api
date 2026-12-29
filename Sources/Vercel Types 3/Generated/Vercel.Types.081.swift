import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("lastUsedAt")
        public var lastUsedAt: Double
        @Named("sizeBytes")
        public var sizeBytes: Double
        @Named("sourceSessionId")
        public var sourceSessionId: String
        public var status: Vercel.Snapshot.Status
        @Named("updatedAt")
        public var updatedAt: Double
        public var architecture: Vercel.Snapshot.Architecture?
        @Named("creationMethod")
        public var creationMethod: Vercel.Snapshot.CreationMethod?
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("parentId")
        public var parentId: String?
        public var region: String?
        public var regions: [String]?
        @Named("workloadType")
        public var workloadType: Vercel.Snapshot.WorkloadType?

        public init(
            createdAt: Double,
            id: String,
            lastUsedAt: Double,
            sizeBytes: Double,
            sourceSessionId: String,
            status: Vercel.Snapshot.Status,
            updatedAt: Double,
            architecture: Vercel.Snapshot.Architecture? = nil,
            creationMethod: Vercel.Snapshot.CreationMethod? = nil,
            expiresAt: Double? = nil,
            parentId: String? = nil,
            region: String? = nil,
            regions: [String]? = nil,
            workloadType: Vercel.Snapshot.WorkloadType? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.lastUsedAt = lastUsedAt
            self.sizeBytes = sizeBytes
            self.sourceSessionId = sourceSessionId
            self.status = status
            self.updatedAt = updatedAt
            self.architecture = architecture
            self.creationMethod = creationMethod
            self.expiresAt = expiresAt
            self.parentId = parentId
            self.region = region
            self.regions = regions
            self.workloadType = workloadType
        }
    }
}

extension Vercel.Snapshot.Architecture {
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

extension Vercel.Snapshot.CreationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Vercel.Snapshot.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "deleted": .deleted
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .deleted: "deleted"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Vercel.Snapshot.WorkloadType {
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

extension Vercel.Snapshot {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension Vercel.Snapshot {
    public enum CreationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case manual
        case other(String)
    }
}

extension Vercel.Snapshot {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case deleted
        case failed
        case other(String)
    }
}

extension Vercel.Snapshot {
    public enum WorkloadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sandbox
        case v0
        case other(String)
    }
}
