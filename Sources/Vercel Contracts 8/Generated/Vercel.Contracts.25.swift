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
    public struct JobDefinitions: JobDefinitions.Interface, Sendable {
        public protocol Interface {
            var runs: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs { get }
            func list(
                invocationId: String,
                attempt: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List
            func get(
                invocationId: String,
                attempt: String,
                jobDefinitionId: String,
                _ query: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "job-definitions"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/invocations"
        \.invocationId
        "attempts"
        \.attempt
        "job-definitions"
        \.jobDefinitionId
        HTTP.Query.form(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Request {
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

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("jobDefinitions")
        public var jobDefinitions: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List.JobDefinitions]

        public init(jobDefinitions: [VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List.JobDefinitions]) {
            self.jobDefinitions = jobDefinitions
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("jobDefinition")
        public var jobDefinition: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get.JobDefinition

        public init(jobDefinition: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get.JobDefinition) {
            self.jobDefinition = jobDefinition
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List.JobDefinitions.Kind {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("command")].contains(json) { return .command(try String.coder.parse(json: json)) }
                if json.isString && [.string("turbo")].contains(json) { return .turbo(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .command(let value): try String.coder.json(value)
                case .turbo(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List.JobDefinitions {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case command(String)
        indirect case turbo(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinitions: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List.JobDefinitions.Kind
        public var name: String
        public var command: String
        @Named("createdAt")
        public var createdAt: Double

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.List.JobDefinitions.Kind,
            name: String,
            command: String,
            createdAt: Double
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.kind = kind
            self.name = name
            self.command = command
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get.JobDefinition.Kind {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("command")].contains(json) { return .command(try String.coder.parse(json: json)) }
                if json.isString && [.string("turbo")].contains(json) { return .turbo(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .command(let value): try String.coder.json(value)
                case .turbo(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get.JobDefinition {
    public enum Kind: Hashable, Sendable, JSON.Coded {
        indirect case command(String)
        indirect case turbo(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinition: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        @Named("invocationAttempt")
        public var invocationAttempt: Double
        @Named("jobDefinitionId")
        public var jobDefinitionId: String
        public var kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get.JobDefinition.Kind
        public var name: String
        public var command: String
        @Named("createdAt")
        public var createdAt: Double

        public init(
            invocationId: String,
            invocationAttempt: Double,
            jobDefinitionId: String,
            kind: VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Reply.Get.JobDefinition.Kind,
            name: String,
            command: String,
            createdAt: Double
        ) {
            self.invocationId = invocationId
            self.invocationAttempt = invocationAttempt
            self.jobDefinitionId = jobDefinitionId
            self.kind = kind
            self.name = name
            self.command = command
            self.createdAt = createdAt
        }
    }
}
