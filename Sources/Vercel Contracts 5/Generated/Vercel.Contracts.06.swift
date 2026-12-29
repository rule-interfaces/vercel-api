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
public import Vercel_Types_1

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaskDefinitions: TaskDefinitions.Interface, Sendable {
        public protocol Interface {
            var runs: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs { get }
            func list(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                runAttempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        HTTP.Segment.Value<String>(after: "attempts")
        HTTP.Segment.Value<String>(after: "job-definitions")
        HTTP.Segment.Value<String>(after: "runs")
        "task-definitions"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Request {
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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("taskDefinitions")
        public var taskDefinitions: [Vercel.Definition2]

        public init(taskDefinitions: [Vercel.Definition2]) {
            self.taskDefinitions = taskDefinitions
        }
    }
}
