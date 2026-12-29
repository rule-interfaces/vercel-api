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
public import Vercel_Types_3

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var taskDefinitions: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions { get }
            var taskRuns: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns { get }
            var logs: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs { get }
            func list(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List
            func get(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                runAttempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "job-definitions"
        \.jobDefinitionId
        "runs"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "job-definitions"
        \.jobDefinitionId
        "runs"
        \.runAttempt
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request {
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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request {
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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("jobRuns")
        public var jobRuns: [Vercel.Run]

        public init(jobRuns: [Vercel.Run]) {
            self.jobRuns = jobRuns
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("jobRun")
        public var jobRun: Vercel.Run

        public init(jobRun: Vercel.Run) {
            self.jobRun = jobRun
        }
    }
}
