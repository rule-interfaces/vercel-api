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

extension VercelContracts5.V1.VercelCi.Invocations.Attempts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaskLogs: TaskLogs.Interface, Sendable {
        public protocol Interface {
            func list(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "task-logs"
        HTTP.Query.form(
            VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.self
        ).minimum(1, "task") { $0.task?.count }.minimum(1, "conclusion") { $0.conclusion?.count }.minimum(1, "level") {
            $0.level?.count
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var task: [String]?
        public var conclusion: [VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Conclusion]?
        public var level: [VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Level]?
        public var search: String?
        public var limit: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            task: [String]? = nil,
            conclusion: [VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Conclusion]? = nil,
            level: [VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Level]? = nil,
            search: String? = nil,
            limit: Double? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.task = task
            self.conclusion = conclusion
            self.level = level
            self.search = search
            self.limit = limit
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tasks: [Vercel.Tasks]
        @Named("hasMore")
        public var hasMore: Bool

        public init(tasks: [Vercel.Tasks], hasMore: Bool) {
            self.tasks = tasks
            self.hasMore = hasMore
        }
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Conclusion {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Level {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery {
    public enum Conclusion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case cached
        case failed
        case skipped
    }
}

extension VercelContracts5.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery {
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
