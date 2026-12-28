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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaskRuns: TaskRuns.Interface, Sendable {
        public protocol Interface {
            func list(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                runAttempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        HTTP.Segment.Value<String>(after: "attempts")
        HTTP.Segment.Value<String>(after: "job-definitions")
        HTTP.Segment.Value<String>(after: "runs")
        "task-runs"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Request {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("taskRuns")
        public var taskRuns: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns]

        public init(taskRuns: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns]) {
            self.taskRuns = taskRuns
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Succeeded.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Succeeded {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Cached.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Cached {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cached
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Failed.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Failed {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Skipped.Result {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Skipped {
    public enum Result: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipped
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["result"] == .string("failed") {
                    return .failed(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Failed.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("skipped") {
                    return .skipped(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Skipped.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("succeeded") {
                    return .succeeded(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Succeeded.coder.parse(json: json))
                }
                if json.isObject && json["result"] == .string("cached") {
                    return .cached(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Cached.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .succeeded(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Succeeded.coder.json(value)
                case .cached(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Cached.coder.json(value)
                case .failed(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Failed.coder.json(value)
                case .skipped(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Skipped.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Succeeded: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Succeeded.Result

        public init() {
            self.result = .succeeded
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Succeeded.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cached: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Cached.Result

        public init() {
            self.result = .cached
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Cached.Result) {
            self.result = result
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Failed.Result
        public var reason: String
        public var message: String?

        public init(reason: String, message: String? = nil) {
            self.reason = reason
            self.message = message
            self.result = .failed
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Failed.Result, reason: String, message: String?) {
            self.result = result
            self.reason = reason
            self.message = message
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public let result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Skipped.Result
        public var reason: String

        public init(reason: String) {
            self.reason = reason
            self.result = .skipped
        }

        private init(result: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Skipped.Result, reason: String) {
            self.result = result
            self.reason = reason
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed {
    public enum Conclusion: Hashable, Sendable, JSON.Coded {
        indirect case succeeded(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Succeeded)
        indirect case cached(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Cached)
        indirect case failed(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Failed)
        indirect case skipped(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion.Skipped)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Started: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completed: Hashable, Sendable, JSON.Coded {
        @Named("completedAt")
        public var completedAt: Double
        public var conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion

        public init(completedAt: Double, conclusion: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed.Conclusion) {
            self.completedAt = completedAt
            self.conclusion = conclusion
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentBinding: Hashable, Sendable, JSON.Coded {
        @Named("deploymentId")
        public var deploymentId: String
        @Named("deploymentCreatedAt")
        public var deploymentCreatedAt: Double
        @Named("eventAt")
        public var eventAt: Double
        @Named("readyState")
        public var readyState: String?

        public init(deploymentId: String, deploymentCreatedAt: Double, eventAt: Double, readyState: String? = nil) {
            self.deploymentId = deploymentId
            self.deploymentCreatedAt = deploymentCreatedAt
            self.eventAt = eventAt
            self.readyState = readyState
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskRuns: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        @Named("jobRunAttempt")
        public var jobRunAttempt: Double
        @Named("taskDefinitionId")
        public var taskDefinitionId: String
        public var attempt: Double
        @Named("createdAt")
        public var createdAt: Double
        public var started: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Started?
        public var completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed?
        @Named("deploymentBinding")
        public var deploymentBinding: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.DeploymentBinding?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            attempt: Double,
            createdAt: Double,
            started: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Started? = nil,
            completed: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.Completed? = nil,
            deploymentBinding: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.Reply.List.TaskRuns.DeploymentBinding? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
            self.taskDefinitionId = taskDefinitionId
            self.attempt = attempt
            self.createdAt = createdAt
            self.started = started
            self.completed = completed
            self.deploymentBinding = deploymentBinding
        }
    }
}
