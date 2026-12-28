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

extension VercelContracts8.V1.VercelCi.TaskAnalyses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func list(
                analysisId: String,
                _ query: VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks: HTTP.Interface {}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/task-analyses"
        \.analysisId
        "tasks"
        HTTP.Query.form(VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Request.ListQuery.self)
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks {
    public enum Request {}
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(cursor: String? = nil, limit: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks {
    public enum Reply {}
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tasks: [VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List.Tasks]
        public var pagination: VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List.Pagination

        public init(tasks: [VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List.Tasks], pagination: VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List.Pagination) {
            self.tasks = tasks
            self.pagination = pagination
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tasks: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("configPath")
        public var configPath: String
        @Named("recommendationReasons")
        public var recommendationReasons: [String]

        public init(name: String, configPath: String, recommendationReasons: [String]) {
            self.name = name
            self.configPath = configPath
            self.recommendationReasons = recommendationReasons
        }
    }
}

extension VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nextCursor")
        public var nextCursor: String?

        public init(nextCursor: String? = nil) {
            self.nextCursor = nextCursor
        }
    }
}
