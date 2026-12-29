import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetItem: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("fixedBudget")
        public var fixedBudget: Double
        public var id: String
        @Named("isActive")
        public var isActive: Bool
        @Named("notifiedAt")
        public var notifiedAt: [Double]
        @Named("previousSpend")
        public var previousSpend: [Double]
        @Named("teamId")
        public var teamId: String
        public let type: Vercel.BudgetItem.TypeValue
        @Named("pauseProjects")
        public var pauseProjects: Bool?
        public var scope: Vercel.BudgetItem.Scope?
        @Named("scopeId")
        public var scopeId: String?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("webhookId")
        public var webhookId: String?

        public init(
            createdAt: Double,
            fixedBudget: Double,
            id: String,
            isActive: Bool,
            notifiedAt: [Double],
            previousSpend: [Double],
            teamId: String,
            pauseProjects: Bool? = nil,
            scope: Vercel.BudgetItem.Scope? = nil,
            scopeId: String? = nil,
            updatedAt: Double? = nil,
            webhookId: String? = nil
        ) {
            self.createdAt = createdAt
            self.fixedBudget = fixedBudget
            self.id = id
            self.isActive = isActive
            self.notifiedAt = notifiedAt
            self.previousSpend = previousSpend
            self.teamId = teamId
            self.pauseProjects = pauseProjects
            self.scope = scope
            self.scopeId = scopeId
            self.updatedAt = updatedAt
            self.webhookId = webhookId
            self.type = .fixed
        }

        private init(
            createdAt: Double,
            fixedBudget: Double,
            id: String,
            isActive: Bool,
            notifiedAt: [Double],
            previousSpend: [Double],
            teamId: String,
            type: Vercel.BudgetItem.TypeValue,
            pauseProjects: Bool?,
            scope: Vercel.BudgetItem.Scope?,
            scopeId: String?,
            updatedAt: Double?,
            webhookId: String?
        ) {
            self.createdAt = createdAt
            self.fixedBudget = fixedBudget
            self.id = id
            self.isActive = isActive
            self.notifiedAt = notifiedAt
            self.previousSpend = previousSpend
            self.teamId = teamId
            self.type = type
            self.pauseProjects = pauseProjects
            self.scope = scope
            self.scopeId = scopeId
            self.updatedAt = updatedAt
            self.webhookId = webhookId
        }
    }
}

extension Vercel.BudgetItem.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "product": .product
            case "project": .project
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .product: "product"
        case .project: "project"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.BudgetItem.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.BudgetItem {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case product
        case project
        case team
        case other(String)
    }
}

extension Vercel.BudgetItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fixed
    }
}
