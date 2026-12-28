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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaskLogs: TaskLogs.Interface, Sendable {
        public protocol Interface {
            func list(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "task-logs"
        HTTP.Query.form(
            VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.self
        ).minimum(1, "task") { $0.task?.count }.minimum(1, "conclusion") { $0.conclusion?.count }.minimum(1, "level") {
            $0.level?.count
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var task: [String]?
        public var conclusion: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Conclusion]?
        public var level: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Level]?
        public var search: String?
        public var limit: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            task: [String]? = nil,
            conclusion: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Conclusion]? = nil,
            level: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Level]? = nil,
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tasks: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks]
        @Named("hasMore")
        public var hasMore: Bool

        public init(tasks: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks], hasMore: Bool) {
            self.tasks = tasks
            self.hasMore = hasMore
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Conclusion {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery.Level {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery {
    public enum Conclusion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case succeeded
        case cached
        case failed
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Request.ListQuery {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Cached.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Cached {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cached
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") {
                    return .failed(try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Failed.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("skipped") {
                    return .skipped(try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Skipped.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("succeeded") {
                    return .succeeded(try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Succeeded.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("cached") {
                    return .cached(try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Cached.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Succeeded.coder.json(value)
                case .cached(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Cached.coder.json(value)
                case .failed(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cached: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Cached.Result

        public init() {
            self.result = .cached
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Cached.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Failed.Result
        public var reason: String
        public var message: String?

        public init(reason: String, message: String? = nil) {
            self.reason = reason
            self.message = message
            self.result = .failed
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Failed.Result, reason: String, message: String?) {
            self.result = result
            self.reason = reason
            self.message = message
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Succeeded)
        indirect case cached(VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Cached)
        indirect case failed(VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Failed)
        indirect case skipped(VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion.Skipped)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lines: Hashable, Sendable, JSON.Coded {
        public var level: String
        public var timestamp: Double
        public var message: String

        public init(level: String, timestamp: Double, message: String) {
            self.level = level
            self.timestamp = timestamp
            self.message = message
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobName")
        public var jobName: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double
        @Named("taskDefinitionId")
        public var taskDefinitionId: String
        @Named("taskName")
        public var taskName: String
        public var lines: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Lines]
        @Named("taskRunAttempt")
        public var taskRunAttempt: Double?
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion?

        public init(
            jobDefinitionId: String,
            jobName: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            taskName: String,
            lines: [VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Lines],
            taskRunAttempt: Double? = nil,
            conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.Reply.List.Tasks.Conclusion? = nil
        ) {
            self.jobDefinitionId = jobDefinitionId
            self.jobName = jobName
            self.jobRunAttempt = jobRunAttempt
            self.taskDefinitionId = taskDefinitionId
            self.taskName = taskName
            self.lines = lines
            self.taskRunAttempt = taskRunAttempt
            self.conclusion = conclusion
        }
    }
}
