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
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts5.V2.Observability.Schema.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Observability.Schema.Reply.Get
            func list(metricId: String, _ query: VercelContracts5.V2.Observability.Schema.Request.ListQuery) async throws(Vercel.Failure) -> [VercelContracts5.V2.Observability.Schema.Reply.List]
        }
    }
}

extension VercelContracts5.V2.Observability.Schema: HTTP.Interface {}

extension VercelContracts5.V2.Observability.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/observability/schema"
        HTTP.Query.form(VercelContracts5.V2.Observability.Schema.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Observability.Schema.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/observability/schema"
        \.metricId
        HTTP.Query.form(VercelContracts5.V2.Observability.Schema.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Observability.Schema {
    public enum Request {}
}

extension VercelContracts5.V2.Observability.Schema.Request {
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

extension VercelContracts5.V2.Observability.Schema.Request {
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

extension VercelContracts5.V2.Observability.Schema {
    public enum Reply {}
}

extension VercelContracts5.V2.Observability.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metrics: [VercelContracts5.V2.Observability.Schema.Reply.Get.Metrics]

        public init(metrics: [VercelContracts5.V2.Observability.Schema.Reply.Get.Metrics]) {
            self.metrics = metrics
        }
    }
}

extension VercelContracts5.V2.Observability.Schema.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String]
        @Named("defaultAggregation")
        public var defaultAggregation: String
        public var description: String
        public var dimensions: [VercelContracts5.V2.Observability.Schema.Reply.List.Dimensions]
        public var id: String
        public var unit: String

        public init(aggregations: [String], defaultAggregation: String, description: String, dimensions: [VercelContracts5.V2.Observability.Schema.Reply.List.Dimensions], id: String, unit: String) {
            self.aggregations = aggregations
            self.defaultAggregation = defaultAggregation
            self.description = description
            self.dimensions = dimensions
            self.id = id
            self.unit = unit
        }
    }
}

extension VercelContracts5.V2.Observability.Schema.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String

        public init(description: String, id: String) {
            self.description = description
            self.id = id
        }
    }
}

extension VercelContracts5.V2.Observability.Schema.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var name: String
        public var description: String?

        public init(label: String, name: String, description: String? = nil) {
            self.label = label
            self.name = name
            self.description = description
        }
    }
}
