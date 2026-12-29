import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_3

extension VercelContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            var quota: VercelContracts3.V1.ApiKeys.Quota { get }
            func create(_ request: VercelContracts3.V1.ApiKeys.Request.Create) async throws(Vercel.Failure) -> VercelContracts3.V1.ApiKeys.Reply.Create
        }
    }
}

extension VercelContracts3.V1.ApiKeys: HTTP.Interface {}

extension VercelContracts3.V1.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/api-keys"
        HTTP.Body.json(VercelContracts3.V1.ApiKeys.Request.Create.self)
    }
}

extension VercelContracts3.V1.ApiKeys {
    public enum Request {}
}

extension VercelContracts3.V1.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var purpose: String
        @Named("projectId")
        public var projectId: String?
        public var name: String?
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("aiGatewayQuota")
        public var aiGatewayQuota: VercelContracts3.V1.ApiKeys.Request.Create.AiGatewayQuota?
        public var metadata: JSON?

        public init(
            purpose: String,
            projectId: String? = nil,
            name: String? = nil,
            expiresAt: Double? = nil,
            aiGatewayQuota: VercelContracts3.V1.ApiKeys.Request.Create.AiGatewayQuota? = nil,
            metadata: JSON? = nil
        ) {
            self.purpose = purpose
            self.projectId = projectId
            self.name = name
            self.expiresAt = expiresAt
            self.aiGatewayQuota = aiGatewayQuota
            self.metadata = metadata
        }
    }
}

extension VercelContracts3.V1.ApiKeys {
    public enum Reply {}
}

extension VercelContracts3.V1.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiKeyString")
        public var apiKeyString: String
        @Named("apiKey")
        public var apiKey: Vercel.APIKey

        public init(apiKeyString: String, apiKey: Vercel.APIKey) {
            self.apiKeyString = apiKeyString
            self.apiKey = apiKey
        }
    }
}

extension VercelContracts3.V1.ApiKeys.Request.Create.AiGatewayQuota.RefreshPeriod {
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

extension VercelContracts3.V1.ApiKeys.Request.Create.AiGatewayQuota {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case none
        case other(String)
    }
}

extension VercelContracts3.V1.ApiKeys.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayQuota: Hashable, Sendable, JSON.Coded {
        @Named("limitAmount")
        public var limitAmount: Double
        @Named("includeByokInQuota")
        public var includeByokInQuota: Bool?
        @Named("refreshPeriod")
        public var refreshPeriod: VercelContracts3.V1.ApiKeys.Request.Create.AiGatewayQuota.RefreshPeriod?
        @Named("alertThresholds")
        public var alertThresholds: [Double]?

        public init(
            limitAmount: Double,
            includeByokInQuota: Bool? = nil,
            refreshPeriod: VercelContracts3.V1.ApiKeys.Request.Create.AiGatewayQuota.RefreshPeriod? = nil,
            alertThresholds: [Double]? = nil
        ) {
            self.limitAmount = limitAmount
            self.includeByokInQuota = includeByokInQuota
            self.refreshPeriod = refreshPeriod
            self.alertThresholds = alertThresholds
        }
    }
}
