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
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts5.V1.VercelCi {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogSearch: LogSearch.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.VercelCi.LogSearch.Reply.List
        }
    }
}

extension VercelContracts5.V1.VercelCi.LogSearch: HTTP.Interface {}

extension VercelContracts5.V1.VercelCi.LogSearch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vercel-ci/log-search"
        HTTP.Query.form(VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery.self).minimum(1, "invocation") { $0.invocation.count }.minimum(1, "level") { $0.level?.count }
    }
}

extension VercelContracts5.V1.VercelCi.LogSearch {
    public enum Request {}
}

extension VercelContracts5.V1.VercelCi.LogSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var invocation: [String]
        public var search: String
        public var level: [VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery.Level]?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(invocation: [String], search: String, level: [VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery.Level]? = nil, teamId: String? = nil, slug: String? = nil) {
            self.invocation = invocation
            self.search = search
            self.level = level
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.VercelCi.LogSearch {
    public enum Reply {}
}

extension VercelContracts5.V1.VercelCi.LogSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var invocations: [VercelContracts5.V1.VercelCi.LogSearch.Reply.List.Invocations]
        @Named("hasMore")
        public var hasMore: Bool

        public init(invocations: [VercelContracts5.V1.VercelCi.LogSearch.Reply.List.Invocations], hasMore: Bool) {
            self.invocations = invocations
            self.hasMore = hasMore
        }
    }
}

extension VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery.Level {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.VercelCi.LogSearch.Request.ListQuery {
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

extension VercelContracts5.V1.VercelCi.LogSearch.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invocations: Hashable, Sendable, JSON.Coded {
        @Named("invocationId")
        public var invocationId: String
        public var attempt: Double
        public var tasks: [Vercel.Tasks]
        public var setup: Vercel.GetVercelCiInvocationLogsReply?

        public init(invocationId: String, attempt: Double, tasks: [Vercel.Tasks], setup: Vercel.GetVercelCiInvocationLogsReply? = nil) {
            self.invocationId = invocationId
            self.attempt = attempt
            self.tasks = tasks
            self.setup = setup
        }
    }
}
