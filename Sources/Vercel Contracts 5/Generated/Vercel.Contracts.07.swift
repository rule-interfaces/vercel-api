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
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_3

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaskRuns: TaskRuns.Interface, Sendable {
        public protocol Interface {
            func list(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                runAttempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        HTTP.Segment.Value<String>(after: "attempts")
        HTTP.Segment.Value<String>(after: "job-definitions")
        HTTP.Segment.Value<String>(after: "runs")
        "task-runs"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("taskRunAttempt")
        public var taskRunAttempt: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(taskRunAttempt: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.taskRunAttempt = taskRunAttempt
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("taskRuns")
        public var taskRuns: [Vercel.Run2]

        public init(taskRuns: [Vercel.Run2]) {
            self.taskRuns = taskRuns
        }
    }
}
