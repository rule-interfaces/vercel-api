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
public import Vercel_Types_2

extension VercelContracts1.V1.Observability.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get
        }
    }
}

extension VercelContracts1.V1.Observability.Metrics.Schema: HTTP.Interface {}

extension VercelContracts1.V1.Observability.Metrics.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/observability/metrics/schema"
        HTTP.Query.form(VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Observability.Metrics.Schema {
    public enum Request {}
}

extension VercelContracts1.V1.Observability.Metrics.Schema.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String
        @Named("projectId")
        public var projectId: [String]?
        public var search: String?
        @Named("activeSince")
        public var activeSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?
        public var cursor: String?
        public var kind: VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery.Kind?

        public init(
            teamId: String,
            projectId: [String]? = nil,
            search: String? = nil,
            activeSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            kind: VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery.Kind? = nil
        ) {
            self.teamId = teamId
            self.projectId = projectId
            self.search = search
            self.activeSince = activeSince
            self.limit = limit
            self.cursor = cursor
            self.kind = kind
        }
    }
}

extension VercelContracts1.V1.Observability.Metrics.Schema {
    public enum Reply {}
}

extension VercelContracts1.V1.Observability.Metrics.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metrics: [VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get.Metrics]
        public var pagination: Vercel.Pagination3

        public init(metrics: [VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get.Metrics], pagination: Vercel.Pagination3) {
            self.metrics = metrics
            self.pagination = pagination
        }
    }
}

extension VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery.Kind {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Observability.Metrics.Schema.Request.GetQuery {
    public enum Kind: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case system
        case custom
    }
}

extension VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get.Metrics.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get.Metrics {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case custom
        case other(String)
    }
}

extension VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var kind: VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get.Metrics.Kind
        public var description: String
        public var unit: String
        public var aggregations: [String]
        public var dimensions: [String]

        public init(id: String, kind: VercelContracts1.V1.Observability.Metrics.Schema.Reply.Get.Metrics.Kind, description: String, unit: String, aggregations: [String], dimensions: [String]) {
            self.id = id
            self.kind = kind
            self.description = description
            self.unit = unit
            self.aggregations = aggregations
            self.dimensions = dimensions
        }
    }
}
