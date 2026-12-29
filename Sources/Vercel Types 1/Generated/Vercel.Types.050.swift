import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastAliasRequest: Hashable, Sendable, JSON.Coded {
        @Named("jobStatus")
        public var jobStatus: Vercel.LastAliasRequest.JobStatus
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("toDeploymentId")
        public var toDeploymentId: String
        public var type: Vercel.LastAliasRequest.TypeValue
        @Named("fromDeploymentId")
        public var fromDeploymentId: String?
        @Named("fromRollingReleaseId")
        public var fromRollingReleaseId: String?

        public init(
            jobStatus: Vercel.LastAliasRequest.JobStatus,
            requestedAt: Double,
            toDeploymentId: String,
            type: Vercel.LastAliasRequest.TypeValue,
            fromDeploymentId: String? = nil,
            fromRollingReleaseId: String? = nil
        ) {
            self.jobStatus = jobStatus
            self.requestedAt = requestedAt
            self.toDeploymentId = toDeploymentId
            self.type = type
            self.fromDeploymentId = fromDeploymentId
            self.fromRollingReleaseId = fromRollingReleaseId
        }
    }
}

extension Vercel.LastAliasRequest.JobStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "in-progress": .inProgress
            case "pending": .pending
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .inProgress: "in-progress"
        case .pending: "pending"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Vercel.LastAliasRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "promote": .promote
            case "rollback": .rollback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promote: "promote"
        case .rollback: "rollback"
        case .other(let value): value
        }
    }
}

extension Vercel.LastAliasRequest {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case inProgress
        case pending
        case skipped
        case succeeded
        case other(String)
    }
}

extension Vercel.LastAliasRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promote
        case rollback
        case other(String)
    }
}
