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
    public struct TaskDefinitions: TaskDefinitions.Interface, Sendable {
        public protocol Interface {
            var runs: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs { get }
            func list(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                runAttempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        HTTP.Segment.Value<String>(after: "attempts")
        HTTP.Segment.Value<String>(after: "job-definitions")
        HTTP.Segment.Value<String>(after: "runs")
        "task-definitions"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Request {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("taskDefinitions")
        public var taskDefinitions: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions]

        public init(taskDefinitions: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions]) {
            self.taskDefinitions = taskDefinitions
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Command.Kind {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Command {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case command
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.Kind {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("production")].contains(json) { return .production(try String.coder.parse(json: json)) }
                if json.isString && [.string("preview")].contains(json) { return .preview(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .production(let value): try String.coder.json(value)
                case .preview(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case production(String)
        indirect case preview(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("deployment") {
                    return .deployment(
                        try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.coder.parse(json: json)
                    )
                }
                if json.isObject && json["kind"] == .string("command") {
                    return .command(try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Command.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .command(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Command.coder.json(value)
                case .deployment(let value): try VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Command: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Command.Kind
        public var command: String

        public init(command: String) {
            self.command = command
            self.kind = .command
        }

        private init(kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Command.Kind, command: String) {
            self.kind = kind
            self.command = command
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.Kind
        @Named("projectId")
        public var projectId: String
        public var target: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.Target

        public init(projectId: String, target: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.Target) {
            self.projectId = projectId
            self.target = target
            self.kind = .deployment
        }

        private init(
            kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.Kind,
            projectId: String,
            target: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment.Target
        ) {
            self.kind = kind
            self.projectId = projectId
            self.target = target
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions {
    public enum Operation: Hashable, Sendable, JSON.Coded {
        indirect case command(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Command)
        indirect case deployment(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation.Deployment)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskDefinitions: Hashable, Sendable, JSON.Coded {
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
        public var name: String
        public var operation: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation
        @Named("dependencyTaskDefinitionIds")
        public var dependencyTaskDefinitionIds: [String]
        @Named("createdAt")
        public var createdAt: Double
        @Named("packageDirectory")
        public var packageDirectory: String?

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            jobRunAttempt: Double,
            taskDefinitionId: String,
            name: String,
            operation: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Reply.List.TaskDefinitions.Operation,
            dependencyTaskDefinitionIds: [String],
            createdAt: Double,
            packageDirectory: String? = nil
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.jobRunAttempt = jobRunAttempt
            self.taskDefinitionId = taskDefinitionId
            self.name = name
            self.operation = operation
            self.dependencyTaskDefinitionIds = dependencyTaskDefinitionIds
            self.createdAt = createdAt
            self.packageDirectory = packageDirectory
        }
    }
}
