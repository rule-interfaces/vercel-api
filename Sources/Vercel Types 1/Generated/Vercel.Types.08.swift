import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drive: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("maxSizeBytes")
        public var maxSizeBytes: Double
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var region: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("currentSandboxName")
        public var currentSandboxName: String?
        @Named("currentSessionId")
        public var currentSessionId: String?
        @Named("parentDriveId")
        public var parentDriveId: String?
        @Named("rootDriveId")
        public var rootDriveId: String?
        @Named("workloadType")
        public var workloadType: Vercel.Drive.WorkloadType?

        public init(
            createdAt: Double,
            id: String,
            maxSizeBytes: Double,
            name: String,
            projectId: String,
            region: String,
            updatedAt: Double,
            currentSandboxName: String? = nil,
            currentSessionId: String? = nil,
            parentDriveId: String? = nil,
            rootDriveId: String? = nil,
            workloadType: Vercel.Drive.WorkloadType? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.maxSizeBytes = maxSizeBytes
            self.name = name
            self.projectId = projectId
            self.region = region
            self.updatedAt = updatedAt
            self.currentSandboxName = currentSandboxName
            self.currentSessionId = currentSessionId
            self.parentDriveId = parentDriveId
            self.rootDriveId = rootDriveId
            self.workloadType = workloadType
        }
    }
}

extension Vercel.Drive.WorkloadType {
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

extension Vercel.Drive {
    public enum WorkloadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sandbox
        case v0
        case other(String)
    }
}
