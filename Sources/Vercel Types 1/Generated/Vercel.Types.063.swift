import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definition2: Hashable, Sendable, JSON.Coded {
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
        public var operation: Vercel.Definition2.Operation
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
            operation: Vercel.Definition2.Operation,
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

extension Vercel.Definition2.Operation.Command.Kind {
    public var description: String { rawValue }
}

extension Vercel.Definition2.Operation.Command {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case command
    }
}

extension Vercel.Definition2.Operation.Deployment.Kind {
    public var description: String { rawValue }
}

extension Vercel.Definition2.Operation.Deployment.Target {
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

extension Vercel.Definition2.Operation.Deployment {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}

extension Vercel.Definition2.Operation.Deployment {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case production(String)
        indirect case preview(String)
        case other(JSON)
    }
}

extension Vercel.Definition2.Operation {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("deployment") { return .deployment(try Vercel.Definition2.Operation.Deployment.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("command") { return .command(try Vercel.Definition2.Operation.Command.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .command(let value): try Vercel.Definition2.Operation.Command.coder.json(value)
                case .deployment(let value): try Vercel.Definition2.Operation.Deployment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Definition2.Operation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Command: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Definition2.Operation.Command.Kind
        public var command: String

        public init(command: String) {
            self.command = command
            self.kind = .command
        }

        private init(kind: Vercel.Definition2.Operation.Command.Kind, command: String) {
            self.kind = kind
            self.command = command
        }
    }
}

extension Vercel.Definition2.Operation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Definition2.Operation.Deployment.Kind
        @Named("projectId")
        public var projectId: String
        public var target: Vercel.Definition2.Operation.Deployment.Target

        public init(projectId: String, target: Vercel.Definition2.Operation.Deployment.Target) {
            self.projectId = projectId
            self.target = target
            self.kind = .deployment
        }

        private init(kind: Vercel.Definition2.Operation.Deployment.Kind, projectId: String, target: Vercel.Definition2.Operation.Deployment.Target) {
            self.kind = kind
            self.projectId = projectId
            self.target = target
        }
    }
}

extension Vercel.Definition2 {
    public enum Operation: Hashable, Sendable, JSON.Coded {
        indirect case command(Vercel.Definition2.Operation.Command)
        indirect case deployment(Vercel.Definition2.Operation.Deployment)
        case other(JSON)
    }
}
