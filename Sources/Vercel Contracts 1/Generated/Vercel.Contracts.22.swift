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
public import Vercel_Types_4

extension VercelContracts1.V1.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checks: Checks.Interface, Sendable {
        public protocol Interface {
            func list(deploymentId: String, _ query: VercelContracts1.V1.Deployments.Checks.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Deployments.Checks.Reply.List
            func create(
                deploymentId: String,
                _ query: VercelContracts1.V1.Deployments.Checks.Request.CreateQuery,
                _ request: VercelContracts1.V1.Deployments.Checks.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.CreateCheckReply
            func get(deploymentId: String, checkId: String, _ query: VercelContracts1.V1.Deployments.Checks.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.CreateCheckReply
            func update(
                deploymentId: String,
                checkId: String,
                _ query: VercelContracts1.V1.Deployments.Checks.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Deployments.Checks.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.CreateCheckReply
            func rerequest(deploymentId: String, checkId: String, _ query: VercelContracts1.V1.Deployments.Checks.Request.RerequestQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks: HTTP.Interface {}

extension VercelContracts1.V1.Deployments.Checks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/deployments"
        \.deploymentId
        "checks"
        HTTP.Query.form(VercelContracts1.V1.Deployments.Checks.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/deployments"
        \.deploymentId
        "checks"
        HTTP.Query.form(VercelContracts1.V1.Deployments.Checks.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Deployments.Checks.Request.Create.self)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/deployments"
        \.deploymentId
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts1.V1.Deployments.Checks.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/deployments"
        \.deploymentId
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts1.V1.Deployments.Checks.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Deployments.Checks.Request.Update.self)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Rerequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/deployments"
        \.deploymentId
        "checks"
        \.checkId
        "rerequest"
        HTTP.Query.form(VercelContracts1.V1.Deployments.Checks.Request.RerequestQuery.self)
    }
}

extension VercelContracts1.V1.Deployments.Checks {
    public enum Request {}
}

extension VercelContracts1.V1.Deployments.Checks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request {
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

extension VercelContracts1.V1.Deployments.Checks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var blocking: Bool
        public var path: String?
        @Named("detailsUrl")
        public var detailsUrl: String?
        @Named("externalId")
        public var externalId: String?
        public var rerequestable: Bool?

        public init(name: String, blocking: Bool, path: String? = nil, detailsUrl: String? = nil, externalId: String? = nil, rerequestable: Bool? = nil) {
            self.name = name
            self.blocking = blocking
            self.path = path
            self.detailsUrl = detailsUrl
            self.externalId = externalId
            self.rerequestable = rerequestable
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request {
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

extension VercelContracts1.V1.Deployments.Checks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var path: String?
        public var status: VercelContracts1.V1.Deployments.Checks.Request.Update.Status?
        public var conclusion: VercelContracts1.V1.Deployments.Checks.Request.Update.Conclusion?
        @Named("detailsUrl")
        public var detailsUrl: String?
        public var output: VercelContracts1.V1.Deployments.Checks.Request.Update.Output?
        @Named("externalId")
        public var externalId: String?

        public init(
            name: String? = nil,
            path: String? = nil,
            status: VercelContracts1.V1.Deployments.Checks.Request.Update.Status? = nil,
            conclusion: VercelContracts1.V1.Deployments.Checks.Request.Update.Conclusion? = nil,
            detailsUrl: String? = nil,
            output: VercelContracts1.V1.Deployments.Checks.Request.Update.Output? = nil,
            externalId: String? = nil
        ) {
            self.name = name
            self.path = path
            self.status = status
            self.conclusion = conclusion
            self.detailsUrl = detailsUrl
            self.output = output
            self.externalId = externalId
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RerequestQuery: Hashable, Sendable, Form.Coded {
        @Named("autoUpdate")
        public var autoUpdate: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(autoUpdate: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.autoUpdate = autoUpdate
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks {
    public enum Reply {}
}

extension VercelContracts1.V1.Deployments.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var checks: [VercelContracts1.V1.Deployments.Checks.Reply.List.Checks]

        public init(checks: [VercelContracts1.V1.Deployments.Checks.Reply.List.Checks]) {
            self.checks = checks
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Reply.List.Checks.Conclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "neutral": .neutral
            case "skipped": .skipped
            case "stale": .stale
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .neutral: "neutral"
        case .skipped: "skipped"
        case .stale: "stale"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Reply.List.Checks.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Reply.List.Checks {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case neutral
        case skipped
        case stale
        case succeeded
        case other(String)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Reply.List.Checks {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("integrationId")
        public var integrationId: String
        public var name: String
        public var rerequestable: Bool
        public var status: VercelContracts1.V1.Deployments.Checks.Reply.List.Checks.Status
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts1.V1.Deployments.Checks.Reply.List.Checks.Conclusion?
        @Named("detailsUrl")
        public var detailsUrl: String?
        public var output: Vercel.Output3?
        public var path: String?
        @Named("startedAt")
        public var startedAt: Double?

        public init(
            blocking: Bool,
            createdAt: Double,
            id: String,
            integrationId: String,
            name: String,
            rerequestable: Bool,
            status: VercelContracts1.V1.Deployments.Checks.Reply.List.Checks.Status,
            updatedAt: Double,
            completedAt: Double? = nil,
            conclusion: VercelContracts1.V1.Deployments.Checks.Reply.List.Checks.Conclusion? = nil,
            detailsUrl: String? = nil,
            output: Vercel.Output3? = nil,
            path: String? = nil,
            startedAt: Double? = nil
        ) {
            self.blocking = blocking
            self.createdAt = createdAt
            self.id = id
            self.integrationId = integrationId
            self.name = name
            self.rerequestable = rerequestable
            self.status = status
            self.updatedAt = updatedAt
            self.completedAt = completedAt
            self.conclusion = conclusion
            self.detailsUrl = detailsUrl
            self.output = output
            self.path = path
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Conclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "neutral": .neutral
            case "succeeded": .succeeded
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .neutral: "neutral"
        case .succeeded: "succeeded"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.TBT.Source {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.TBT {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webVitals = "web-vitals"
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.VirtualExperienceScore.Source {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.VirtualExperienceScore {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webVitals = "web-vitals"
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TBT: Hashable, Sendable, JSON.Coded {
        public let source: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.TBT.Source
        public var value: Double?
        @Named("previousValue")
        public var previousValue: Double?

        public init(value: Double? = nil, previousValue: Double? = nil) {
            self.value = value
            self.previousValue = previousValue
            self.source = .webVitals
        }

        private init(source: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.TBT.Source, value: Double?, previousValue: Double?) {
            self.source = source
            self.value = value
            self.previousValue = previousValue
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirtualExperienceScore: Hashable, Sendable, JSON.Coded {
        public let source: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.VirtualExperienceScore.Source
        public var value: Int64?
        @Named("previousValue")
        public var previousValue: Int64?

        public init(value: Int64? = nil, previousValue: Int64? = nil) {
            self.value = value
            self.previousValue = previousValue
            self.source = .webVitals
        }

        private init(source: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.VirtualExperienceScore.Source, value: Int64?, previousValue: Int64?) {
            self.source = source
            self.value = value
            self.previousValue = previousValue
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update.Output {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        @Named("FCP")
        public var fcp: Vercel.CLS
        @Named("LCP")
        public var lcp: Vercel.CLS
        @Named("CLS")
        public var cls: Vercel.CLS
        @Named("TBT")
        public var tbt: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.TBT
        @Named("virtualExperienceScore")
        public var virtualExperienceScore: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.VirtualExperienceScore?

        public init(
            fcp: Vercel.CLS,
            lcp: Vercel.CLS,
            cls: Vercel.CLS,
            tbt: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.TBT,
            virtualExperienceScore: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics.VirtualExperienceScore? = nil
        ) {
            self.fcp = fcp
            self.lcp = lcp
            self.cls = cls
            self.tbt = tbt
            self.virtualExperienceScore = virtualExperienceScore
        }
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case other(String)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case neutral
        case succeeded
        case skipped
        case other(String)
    }
}

extension VercelContracts1.V1.Deployments.Checks.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var metrics: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics?

        public init(metrics: VercelContracts1.V1.Deployments.Checks.Request.Update.Output.Metrics? = nil) {
            self.metrics = metrics
        }
    }
}
