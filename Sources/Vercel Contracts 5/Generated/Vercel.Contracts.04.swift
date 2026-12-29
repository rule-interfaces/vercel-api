import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types
public import Vercel_Types_3

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                runAttempt: String,
                taskDefinitionId: String,
                taskRunAttempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery
            ) async throws(Vercel.Failure) -> Vercel.GetVercelCiInvocationLogsReply
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        HTTP.Segment.Value<String>(after: "attempts")
        HTTP.Segment.Value<String>(after: "job-definitions")
        HTTP.Segment.Value<String>(after: "runs")
        HTTP.Segment.Value<String>(after: "task-definitions")
        HTTP.Segment.Value<String>(after: "runs")
        "logs"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery.self).minimum(1, "level") { $0.level?.count }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var follow: Double?
        public var since: Double?
        public var level: [VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery.Level]?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            follow: Double? = nil,
            since: Double? = nil,
            level: [VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery.Level]? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.follow = follow
            self.since = since
            self.level = level
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case trace
        case debug
        case command
        case info
        case warn
        case error
        case systemError
        case fatal
    }
}
