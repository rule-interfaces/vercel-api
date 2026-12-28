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
    public struct TaskAnalyses: TaskAnalyses.Interface, Sendable {
        public protocol Interface {
            var tasks: VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks { get }
            func create(
                _ query: VercelContracts8.V1.VercelCi.TaskAnalyses.Request.CreateQuery,
                _ request: VercelContracts8.V1.VercelCi.TaskAnalyses.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Create
            func get(analysisId: String, _ query: VercelContracts8.V1.VercelCi.TaskAnalyses.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Get
            func pullRequest(
                analysisId: String,
                _ query: VercelContracts8.V1.VercelCi.TaskAnalyses.Request.PullRequestQuery,
                _ request: VercelContracts8.V1.VercelCi.TaskAnalyses.Request.PullRequest
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.PullRequest
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/task-analyses"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.TaskAnalyses.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts8.V1.VercelCi.TaskAnalyses.Request.Create.self)
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/task-analyses"
        \.analysisId
        HTTP.Query.form(VercelContracts8.V1.VercelCi.TaskAnalyses.Request.GetQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.PullRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vercel-ci/task-analyses"
        \.analysisId
        "pull-request"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.TaskAnalyses.Request.PullRequestQuery.self)
        HTTP.Body.json(VercelContracts8.V1.VercelCi.TaskAnalyses.Request.PullRequest.self)
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var owner: String
        public var repo: String

        public init(owner: String, repo: String) {
            self.owner = owner
            self.repo = repo
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Request {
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

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PullRequestQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var tasks: [VercelContracts8.V1.VercelCi.TaskAnalyses.Request.PullRequest.Tasks]

        public init(tasks: [VercelContracts8.V1.VercelCi.TaskAnalyses.Request.PullRequest.Tasks]) {
            self.tasks = tasks
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("analysisId")
        public var analysisId: String
        public var status: VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Create.Status

        public init(analysisId: String, status: VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Create.Status) {
            self.analysisId = analysisId
            self.status = status
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("analysisId")
        public var analysisId: String
        public var status: VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Get.Status
        @Named("failureReason")
        public var failureReason: String?

        public init(analysisId: String, status: VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Get.Status, failureReason: String? = nil) {
            self.analysisId = analysisId
            self.status = status
            self.failureReason = failureReason
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullRequest: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("changedTaskNames")
        public var changedTaskNames: [String]

        public init(url: String, changedTaskNames: [String]) {
            self.url = url
            self.changedTaskNames = changedTaskNames
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Create.Status {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("pending")].contains(json) { return .pending(try String.coder.parse(json: json)) }
                if json.isString && [.string("completed")].contains(json) { return .completed(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pending(let value): try String.coder.json(value)
                case .completed(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case pending(String)
        indirect case completed(String)
        indirect case failed(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Get.Status {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("pending")].contains(json) { return .pending(try String.coder.parse(json: json)) }
                if json.isString && [.string("completed")].contains(json) { return .completed(try String.coder.parse(json: json)) }
                if json.isString && [.string("failed")].contains(json) { return .failed(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pending(let value): try String.coder.json(value)
                case .completed(let value): try String.coder.json(value)
                case .failed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case pending(String)
        indirect case completed(String)
        indirect case failed(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Request.PullRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("configPath")
        public var configPath: String

        public init(name: String, configPath: String) {
            self.name = name
            self.configPath = configPath
        }
    }
}
