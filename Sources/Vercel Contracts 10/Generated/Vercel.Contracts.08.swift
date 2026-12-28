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
public import Vercel_Types_1

extension VercelContracts10.AiGateway.Budgets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Defaults: Defaults.Interface, Sendable {
        public protocol Interface {
            var list: VercelContracts10.AiGateway.Budgets.Defaults.List { get }
            func replace(
                _ query: VercelContracts10.AiGateway.Budgets.Defaults.Request.ReplaceQuery,
                _ request: VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudgetDefault
            func delete(_ query: VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults: HTTP.Interface {}

extension VercelContracts10.AiGateway.Budgets.Defaults.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ai-gateway/budgets/defaults"
        HTTP.Query.form(VercelContracts10.AiGateway.Budgets.Defaults.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.self)
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/budgets/defaults"
        HTTP.Query.form(VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults {
    public enum Request {}
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("scopeType")
        public var scopeType: VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.ScopeType
        @Named("limitAmount")
        public var limitAmount: Double
        @Named("refreshPeriod")
        public var refreshPeriod: VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.RefreshPeriod?
        @Named("alertThresholds")
        public var alertThresholds: [Double]?
        @Named("appliesTo")
        public var appliesTo: [VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.AppliesTo]?
        public var justification: String?

        public init(
            scopeType: VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.ScopeType,
            limitAmount: Double,
            refreshPeriod: VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.RefreshPeriod? = nil,
            alertThresholds: [Double]? = nil,
            appliesTo: [VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.AppliesTo]? = nil,
            justification: String? = nil
        ) {
            self.scopeType = scopeType
            self.limitAmount = limitAmount
            self.refreshPeriod = refreshPeriod
            self.alertThresholds = alertThresholds
            self.appliesTo = appliesTo
            self.justification = justification
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("scopeType")
        public var scopeType: VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery.ScopeType
        public var justification: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(scopeType: VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery.ScopeType, justification: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.scopeType = scopeType
            self.justification = justification
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.ScopeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "project": .project
            case "api-key": .apiKey
            case "user": .user
            case "app": .app
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .project: "project"
        case .apiKey: "api-key"
        case .user: "user"
        case .app: "app"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.RefreshPeriod {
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

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace.AppliesTo {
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

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace {
    public enum ScopeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case project
        case apiKey
        case user
        case app
        case other(String)
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case none
        case other(String)
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.Replace {
    public enum AppliesTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery.ScopeType {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.Budgets.Defaults.Request.DeleteQuery {
    public enum ScopeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case team
        case project
        case apiKey = "api-key"
        case user
        case app
    }
}
