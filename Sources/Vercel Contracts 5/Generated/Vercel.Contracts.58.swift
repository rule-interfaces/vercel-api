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

extension VercelContracts5.V2.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(_ query: VercelContracts5.V2.Observability.Query.Request.CreateQuery, _ request: VercelContracts5.V2.Observability.Query.Request.Create) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.V2.Observability.Query: HTTP.Interface {}

extension VercelContracts5.V2.Observability.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/observability/query"
        HTTP.Query.form(VercelContracts5.V2.Observability.Query.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Observability.Query.Request.Create.self)
    }
}

extension VercelContracts5.V2.Observability.Query {
    public enum Request {}
}

extension VercelContracts5.V2.Observability.Query.Request {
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

extension VercelContracts5.V2.Observability.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var scope: JSON
        public var aggregation: String?
        @Named("groupBy")
        public var groupBy: [String]?
        public var filter: String?
        public var limit: Double?
        @Named("orderBy")
        public var orderBy: String?
        @Named("orderDirection")
        public var orderDirection: VercelContracts5.V2.Observability.Query.Request.Create.OrderDirection?
        public var granularity: JSON?
        @Named("startTime")
        public var startTime: String?
        @Named("endTime")
        public var endTime: String?
        @Named("bucketTimezone")
        public var bucketTimezone: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            metric: String,
            scope: JSON,
            aggregation: String? = nil,
            groupBy: [String]? = nil,
            filter: String? = nil,
            limit: Double? = nil,
            orderBy: String? = nil,
            orderDirection: VercelContracts5.V2.Observability.Query.Request.Create.OrderDirection? = nil,
            granularity: JSON? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            bucketTimezone: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.metric = metric
            self.scope = scope
            self.aggregation = aggregation
            self.groupBy = groupBy
            self.filter = filter
            self.limit = limit
            self.orderBy = orderBy
            self.orderDirection = orderDirection
            self.granularity = granularity
            self.startTime = startTime
            self.endTime = endTime
            self.bucketTimezone = bucketTimezone
            self.additional = additional
        }
    }
}

extension VercelContracts5.V2.Observability.Query.Request.Create.OrderDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V2.Observability.Query.Request.Create {
    public enum OrderDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
