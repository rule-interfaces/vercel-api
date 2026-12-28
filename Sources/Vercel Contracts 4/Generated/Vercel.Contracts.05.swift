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

extension VercelContracts4.V1.Observability.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts4.V1.Observability.Metrics.Metadata.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get
            func replace(
                _ query: VercelContracts4.V1.Observability.Metrics.Metadata.Request.ReplaceQuery,
                _ request: VercelContracts4.V1.Observability.Metrics.Metadata.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace
            func delete(_ query: VercelContracts4.V1.Observability.Metrics.Metadata.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Delete
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata: HTTP.Interface {}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/observability/metrics/metadata"
        HTTP.Query.form(VercelContracts4.V1.Observability.Metrics.Metadata.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/observability/metrics/metadata"
        HTTP.Query.form(VercelContracts4.V1.Observability.Metrics.Metadata.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Observability.Metrics.Metadata.Request.Replace.self)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/observability/metrics/metadata"
        HTTP.Query.form(VercelContracts4.V1.Observability.Metrics.Metadata.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata {
    public enum Request {}
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String
        public var metric: String

        public init(teamId: String, metric: String) {
            self.teamId = teamId
            self.metric = metric
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String
        public var metric: String

        public init(teamId: String, metric: String) {
            self.teamId = teamId
            self.metric = metric
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var unit: VercelContracts4.V1.Observability.Metrics.Metadata.Request.Replace.Unit
        public var description: String?

        public init(unit: VercelContracts4.V1.Observability.Metrics.Metadata.Request.Replace.Unit, description: String? = nil) {
            self.unit = unit
            self.description = description
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String
        public var metric: String

        public init(teamId: String, metric: String) {
            self.teamId = teamId
            self.metric = metric
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata {
    public enum Reply {}
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metadata: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get.Metadata?

        public init(metadata: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get.Metadata? = nil) {
            self.metadata = metadata
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metadata: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace.Metadata

        public init(metadata: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace.Metadata) {
            self.metadata = metadata
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get.Metadata.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "units": .units
            case "bytes": .bytes
            case "kilobytes": .kilobytes
            case "megabytes": .megabytes
            case "gigabytes": .gigabytes
            case "terabytes": .terabytes
            case "petabytes": .petabytes
            case "nanoseconds": .nanoseconds
            case "microseconds": .microseconds
            case "milliseconds": .milliseconds
            case "seconds": .seconds
            case "minutes": .minutes
            case "hours": .hours
            case "days": .days
            case "gigabyte_hour": .gigabyteHour
            case "percent": .percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .units: "units"
        case .bytes: "bytes"
        case .kilobytes: "kilobytes"
        case .megabytes: "megabytes"
        case .gigabytes: "gigabytes"
        case .terabytes: "terabytes"
        case .petabytes: "petabytes"
        case .nanoseconds: "nanoseconds"
        case .microseconds: "microseconds"
        case .milliseconds: "milliseconds"
        case .seconds: "seconds"
        case .minutes: "minutes"
        case .hours: "hours"
        case .days: "days"
        case .gigabyteHour: "gigabyte_hour"
        case .percent: "percent"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get.Metadata {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case units
        case bytes
        case kilobytes
        case megabytes
        case gigabytes
        case terabytes
        case petabytes
        case nanoseconds
        case microseconds
        case milliseconds
        case seconds
        case minutes
        case hours
        case days
        case gigabyteHour
        case percent
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var unit: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get.Metadata.Unit
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var description: String?

        public init(metric: String, unit: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Get.Metadata.Unit, createdAt: String, updatedAt: String, description: String? = nil) {
            self.metric = metric
            self.unit = unit
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Request.Replace.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "units": .units
            case "bytes": .bytes
            case "kilobytes": .kilobytes
            case "megabytes": .megabytes
            case "gigabytes": .gigabytes
            case "terabytes": .terabytes
            case "petabytes": .petabytes
            case "nanoseconds": .nanoseconds
            case "microseconds": .microseconds
            case "milliseconds": .milliseconds
            case "seconds": .seconds
            case "minutes": .minutes
            case "hours": .hours
            case "days": .days
            case "gigabyte_hour": .gigabyteHour
            case "percent": .percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .units: "units"
        case .bytes: "bytes"
        case .kilobytes: "kilobytes"
        case .megabytes: "megabytes"
        case .gigabytes: "gigabytes"
        case .terabytes: "terabytes"
        case .petabytes: "petabytes"
        case .nanoseconds: "nanoseconds"
        case .microseconds: "microseconds"
        case .milliseconds: "milliseconds"
        case .seconds: "seconds"
        case .minutes: "minutes"
        case .hours: "hours"
        case .days: "days"
        case .gigabyteHour: "gigabyte_hour"
        case .percent: "percent"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Request.Replace {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case units
        case bytes
        case kilobytes
        case megabytes
        case gigabytes
        case terabytes
        case petabytes
        case nanoseconds
        case microseconds
        case milliseconds
        case seconds
        case minutes
        case hours
        case days
        case gigabyteHour
        case percent
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace.Metadata.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "units": .units
            case "bytes": .bytes
            case "kilobytes": .kilobytes
            case "megabytes": .megabytes
            case "gigabytes": .gigabytes
            case "terabytes": .terabytes
            case "petabytes": .petabytes
            case "nanoseconds": .nanoseconds
            case "microseconds": .microseconds
            case "milliseconds": .milliseconds
            case "seconds": .seconds
            case "minutes": .minutes
            case "hours": .hours
            case "days": .days
            case "gigabyte_hour": .gigabyteHour
            case "percent": .percent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .units: "units"
        case .bytes: "bytes"
        case .kilobytes: "kilobytes"
        case .megabytes: "megabytes"
        case .gigabytes: "gigabytes"
        case .terabytes: "terabytes"
        case .petabytes: "petabytes"
        case .nanoseconds: "nanoseconds"
        case .microseconds: "microseconds"
        case .milliseconds: "milliseconds"
        case .seconds: "seconds"
        case .minutes: "minutes"
        case .hours: "hours"
        case .days: "days"
        case .gigabyteHour: "gigabyte_hour"
        case .percent: "percent"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace.Metadata {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case units
        case bytes
        case kilobytes
        case megabytes
        case gigabytes
        case terabytes
        case petabytes
        case nanoseconds
        case microseconds
        case milliseconds
        case seconds
        case minutes
        case hours
        case days
        case gigabyteHour
        case percent
        case other(String)
    }
}

extension VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var unit: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace.Metadata.Unit
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var description: String?

        public init(metric: String, unit: VercelContracts4.V1.Observability.Metrics.Metadata.Reply.Replace.Metadata.Unit, createdAt: String, updatedAt: String, description: String? = nil) {
            self.metric = metric
            self.unit = unit
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
