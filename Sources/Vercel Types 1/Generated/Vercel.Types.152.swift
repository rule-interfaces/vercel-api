import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget: Hashable, Sendable, JSON.Coded {
        @Named("limitAmount")
        public var limitAmount: Double
        @Named("refreshPeriod")
        public var refreshPeriod: Vercel.Budget.RefreshPeriod
        @Named("alertThresholds")
        public var alertThresholds: [Double]?
        @Named("expiresAt")
        public var expiresAt: Double?

        public init(limitAmount: Double, refreshPeriod: Vercel.Budget.RefreshPeriod, alertThresholds: [Double]? = nil, expiresAt: Double? = nil) {
            self.limitAmount = limitAmount
            self.refreshPeriod = refreshPeriod
            self.alertThresholds = alertThresholds
            self.expiresAt = expiresAt
        }
    }
}

extension Vercel.Budget.RefreshPeriod {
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

extension Vercel.Budget {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case none
        case weekly
        case other(String)
    }
}
