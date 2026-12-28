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

extension VercelContracts10.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Budgets: Budgets.Interface, Sendable {
        public protocol Interface {
            var list: VercelContracts10.AiGateway.Budgets.List { get }
            var defaults: VercelContracts10.AiGateway.Budgets.Defaults { get }
            func replace(
                _ query: VercelContracts10.AiGateway.Budgets.Request.ReplaceQuery,
                _ request: VercelContracts10.AiGateway.Budgets.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.AiGatewayBudget
            func delete(_ query: VercelContracts10.AiGateway.Budgets.Request.DeleteQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayBudget
        }
    }
}

extension VercelContracts10.AiGateway.Budgets: HTTP.Interface {}

extension VercelContracts10.AiGateway.Budgets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ai-gateway/budgets"
        HTTP.Query.form(VercelContracts10.AiGateway.Budgets.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.Budgets.Request.Replace.self)
    }
}

extension VercelContracts10.AiGateway.Budgets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/budgets"
        HTTP.Query.form(VercelContracts10.AiGateway.Budgets.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.AiGateway.Budgets {
    public enum Request {}
}

extension VercelContracts10.AiGateway.Budgets.Request {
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

extension VercelContracts10.AiGateway.Budgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("scopeType")
        public var scopeType: VercelContracts10.AiGateway.Budgets.Request.Replace.ScopeType
        @Named("projectId")
        public var projectId: String?
        @Named("userId")
        public var userId: String?
        @Named("appId")
        public var appId: String?
        @Named("limitAmount")
        public var limitAmount: Double?
        @Named("increaseBy")
        public var increaseBy: Double?
        @Named("refreshPeriod")
        public var refreshPeriod: VercelContracts10.AiGateway.Budgets.Request.Replace.RefreshPeriod?
        @Named("includeByokInQuota")
        public var includeByokInQuota: Bool?
        @Named("alertThresholds")
        public var alertThresholds: [Double]?
        public var justification: String?

        public init(
            scopeType: VercelContracts10.AiGateway.Budgets.Request.Replace.ScopeType,
            projectId: String? = nil,
            userId: String? = nil,
            appId: String? = nil,
            limitAmount: Double? = nil,
            increaseBy: Double? = nil,
            refreshPeriod: VercelContracts10.AiGateway.Budgets.Request.Replace.RefreshPeriod? = nil,
            includeByokInQuota: Bool? = nil,
            alertThresholds: [Double]? = nil,
            justification: String? = nil
        ) {
            self.scopeType = scopeType
            self.projectId = projectId
            self.userId = userId
            self.appId = appId
            self.limitAmount = limitAmount
            self.increaseBy = increaseBy
            self.refreshPeriod = refreshPeriod
            self.includeByokInQuota = includeByokInQuota
            self.alertThresholds = alertThresholds
            self.justification = justification
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("scopeType")
        public var scopeType: VercelContracts10.AiGateway.Budgets.Request.DeleteQuery.ScopeType
        @Named("projectId")
        public var projectId: String?
        @Named("userId")
        public var userId: String?
        @Named("appId")
        public var appId: String?
        public var justification: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            scopeType: VercelContracts10.AiGateway.Budgets.Request.DeleteQuery.ScopeType,
            projectId: String? = nil,
            userId: String? = nil,
            appId: String? = nil,
            justification: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.scopeType = scopeType
            self.projectId = projectId
            self.userId = userId
            self.appId = appId
            self.justification = justification
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Request.Replace.ScopeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "project": .project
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
        case .user: "user"
        case .app: "app"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.AiGateway.Budgets.Request.Replace.RefreshPeriod {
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

extension VercelContracts10.AiGateway.Budgets.Request.Replace {
    public enum ScopeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case project
        case user
        case app
        case other(String)
    }
}

extension VercelContracts10.AiGateway.Budgets.Request.Replace {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case none
        case other(String)
    }
}

extension VercelContracts10.AiGateway.Budgets.Request.DeleteQuery.ScopeType {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.Budgets.Request.DeleteQuery {
    public enum ScopeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case team
        case project
        case user
        case app
    }
}
