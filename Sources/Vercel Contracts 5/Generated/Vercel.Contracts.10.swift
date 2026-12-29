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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JobDefinitions: JobDefinitions.Interface, Sendable {
        public protocol Interface {
            var runs: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs { get }
            func list(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List
            func get(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "job-definitions"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "job-definitions"
        \.jobDefinitionId
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request {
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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request {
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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("jobDefinitions")
        public var jobDefinitions: [Vercel.Definition]

        public init(jobDefinitions: [Vercel.Definition]) {
            self.jobDefinitions = jobDefinitions
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("jobDefinition")
        public var jobDefinition: Vercel.Definition

        public init(jobDefinition: Vercel.Definition) {
            self.jobDefinition = jobDefinition
        }
    }
}
