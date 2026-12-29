import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case metric(Vercel.Outputs.Metric)
        indirect case formula(Vercel.Outputs.Formula)
        case other(JSON)
    }
}

extension Vercel.Outputs.Metric.Kind {
    public var description: String { rawValue }
}

extension Vercel.Outputs.Metric.Aggregation {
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

extension Vercel.Outputs.Metric {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metric
    }
}

extension Vercel.Outputs.Metric {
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

extension Vercel.Outputs.Formula.Kind {
    public var description: String { rawValue }
}

extension Vercel.Outputs.Formula {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formula
    }
}

extension Vercel.Outputs {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("metric") { return .metric(try Vercel.Outputs.Metric.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("formula") { return .formula(try Vercel.Outputs.Formula.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metric(let value): try Vercel.Outputs.Metric.coder.json(value)
                case .formula(let value): try Vercel.Outputs.Formula.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Outputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metric: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Outputs.Metric.Kind
        public var metric: String
        public var aggregation: Vercel.Outputs.Metric.Aggregation
        public var unit: String
        public var source: Vercel.Source
        public var per: String?
        public var normalize: String?

        public init(metric: String, aggregation: Vercel.Outputs.Metric.Aggregation, unit: String, source: Vercel.Source, per: String? = nil, normalize: String? = nil) {
            self.metric = metric
            self.aggregation = aggregation
            self.unit = unit
            self.source = source
            self.per = per
            self.normalize = normalize
            self.kind = .metric
        }

        private init(kind: Vercel.Outputs.Metric.Kind, metric: String, aggregation: Vercel.Outputs.Metric.Aggregation, unit: String, source: Vercel.Source, per: String?, normalize: String?) {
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

extension Vercel.Outputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Formula: Hashable, Sendable, JSON.Coded {
        public let kind: Vercel.Outputs.Formula.Kind
        @Named("dependsOn")
        public var dependsOn: [String]

        public init(dependsOn: [String]) {
            self.dependsOn = dependsOn
            self.kind = .formula
        }

        private init(kind: Vercel.Outputs.Formula.Kind, dependsOn: [String]) {
            self.kind = kind
            self.dependsOn = dependsOn
        }
    }
}
