import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetList: Hashable, Sendable, JSON.Coded {
        public var budgets: [Vercel.AiGatewayBudget]
        @Named("defaultCoveredCounts")
        public var defaultCoveredCounts: Vercel.AiGatewayBudgetList.DefaultCoveredCounts?
        @Named("nextCursor")
        public var nextCursor: String?

        public init(budgets: [Vercel.AiGatewayBudget], defaultCoveredCounts: Vercel.AiGatewayBudgetList.DefaultCoveredCounts? = nil, nextCursor: String? = nil) {
            self.budgets = budgets
            self.defaultCoveredCounts = defaultCoveredCounts
            self.nextCursor = nextCursor
        }
    }
}

extension Vercel.AiGatewayBudgetList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultCoveredCounts: Hashable, Sendable, JSON.Coded {
        @Named("api-key")
        public var apiKey: Double
        public var project: Double
        public var team: Double
        public var user: Double
        public var app: Double?

        public init(apiKey: Double, project: Double, team: Double, user: Double, app: Double? = nil) {
            self.apiKey = apiKey
            self.project = project
            self.team = team
            self.user = user
            self.app = app
        }
    }
}
