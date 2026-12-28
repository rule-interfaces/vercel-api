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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var taskDefinitions: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions { get }
            var taskRuns: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns { get }
            var logs: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs { get }
            func list(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List
            func get(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                runAttempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.List: HTTP.Operation {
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
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Get: HTTP.Operation {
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
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Request {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("jobRuns")
        public var jobRuns: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns]

        public init(jobRuns: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns]) {
            self.jobRuns = jobRuns
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("jobRun")
        public var jobRun: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun

        public init(jobRun: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun) {
            self.jobRun = jobRun
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") {
                    return .failed(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Failed.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("skipped") {
                    return .skipped(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Skipped.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("succeeded") {
                    return .succeeded(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Succeeded.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Succeeded.coder.json(value)
                case .failed(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Failed.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .failed
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Failed.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Succeeded)
        indirect case failed(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Failed)
        indirect case skipped(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion.Skipped)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Started: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed.Conclusion) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobRuns: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var attempt: Double
        @Named("createdAt")
        public var createdAt: Double
        public var started: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Started?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            attempt: Double,
            createdAt: Double,
            started: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Started? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.List.JobRuns.Completed? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.attempt = attempt
            self.createdAt = createdAt
            self.started = started
            self.completed = completed
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") {
                    return .failed(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Failed.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("skipped") {
                    return .skipped(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Skipped.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("succeeded") {
                    return .succeeded(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Succeeded.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Succeeded.coder.json(value)
                case .failed(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Failed.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .failed
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Failed.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Succeeded)
        indirect case failed(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Failed)
        indirect case skipped(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion.Skipped)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Started: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed.Conclusion) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobRun: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var attempt: Double
        @Named("createdAt")
        public var createdAt: Double
        public var started: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Started?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            attempt: Double,
            createdAt: Double,
            started: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Started? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Reply.Get.JobRun.Completed? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.attempt = attempt
            self.createdAt = createdAt
            self.started = started
            self.completed = completed
        }
    }
}
