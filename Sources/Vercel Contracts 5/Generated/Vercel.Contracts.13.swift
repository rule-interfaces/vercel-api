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
public import Vercel_Types_4

extension VercelContracts5.V1.VercelCi.Invocations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            var jobDefinitions: VercelContracts5.V1.VercelCi.Invocations.Attempts.JobDefinitions { get }
            var logs: VercelContracts5.V1.VercelCi.Invocations.Attempts.Logs { get }
            var taskLogs: VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs { get }
            func list(
                invocationId: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply.List
            func get(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply.Get
            func retry(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.RetryQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply.Retry
            func cancel(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.CancelQuery
            ) async throws(Vercel.Failure) -> Vercel.CancelVercelCiInvocationReply
            func stop(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.StopQuery
            ) async throws(Vercel.Failure) -> Vercel.CancelVercelCiInvocationReply
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "retry"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.RetryQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "cancel"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.CancelQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "stop"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.Invocations.Attempts.Request.StopQuery.self)
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Request {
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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Request {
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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RetryQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?
        @Named("teamId")
        public var teamId: String?

        public init(slug: String? = nil, teamId: String? = nil) {
            self.slug = slug
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?
        @Named("teamId")
        public var teamId: String?

        public init(slug: String? = nil, teamId: String? = nil) {
            self.slug = slug
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var attempts: [Vercel.Invocations]
        public var repositories: JSON

        public init(attempts: [Vercel.Invocations], repositories: JSON) {
            self.attempts = attempts
            self.repositories = repositories
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var invocation: Vercel.Invocations
        public var repositories: JSON

        public init(invocation: Vercel.Invocations, repositories: JSON) {
            self.invocation = invocation
            self.repositories = repositories
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retry: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double

        public init(invocationId: String, attempt: Double) {
            self.invocationId = invocationId
            self.attempt = attempt
        }
    }
}
