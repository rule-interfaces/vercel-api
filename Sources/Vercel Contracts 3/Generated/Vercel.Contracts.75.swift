import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_3

extension VercelContracts3.V1.ApiKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Quota: Quota.Interface, Sendable {
        public protocol Interface {
            func update(apiKeyId: String, _ request: VercelContracts3.V1.ApiKeys.Quota.Request.Update) async throws(Vercel.Failure) -> VercelContracts3.V1.ApiKeys.Quota.Reply.Update
        }
    }
}

extension VercelContracts3.V1.ApiKeys.Quota: HTTP.Interface {}

extension VercelContracts3.V1.ApiKeys.Quota.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/api-keys"
        \.apiKeyId
        "quota"
        HTTP.Body.json(VercelContracts3.V1.ApiKeys.Quota.Request.Update.self)
    }
}

extension VercelContracts3.V1.ApiKeys.Quota {
    public enum Request {}
}

extension VercelContracts3.V1.ApiKeys.Quota.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("limitAmount")
        public var limitAmount: Double?
        @Named("includeByokInQuota")
        public var includeByokInQuota: Bool?
        @Named("refreshPeriod")
        public var refreshPeriod: VercelContracts3.V1.ApiKeys.Quota.Request.Update.RefreshPeriod?
        public var active: Bool?
        public var archived: Bool?
        @Named("alertThresholds")
        public var alertThresholds: [Double]?
        public var justification: String?

        public init(
            limitAmount: Double? = nil,
            includeByokInQuota: Bool? = nil,
            refreshPeriod: VercelContracts3.V1.ApiKeys.Quota.Request.Update.RefreshPeriod? = nil,
            active: Bool? = nil,
            archived: Bool? = nil,
            alertThresholds: [Double]? = nil,
            justification: String? = nil
        ) {
            self.limitAmount = limitAmount
            self.includeByokInQuota = includeByokInQuota
            self.refreshPeriod = refreshPeriod
            self.active = active
            self.archived = archived
            self.alertThresholds = alertThresholds
            self.justification = justification
        }
    }
}

extension VercelContracts3.V1.ApiKeys.Quota {
    public enum Reply {}
}

extension VercelContracts3.V1.ApiKeys.Quota.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: Vercel.APIKey
        public var quota: Vercel.APIKeyQuota

        public init(apiKey: Vercel.APIKey, quota: Vercel.APIKeyQuota) {
            self.apiKey = apiKey
            self.quota = quota
        }
    }
}

extension VercelContracts3.V1.ApiKeys.Quota.Request.Update.RefreshPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.ApiKeys.Quota.Request.Update {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case none
        case other(String)
    }
}
