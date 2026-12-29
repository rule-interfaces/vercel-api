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

extension VercelContracts5.V2.Projects.RollingRelease.Stages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HealthChecks: HealthChecks.Interface, Sendable {
        public protocol Interface {
            func list(
                idOrName: String,
                releaseId: String,
                stageIndex: Int64,
                _ query: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks: HTTP.Interface {}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "rolling-release"
        \.releaseId
        "stages"
        \.stageIndex
        "health-checks"
        HTTP.Query.form(VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks {
    public enum Request {}
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var until: Int64?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, until: Int64? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.until = until
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks {
    public enum Reply {}
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("healthChecks")
        public var healthChecks: [VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks]
        public var pagination: Vercel.Pagination

        public init(healthChecks: [VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks], pagination: Vercel.Pagination) {
            self.healthChecks = healthChecks
            self.pagination = pagination
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.Decision {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABORT": .abort
            case "ADVANCE": .advance
            case "CONTINUE": .`continue`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abort: "ABORT"
        case .advance: "ADVANCE"
        case .`continue`: "CONTINUE"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.InconclusiveReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVALID_COUNTS": .invalidCounts
            case "METRICS_UNAVAILABLE": .metricsUnavailable
            case "NO_TRAFFIC": .noTraffic
            case "PIPELINE_LAGGING": .pipelineLagging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidCounts: "INVALID_COUNTS"
        case .metricsUnavailable: "METRICS_UNAVAILABLE"
        case .noTraffic: "NO_TRAFFIC"
        case .pipelineLagging: "PIPELINE_LAGGING"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "INCONCLUSIVE": .inconclusive
            case "PASS": .pass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .inconclusive: "INCONCLUSIVE"
        case .pass: "PASS"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abort
        case advance
        case `continue`
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks {
    public enum InconclusiveReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidCounts
        case metricsUnavailable
        case noTraffic
        case pipelineLagging
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case inconclusive
        case pass
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthChecks: Hashable, Sendable, JSON.Coded {
        @Named("baseErrors")
        public var baseErrors: Double
        @Named("baseTotalRequests")
        public var baseTotalRequests: Double
        @Named("canaryErrors")
        public var canaryErrors: Double
        @Named("canaryTotalRequests")
        public var canaryTotalRequests: Double
        @Named("checkedAt")
        public var checkedAt: Double
        public var decision: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.Decision
        @Named("healthCheckNumber")
        public var healthCheckNumber: Double
        @Named("queryEndAt")
        public var queryEndAt: Double
        @Named("queryStartAt")
        public var queryStartAt: Double
        public var result: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.Result
        @Named("inconclusiveReason")
        public var inconclusiveReason: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.InconclusiveReason?
        @Named("pValue")
        public var pValue: Double?

        public init(
            baseErrors: Double,
            baseTotalRequests: Double,
            canaryErrors: Double,
            canaryTotalRequests: Double,
            checkedAt: Double,
            decision: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.Decision,
            healthCheckNumber: Double,
            queryEndAt: Double,
            queryStartAt: Double,
            result: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.Result,
            inconclusiveReason: VercelContracts5.V2.Projects.RollingRelease.Stages.HealthChecks.Reply.List.HealthChecks.InconclusiveReason? = nil,
            pValue: Double? = nil
        ) {
            self.baseErrors = baseErrors
            self.baseTotalRequests = baseTotalRequests
            self.canaryErrors = canaryErrors
            self.canaryTotalRequests = canaryTotalRequests
            self.checkedAt = checkedAt
            self.decision = decision
            self.healthCheckNumber = healthCheckNumber
            self.queryEndAt = queryEndAt
            self.queryStartAt = queryStartAt
            self.result = result
            self.inconclusiveReason = inconclusiveReason
            self.pValue = pValue
        }
    }
}
