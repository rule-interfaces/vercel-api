public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types

extension VercelContracts4.V1.Observability.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attributes: Attributes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts4.V1.Observability.Metrics.Attributes.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Attributes.Reply.List
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Attributes: HTTP.Interface {}

extension VercelContracts4.V1.Observability.Metrics.Attributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/observability/metrics/attributes"
        HTTP.Query.form(VercelContracts4.V1.Observability.Metrics.Attributes.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Attributes {
    public enum Request {}
}

extension VercelContracts4.V1.Observability.Metrics.Attributes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String
        public var metric: String
        @Named("projectId")
        public var projectId: [String]?
        public var search: String?
        @Named("activeSince")
        public var activeSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var cursor: String?

        public init(
            teamId: String,
            metric: String,
            projectId: [String]? = nil,
            search: String? = nil,
            activeSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            cursor: String? = nil
        ) {
            self.teamId = teamId
            self.metric = metric
            self.projectId = projectId
            self.search = search
            self.activeSince = activeSince
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Attributes {
    public enum Reply {}
}

extension VercelContracts4.V1.Observability.Metrics.Attributes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var attributes: [String]
        public var pagination: VercelContracts4.V1.Observability.Metrics.Attributes.Reply.List.Pagination

        public init(metric: String, attributes: [String], pagination: VercelContracts4.V1.Observability.Metrics.Attributes.Reply.List.Pagination) {
            self.metric = metric
            self.attributes = attributes
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Attributes.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("hasMore")
        public var hasMore: Bool
        @Named("nextCursor")
        public var nextCursor: String?

        public init(hasMore: Bool, nextCursor: String? = nil) {
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
