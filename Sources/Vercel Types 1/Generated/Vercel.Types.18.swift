import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudget: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var archived: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("currentByokSpend")
        public var currentByokSpend: Double
        @Named("currentSpend")
        public var currentSpend: Double
        @Named("includeByokInQuota")
        public var includeByokInQuota: Bool
        @Named("limitAmount")
        public var limitAmount: Double
        @Named("quotaEntityId")
        public var quotaEntityId: String
        @Named("refreshPeriod")
        public var refreshPeriod: Vercel.AiGatewayBudget.RefreshPeriod
        @Named("scopeId")
        public var scopeId: String
        @Named("scopeType")
        public var scopeType: Vercel.AiGatewayBudget.ScopeType
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("alertThresholds")
        public var alertThresholds: [Double]?
        @Named("expiresAt")
        public var expiresAt: Double?
        public var name: String?
        public var source: String?

        public init(
            active: Bool,
            archived: Bool,
            createdAt: Double,
            currentByokSpend: Double,
            currentSpend: Double,
            includeByokInQuota: Bool,
            limitAmount: Double,
            quotaEntityId: String,
            refreshPeriod: Vercel.AiGatewayBudget.RefreshPeriod,
            scopeId: String,
            scopeType: Vercel.AiGatewayBudget.ScopeType,
            updatedAt: Double,
            alertThresholds: [Double]? = nil,
            expiresAt: Double? = nil,
            name: String? = nil,
            source: String? = nil
        ) {
            self.active = active
            self.archived = archived
            self.createdAt = createdAt
            self.currentByokSpend = currentByokSpend
            self.currentSpend = currentSpend
            self.includeByokInQuota = includeByokInQuota
            self.limitAmount = limitAmount
            self.quotaEntityId = quotaEntityId
            self.refreshPeriod = refreshPeriod
            self.scopeId = scopeId
            self.scopeType = scopeType
            self.updatedAt = updatedAt
            self.alertThresholds = alertThresholds
            self.expiresAt = expiresAt
            self.name = name
            self.source = source
        }
    }
}

extension Vercel.AiGatewayBudget.RefreshPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "monthly": .monthly
            case "none": .none
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .monthly: "monthly"
        case .none: "none"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayBudget.ScopeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-key": .apiKey
            case "app": .app
            case "project": .project
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKey: "api-key"
        case .app: "app"
        case .project: "project"
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayBudget {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case none
        case weekly
        case other(String)
    }
}

extension Vercel.AiGatewayBudget {
    public enum ScopeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case app
        case project
        case team
        case user
        case other(String)
    }
}
