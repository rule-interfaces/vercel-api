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
public import Vercel_Types_3

extension VercelContracts5.V2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RollingRelease: RollingRelease.Interface, Sendable {
        public protocol Interface {
            var stages: VercelContracts5.V2.Projects.RollingRelease.Stages { get }
            func get(idOrName: String, _ query: VercelContracts5.V2.Projects.RollingRelease.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Projects.RollingRelease.Reply.Get
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease: HTTP.Interface {}

extension VercelContracts5.V2.Projects.RollingRelease.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "rolling-release"
        HTTP.Query.form(VercelContracts5.V2.Projects.RollingRelease.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease {
    public enum Request {}
}

extension VercelContracts5.V2.Projects.RollingRelease.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease {
    public enum Reply {}
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case v1(VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V1)
        indirect case v2(VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V1.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V1 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort.Cause {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLE": .disable
            case "HEALTH_CHECK": .healthCheck
            case "ROLLBACK": .rollback
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "DISABLE"
        case .healthCheck: "HEALTH_CHECK"
        case .rollback: "ROLLBACK"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort {
    public enum Cause: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case healthCheck
        case rollback
        case user
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorRate5Xx = "error-rate-5xx"
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthCheck: Hashable, Sendable, JSON.Coded {
        @Named("excludePaths")
        public var excludePaths: [String]
        @Named("excludeStatusCodes")
        public var excludeStatusCodes: [Double]
        @Named("failureThreshold")
        public var failureThreshold: Double
        @Named("significanceLevel")
        public var significanceLevel: Double
        public let type: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck.TypeValue
        @Named("windowSize")
        public var windowSize: Double

        public init(excludePaths: [String], excludeStatusCodes: [Double], failureThreshold: Double, significanceLevel: Double, windowSize: Double) {
            self.excludePaths = excludePaths
            self.excludeStatusCodes = excludeStatusCodes
            self.failureThreshold = failureThreshold
            self.significanceLevel = significanceLevel
            self.windowSize = windowSize
            self.type = .errorRate5Xx
        }

        private init(
            excludePaths: [String],
            excludeStatusCodes: [Double],
            failureThreshold: Double,
            significanceLevel: Double,
            type: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck.TypeValue,
            windowSize: Double
        ) {
            self.excludePaths = excludePaths
            self.excludeStatusCodes = excludeStatusCodes
            self.failureThreshold = failureThreshold
            self.significanceLevel = significanceLevel
            self.type = type
            self.windowSize = windowSize
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABORTED": .aborted
            case "ACTIVE": .active
            case "COMPLETE": .complete
            case "PROMOTING": .promoting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aborted: "ABORTED"
        case .active: "ACTIVE"
        case .complete: "COMPLETE"
        case .promoting: "PROMOTING"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Abort: Hashable, Sendable, JSON.Coded {
        public var cause: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort.Cause
        @Named("stageIndex")
        public var stageIndex: Double
        @Named("healthCheckNumber")
        public var healthCheckNumber: Double?
        @Named("userId")
        public var userId: String?

        public init(cause: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort.Cause, stageIndex: Double, healthCheckNumber: Double? = nil, userId: String? = nil) {
            self.cause = cause
            self.stageIndex = stageIndex
            self.healthCheckNumber = healthCheckNumber
            self.userId = userId
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        @Named("durationMs")
        public var durationMs: Double
        @Named("targetPercentage")
        public var targetPercentage: Double
        @Named("advancedByHealthCheckNumber")
        public var advancedByHealthCheckNumber: Double?
        @Named("finishedAt")
        public var finishedAt: Double?
        @Named("healthCheck")
        public var healthCheck: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck?
        @Named("startedAt")
        public var startedAt: Double?

        public init(
            durationMs: Double,
            targetPercentage: Double,
            advancedByHealthCheckNumber: Double? = nil,
            finishedAt: Double? = nil,
            healthCheck: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages.HealthCheck? = nil,
            startedAt: Double? = nil
        ) {
            self.durationMs = durationMs
            self.targetPercentage = targetPercentage
            self.advancedByHealthCheckNumber = advancedByHealthCheckNumber
            self.finishedAt = finishedAt
            self.healthCheck = healthCheck
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aborted
        case active
        case complete
        case promoting
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        @Named("releaseId")
        public var releaseId: String
        @Named("stageIndex")
        public var stageIndex: Double
        public var stages: [VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages]
        @Named("startedAt")
        public var startedAt: Double
        public var status: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Status
        public var abort: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort?
        @Named("baseDeployment")
        public var baseDeployment: Vercel.CanaryDeployment?
        @Named("finishedAt")
        public var finishedAt: Double?
        @Named("promotedByHealthCheckNumber")
        public var promotedByHealthCheckNumber: Double?
        @Named("promotingAt")
        public var promotingAt: Double?
        @Named("targetDeployment")
        public var targetDeployment: Vercel.CanaryDeployment?

        public init(
            releaseId: String,
            stageIndex: Double,
            stages: [VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Stages],
            startedAt: Double,
            status: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Status,
            abort: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease.Abort? = nil,
            baseDeployment: Vercel.CanaryDeployment? = nil,
            finishedAt: Double? = nil,
            promotedByHealthCheckNumber: Double? = nil,
            promotingAt: Double? = nil,
            targetDeployment: Vercel.CanaryDeployment? = nil
        ) {
            self.releaseId = releaseId
            self.stageIndex = stageIndex
            self.stages = stages
            self.startedAt = startedAt
            self.status = status
            self.abort = abort
            self.baseDeployment = baseDeployment
            self.finishedAt = finishedAt
            self.promotedByHealthCheckNumber = promotedByHealthCheckNumber
            self.promotingAt = promotingAt
            self.targetDeployment = targetDeployment
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["version"] == .string("v1") { return .v1(try VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V1.coder.parse(json: json)) }
                if json.isObject && json["version"] == .string("v2") { return .v2(try VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .v1(let value): try VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V1.coder.json(value)
                case .v2(let value): try VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get {
    @Coded(keys: .snake)
    public struct V1: Hashable, Sendable, JSON.Coded {
        public let version: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V1.Version
        @Named("rollingRelease")
        public var rollingRelease: Vercel.RollingRelease2?

        public init(rollingRelease: Vercel.RollingRelease2? = nil) {
            self.rollingRelease = rollingRelease
            self.version = .v1
        }

        private init(version: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V1.Version, rollingRelease: Vercel.RollingRelease2?) {
            self.version = version
            self.rollingRelease = rollingRelease
        }
    }
}

extension VercelContracts5.V2.Projects.RollingRelease.Reply.Get {
    @Coded(keys: .snake)
    public struct V2: Hashable, Sendable, JSON.Coded {
        public let version: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.Version
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease?

        public init(rollingRelease: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease? = nil) {
            self.rollingRelease = rollingRelease
            self.version = .v2
        }

        private init(version: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.Version, rollingRelease: VercelContracts5.V2.Projects.RollingRelease.Reply.Get.V2.RollingRelease?) {
            self.version = version
            self.rollingRelease = rollingRelease
        }
    }
}
