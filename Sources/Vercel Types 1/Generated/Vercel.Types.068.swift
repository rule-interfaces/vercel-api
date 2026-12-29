import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetDefault: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("limitAmount")
        public var limitAmount: Double
        @Named("refreshPeriod")
        public var refreshPeriod: Vercel.AiGatewayBudgetDefault.RefreshPeriod
        @Named("scopeType")
        public var scopeType: Vercel.AiGatewayBudgetDefault.ScopeType
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("alertThresholds")
        public var alertThresholds: [Double]?
        @Named("appliesTo")
        public var appliesTo: [Vercel.AiGatewayBudgetDefault.AppliesTo]?

        public init(
            active: Bool,
            createdAt: Double,
            limitAmount: Double,
            refreshPeriod: Vercel.AiGatewayBudgetDefault.RefreshPeriod,
            scopeType: Vercel.AiGatewayBudgetDefault.ScopeType,
            updatedAt: Double,
            alertThresholds: [Double]? = nil,
            appliesTo: [Vercel.AiGatewayBudgetDefault.AppliesTo]? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.limitAmount = limitAmount
            self.refreshPeriod = refreshPeriod
            self.scopeType = scopeType
            self.updatedAt = updatedAt
            self.alertThresholds = alertThresholds
            self.appliesTo = appliesTo
        }
    }
}

extension Vercel.AiGatewayBudgetDefault.AppliesTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.AiGatewayBudgetDefault.RefreshPeriod {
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

extension Vercel.AiGatewayBudgetDefault.ScopeType {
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

extension Vercel.AiGatewayBudgetDefault {
    public enum AppliesTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension Vercel.AiGatewayBudgetDefault {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case none
        case weekly
        case other(String)
    }
}

extension Vercel.AiGatewayBudgetDefault {
    public enum ScopeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case app
        case project
        case team
        case user
        case other(String)
    }
}
