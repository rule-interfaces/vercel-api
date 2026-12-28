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

extension VercelContracts8.V1.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogSearch: LogSearch.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts8.V1.VercelCi.LogSearch.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.LogSearch.Reply.List
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.LogSearch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/log-search"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.LogSearch.Request.ListQuery.self).minimum(1, "invocation") { $0.invocation.count }.minimum(1, "level") { $0.level?.count }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.LogSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var invocation: [String]
        public var search: String
        public var level: [VercelContracts8.V1.VercelCi.LogSearch.Request.ListQuery.Level]?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(invocation: [String], search: String, level: [VercelContracts8.V1.VercelCi.LogSearch.Request.ListQuery.Level]? = nil, teamId: String? = nil, slug: String? = nil) {
            self.invocation = invocation
            self.search = search
            self.level = level
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var invocations: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations]
        @Named("hasMore")
        public var hasMore: Bool

        public init(invocations: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations], hasMore: Bool) {
            self.invocations = invocations
            self.hasMore = hasMore
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Request.ListQuery.Level {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Request.ListQuery {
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

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Cached.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Cached {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cached
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") {
                    return .failed(try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Failed.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("skipped") {
                    return .skipped(try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Skipped.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("succeeded") {
                    return .succeeded(try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Succeeded.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("cached") {
                    return .cached(try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Cached.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Succeeded.coder.json(value)
                case .cached(let value): try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Cached.coder.json(value)
                case .failed(let value): try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cached: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Cached.Result

        public init() {
            self.result = .cached
        }

        private init(result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Cached.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Failed.Result
        public var reason: String
        public var message: String?

        public init(reason: String, message: String? = nil) {
            self.reason = reason
            self.message = message
            self.result = .failed
        }

        private init(result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Failed.Result, reason: String, message: String?) {
            self.result = result
            self.reason = reason
            self.message = message
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Succeeded)
        indirect case cached(VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Cached)
        indirect case failed(VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Failed)
        indirect case skipped(VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion.Skipped)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks {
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

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Setup {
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

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations {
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
        public var lines: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Lines]
        @Named("taskRunAttempt")
        public var taskRunAttempt: Double?
        public var conclusion: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion?

        public init(
            jobDefinitionId: String,
            jobName: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            taskName: String,
            lines: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Lines],
            taskRunAttempt: Double? = nil,
            conclusion: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks.Conclusion? = nil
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

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Setup: Hashable, Sendable, JSON.Coded {
        public var lines: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Setup.Lines]

        public init(lines: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Setup.Lines]) {
            self.lines = lines
        }
    }
}

extension VercelContracts8.V1.VercelCi.LogSearch.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocations: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        public var tasks: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks]
        public var setup: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Setup?

        public init(
            invocationId: String,
            attempt: Double,
            tasks: [VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Tasks],
            setup: VercelContracts8.V1.VercelCi.LogSearch.Reply.List.Invocations.Setup? = nil
        ) {
            self.invocationId = invocationId
            self.attempt = attempt
            self.tasks = tasks
            self.setup = setup
        }
    }
}
