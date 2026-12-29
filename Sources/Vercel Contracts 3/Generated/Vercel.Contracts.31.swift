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
public import Vercel_Types_1
public import Vercel_Types_2

extension VercelContracts3.V1.Teams.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(
                teamId: String,
                _ query: VercelContracts3.V1.Teams.FeatureFlags.Settings.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Teams.FeatureFlags.Settings.Reply.Get
        }
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings: HTTP.Interface {}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/teams"
        \.teamId
        "feature-flags/settings"
        HTTP.Query.form(VercelContracts3.V1.Teams.FeatureFlags.Settings.Request.GetQuery.self)
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings {
    public enum Request {}
}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var slug: String?

        public init(limit: Int64? = nil, cursor: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings {
    public enum Reply {}
}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case data(VercelContracts3.V1.Teams.FeatureFlags.Settings.Reply.Get.Data)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["data", "pagination"]) { return .data(try VercelContracts3.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .data(let value): try VercelContracts3.V1.Teams.FeatureFlags.Settings.Reply.Get.Data.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Teams.FeatureFlags.Settings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: [Vercel.Data2]
        public var pagination: Vercel.Pagination5

        public init(data: [Vercel.Data2], pagination: Vercel.Pagination5) {
            self.data = data
            self.pagination = pagination
        }
    }
}
