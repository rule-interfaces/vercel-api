public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_4

extension VercelContracts5.V2.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CheckRuns: CheckRuns.Interface, Sendable {
        public protocol Interface {
            func list(deploymentId: String, _ query: VercelContracts5.V2.Deployments.CheckRuns.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ListDeploymentCheckRunsReply
            func create(
                deploymentId: String,
                _ query: VercelContracts5.V2.Deployments.CheckRuns.Request.CreateQuery,
                _ request: VercelContracts5.V2.Deployments.CheckRuns.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.Runs
            func get(deploymentId: String, checkRunId: String, _ query: VercelContracts5.V2.Deployments.CheckRuns.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Runs
            func update(
                deploymentId: String,
                checkRunId: String,
                _ query: VercelContracts5.V2.Deployments.CheckRuns.Request.UpdateQuery,
                _ request: VercelContracts5.V2.Deployments.CheckRuns.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Runs
        }
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns: HTTP.Interface {}

extension VercelContracts5.V2.Deployments.CheckRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/deployments"
        \.deploymentId
        "check-runs"
        HTTP.Query.form(VercelContracts5.V2.Deployments.CheckRuns.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/deployments"
        \.deploymentId
        "check-runs"
        HTTP.Query.form(VercelContracts5.V2.Deployments.CheckRuns.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Deployments.CheckRuns.Request.Create.self)
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/deployments"
        \.deploymentId
        "check-runs"
        \.checkRunId
        HTTP.Query.form(VercelContracts5.V2.Deployments.CheckRuns.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/deployments"
        \.deploymentId
        "check-runs"
        \.checkRunId
        HTTP.Query.form(VercelContracts5.V2.Deployments.CheckRuns.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Deployments.CheckRuns.Request.Update.self)
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns {
    public enum Request {}
}

extension VercelContracts5.V2.Deployments.CheckRuns.Request {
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

extension VercelContracts5.V2.Deployments.CheckRuns.Request {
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

extension VercelContracts5.V2.Deployments.CheckRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("checkId")
        public var checkId: String

        public init(checkId: String) {
            self.checkId = checkId
        }
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Request {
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

extension VercelContracts5.V2.Deployments.CheckRuns.Request {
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

extension VercelContracts5.V2.Deployments.CheckRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: String?
        @Named("externalUrl")
        public var externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var status: VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Status?
        public var output: JSON?
        @Named("completedAt")
        public var completedAt: Double?
        public var conclusion: VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Conclusion?
        @Named("conclusionText")
        public var conclusionText: String?

        public init(
            externalId: String? = nil,
            externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            status: VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Status? = nil,
            output: JSON? = nil,
            completedAt: Double? = nil,
            conclusion: VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Conclusion? = nil,
            conclusionText: String? = nil
        ) {
            self.externalId = externalId
            self.externalUrl = externalUrl
            self.status = status
            self.output = output
            self.completedAt = completedAt
            self.conclusion = conclusion
            self.conclusionText = conclusionText
        }
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "running": .running
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .running: "running"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Request.Update.Conclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "skipped": .skipped
            case "timeout": .timeout
            case "failed": .failed
            case "neutral": .neutral
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .skipped: "skipped"
        case .timeout: "timeout"
        case .failed: "failed"
        case .neutral: "neutral"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case running
        case completed
        case other(String)
    }
}

extension VercelContracts5.V2.Deployments.CheckRuns.Request.Update {
    public enum Conclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case skipped
        case timeout
        case failed
        case neutral
        case succeeded
        case other(String)
    }
}
