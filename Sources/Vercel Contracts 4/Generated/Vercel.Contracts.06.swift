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

extension VercelContracts4.V1.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var schema: VercelContracts4.V1.Observability.Metrics.Schema { get }
            var attributes: VercelContracts4.V1.Observability.Metrics.Attributes { get }
            var metadata: VercelContracts4.V1.Observability.Metrics.Metadata { get }
            func create(
                _ query: VercelContracts4.V1.Observability.Metrics.Request.CreateQuery,
                _ request: VercelContracts4.V1.Observability.Metrics.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Reply.Create
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics: HTTP.Interface {}

extension VercelContracts4.V1.Observability.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/observability/metrics"
        HTTP.Query.form(VercelContracts4.V1.Observability.Metrics.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Observability.Metrics.Request.Create.self)
    }
}

extension VercelContracts4.V1.Observability.Metrics {
    public enum Request {}
}

extension VercelContracts4.V1.Observability.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String

        public init(teamId: String) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metrics: [String: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics]
        public var scope: VercelContracts4.V1.Observability.Metrics.Request.Create.Scope
        @Named("timeRange")
        public var timeRange: VercelContracts4.V1.Observability.Metrics.Request.Create.TimeRange
        @Named("bucketSeconds")
        public var bucketSeconds: Double?
        @Named("calendarBucket")
        public var calendarBucket: VercelContracts4.V1.Observability.Metrics.Request.Create.CalendarBucket?
        @Named("groupBy")
        public var groupBy: [String]?
        public var filter: String?
        public var formulas: [String: String]?
        public var outputs: [String]?
        @Named("rowLimit")
        public var rowLimit: Double?
        @Named("orderBy")
        public var orderBy: [VercelContracts4.V1.Observability.Metrics.Request.Create.OrderBy]?
        @Named("rowLimitPerGroup")
        public var rowLimitPerGroup: VercelContracts4.V1.Observability.Metrics.Request.Create.RowLimitPerGroup?
        @Named("seriesSelection")
        public var seriesSelection: VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection?
        public var cursor: String?

        public init(
            metrics: [String: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics],
            scope: VercelContracts4.V1.Observability.Metrics.Request.Create.Scope,
            timeRange: VercelContracts4.V1.Observability.Metrics.Request.Create.TimeRange,
            bucketSeconds: Double? = nil,
            calendarBucket: VercelContracts4.V1.Observability.Metrics.Request.Create.CalendarBucket? = nil,
            groupBy: [String]? = nil,
            filter: String? = nil,
            formulas: [String: String]? = nil,
            outputs: [String]? = nil,
            rowLimit: Double? = nil,
            orderBy: [VercelContracts4.V1.Observability.Metrics.Request.Create.OrderBy]? = nil,
            rowLimitPerGroup: VercelContracts4.V1.Observability.Metrics.Request.Create.RowLimitPerGroup? = nil,
            seriesSelection: VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection? = nil,
            cursor: String? = nil
        ) {
            self.metrics = metrics
            self.scope = scope
            self.timeRange = timeRange
            self.bucketSeconds = bucketSeconds
            self.calendarBucket = calendarBucket
            self.groupBy = groupBy
            self.filter = filter
            self.formulas = formulas
            self.outputs = outputs
            self.rowLimit = rowLimit
            self.orderBy = orderBy
            self.rowLimitPerGroup = rowLimitPerGroup
            self.seriesSelection = seriesSelection
            self.cursor = cursor
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics {
    public enum Reply {}
}

extension VercelContracts4.V1.Observability.Metrics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var summary: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Summary]
        @Named("queryId")
        public var queryId: String
        public var meta: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta
        public var series: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Series]?
        public var pagination: VercelContracts4.V1.Observability.Metrics.Reply.Create.Pagination?

        public init(
            summary: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Summary],
            queryId: String,
            meta: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta,
            series: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Series]? = nil,
            pagination: VercelContracts4.V1.Observability.Metrics.Reply.Create.Pagination? = nil
        ) {
            self.summary = summary
            self.queryId = queryId
            self.meta = meta
            self.series = series
            self.pagination = pagination
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.CalendarBucket.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.CalendarBucket {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Per.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "sum": .sum
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "p50": .p50
            case "p75": .p75
            case "p90": .p90
            case "p95": .p95
            case "p99": .p99
            case "stddev": .stddev
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .sum: "sum"
        case .avg: "avg"
        case .min: "min"
        case .max: "max"
        case .p50: "p50"
        case .p75: "p75"
        case .p90: "p90"
        case .p95: "p95"
        case .p99: "p99"
        case .stddev: "stddev"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Per {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case sum
        case avg
        case min
        case max
        case p50
        case p75
        case p90
        case p95
        case p99
        case stddev
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Unique.Aggregation {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Unique {
    public enum Aggregation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unique
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Singleton.Aggregation {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Singleton {
    public enum Aggregation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case singleton
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["aggregation"] == .string("unique") { return .unique(try VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Unique.coder.parse(json: json)) }
                if json.isObject && json["aggregation"] == .string("singleton") {
                    return .singleton(try VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Singleton.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["metric", "aggregation"]) { return .per(try VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Per.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .per(let value): try VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Per.coder.json(value)
                case .unique(let value): try VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Unique.coder.json(value)
                case .singleton(let value): try VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Singleton.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Per: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var aggregation: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Per.Aggregation
        public var per: String?
        public var normalize: String?
        public var filter: String?

        public init(
            metric: String,
            aggregation: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Per.Aggregation,
            per: String? = nil,
            normalize: String? = nil,
            filter: String? = nil
        ) {
            self.metric = metric
            self.aggregation = aggregation
            self.per = per
            self.normalize = normalize
            self.filter = filter
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unique: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public let aggregation: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Unique.Aggregation
        public var dimensions: [String]
        public var filter: String?

        public init(metric: String, dimensions: [String], filter: String? = nil) {
            self.metric = metric
            self.dimensions = dimensions
            self.filter = filter
            self.aggregation = .unique
        }

        private init(metric: String, aggregation: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Unique.Aggregation, dimensions: [String], filter: String?) {
            self.metric = metric
            self.aggregation = aggregation
            self.dimensions = dimensions
            self.filter = filter
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Singleton: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public let aggregation: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Singleton.Aggregation
        public var dimensions: [String]
        public var filter: String?

        public init(metric: String, dimensions: [String], filter: String? = nil) {
            self.metric = metric
            self.dimensions = dimensions
            self.filter = filter
            self.aggregation = .singleton
        }

        private init(metric: String, aggregation: VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Singleton.Aggregation, dimensions: [String], filter: String?) {
            self.metric = metric
            self.aggregation = aggregation
            self.dimensions = dimensions
            self.filter = filter
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.OrderBy.Direction {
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

extension VercelContracts4.V1.Observability.Metrics.Request.Create.OrderBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "approximate": .approximate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .approximate: "approximate"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.RankBy.Direction {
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

extension VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.RankBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case approximate
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankBy: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var direction: VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.RankBy.Direction

        public init(metric: String, direction: VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.RankBy.Direction) {
            self.metric = metric
            self.direction = direction
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalendarBucket: Hashable, Sendable, JSON.Coded {
        public var unit: VercelContracts4.V1.Observability.Metrics.Request.Create.CalendarBucket.Unit
        public var count: Double
        public var timezone: String

        public init(unit: VercelContracts4.V1.Observability.Metrics.Request.Create.CalendarBucket.Unit, count: Double, timezone: String) {
            self.unit = unit
            self.count = count
            self.timezone = timezone
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create {
    public enum Metrics: Hashable, Sendable, JSON.Coded {
        indirect case per(VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Per)
        indirect case unique(VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Unique)
        indirect case singleton(VercelContracts4.V1.Observability.Metrics.Request.Create.Metrics.Singleton)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderBy: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var direction: VercelContracts4.V1.Observability.Metrics.Request.Create.OrderBy.Direction

        public init(metric: String, direction: VercelContracts4.V1.Observability.Metrics.Request.Create.OrderBy.Direction) {
            self.metric = metric
            self.direction = direction
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RowLimitPerGroup: Hashable, Sendable, JSON.Coded {
        public var by: [String]
        public var limit: Double

        public init(by: [String], limit: Double) {
            self.by = by
            self.limit = limit
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeriesSelection: Hashable, Sendable, JSON.Coded {
        public var limit: Double
        @Named("rankBy")
        public var rankBy: [VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.RankBy]
        public var mode: VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.Mode?
        public var remainder: String?

        public init(
            limit: Double,
            rankBy: [VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.RankBy],
            mode: VercelContracts4.V1.Observability.Metrics.Request.Create.SeriesSelection.Mode? = nil,
            remainder: String? = nil
        ) {
            self.limit = limit
            self.rankBy = rankBy
            self.mode = mode
            self.remainder = remainder
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scope: Hashable, Sendable, JSON.Coded {
        @Named("ownerId")
        public var ownerId: String
        @Named("projectIds")
        public var projectIds: [String]?

        public init(ownerId: String, projectIds: [String]? = nil) {
            self.ownerId = ownerId
            self.projectIds = projectIds
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.start = start
            self.end = end
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "sum": .sum
            case "avg": .avg
            case "min": .min
            case "max": .max
            case "p50": .p50
            case "p75": .p75
            case "p90": .p90
            case "p95": .p95
            case "p99": .p99
            case "stddev": .stddev
            case "unique": .unique
            case "singleton": .singleton
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .sum: "sum"
        case .avg: "avg"
        case .min: "min"
        case .max: "max"
        case .p50: "p50"
        case .p75: "p75"
        case .p90: "p90"
        case .p95: "p95"
        case .p99: "p99"
        case .stddev: "stddev"
        case .unique: "unique"
        case .singleton: "singleton"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Source.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "raw": .raw
            case "aggregate": .aggregate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "raw"
        case .aggregate: "aggregate"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Source {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case aggregate
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metric
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case sum
        case avg
        case min
        case max
        case p50
        case p75
        case p90
        case p95
        case p99
        case stddev
        case unique
        case singleton
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Source.Kind
        public var sampled: Bool?

        public init(event: String, kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Source.Kind, sampled: Bool? = nil) {
            self.event = event
            self.kind = kind
            self.sampled = sampled
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Formula.Kind {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Formula {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formula
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("metric") { return .metric(try VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("formula") { return .formula(try VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Formula.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metric(let value): try VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.coder.json(value)
                case .formula(let value): try VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Formula.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metric: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Kind
        public var metric: String
        public var aggregation: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Aggregation
        public var unit: String
        public var source: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Source
        public var per: String?
        public var normalize: String?

        public init(
            metric: String,
            aggregation: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Aggregation,
            unit: String,
            source: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Source,
            per: String? = nil,
            normalize: String? = nil
        ) {
            self.metric = metric
            self.aggregation = aggregation
            self.unit = unit
            self.source = source
            self.per = per
            self.normalize = normalize
            self.kind = .metric
        }

        private init(
            kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Kind,
            metric: String,
            aggregation: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Aggregation,
            unit: String,
            source: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric.Source,
            per: String?,
            normalize: String?
        ) {
            self.kind = kind
            self.metric = metric
            self.aggregation = aggregation
            self.unit = unit
            self.source = source
            self.per = per
            self.normalize = normalize
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Formula: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Formula.Kind
        @Named("dependsOn")
        public var dependsOn: [String]

        public init(dependsOn: [String]) {
            self.dependsOn = dependsOn
            self.kind = .formula
        }

        private init(kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Formula.Kind, dependsOn: [String]) {
            self.kind = kind
            self.dependsOn = dependsOn
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "raw": .raw
            case "aggregate": .aggregate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "raw"
        case .aggregate: "aggregate"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case aggregate
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statistics: Hashable, Sendable, JSON.Coded {
        @Named("elapsedMs")
        public var elapsedMs: Double
        @Named("databaseElapsedMs")
        public var databaseElapsedMs: Double
        @Named("rowsRead")
        public var rowsRead: Double
        @Named("bytesRead")
        public var bytesRead: Double

        public init(elapsedMs: Double, databaseElapsedMs: Double, rowsRead: Double, bytesRead: Double) {
            self.elapsedMs = elapsedMs
            self.databaseElapsedMs = databaseElapsedMs
            self.rowsRead = rowsRead
            self.bytesRead = bytesRead
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case metric(VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Metric)
        indirect case formula(VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs.Formula)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var event: String
        public var kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources.Kind
        public var statistics: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources.Statistics
        public var sampled: Bool?

        public init(
            event: String,
            kind: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources.Kind,
            statistics: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources.Statistics,
            sampled: Bool? = nil
        ) {
            self.event = event
            self.kind = kind
            self.statistics = statistics
            self.sampled = sampled
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statistics: Hashable, Sendable, JSON.Coded {
        @Named("elapsedMs")
        public var elapsedMs: Double
        @Named("databaseElapsedMs")
        public var databaseElapsedMs: Double
        @Named("rowsRead")
        public var rowsRead: Double
        @Named("bytesRead")
        public var bytesRead: Double

        public init(elapsedMs: Double, databaseElapsedMs: Double, rowsRead: Double, bytesRead: Double) {
            self.elapsedMs = elapsedMs
            self.databaseElapsedMs = databaseElapsedMs
            self.rowsRead = rowsRead
            self.bytesRead = bytesRead
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExcludedIntervals: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.start = start
            self.end = end
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectiveTimeRange: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.start = start
            self.end = end
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dimensions: [String: String]
        public var values: [String: Double]
        @Named("isRemainder")
        public var isRemainder: Bool?

        public init(timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, dimensions: [String: String], values: [String: Double], isRemainder: Bool? = nil) {
            self.timestamp = timestamp
            self.dimensions = dimensions
            self.values = values
            self.isRemainder = isRemainder
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        public var dimensions: [String: String]
        public var values: [String: Double]
        @Named("isRemainder")
        public var isRemainder: Bool?

        public init(dimensions: [String: String], values: [String: Double], isRemainder: Bool? = nil) {
            self.dimensions = dimensions
            self.values = values
            self.isRemainder = isRemainder
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Reply.Create {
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

extension VercelContracts4.V1.Observability.Metrics.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var outputs: [String: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs]
        public var sources: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources]
        public var statistics: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Statistics?
        public var projects: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Projects]?
        @Named("excludedIntervals")
        public var excludedIntervals: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.ExcludedIntervals]?
        @Named("effectiveTimeRange")
        public var effectiveTimeRange: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.EffectiveTimeRange?

        public init(
            outputs: [String: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Outputs],
            sources: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Sources],
            statistics: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Statistics? = nil,
            projects: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.Projects]? = nil,
            excludedIntervals: [VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.ExcludedIntervals]? = nil,
            effectiveTimeRange: VercelContracts4.V1.Observability.Metrics.Reply.Create.Meta.EffectiveTimeRange? = nil
        ) {
            self.outputs = outputs
            self.sources = sources
            self.statistics = statistics
            self.projects = projects
            self.excludedIntervals = excludedIntervals
            self.effectiveTimeRange = effectiveTimeRange
        }
    }
}
