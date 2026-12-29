import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Budget2: Hashable, Sendable, JSON.Coded {
        @Named("limitAmount")
        public var limitAmount: Double
        @Named("refreshPeriod")
        public var refreshPeriod: Vercel.Budget2.RefreshPeriod
        @Named("alertThresholds")
        public var alertThresholds: [Double]?
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("appliesTo")
        public var appliesTo: [Vercel.Budget2.AppliesTo]?

        public init(limitAmount: Double, refreshPeriod: Vercel.Budget2.RefreshPeriod, alertThresholds: [Double]? = nil, expiresAt: Double? = nil, appliesTo: [Vercel.Budget2.AppliesTo]? = nil) {
            self.limitAmount = limitAmount
            self.refreshPeriod = refreshPeriod
            self.alertThresholds = alertThresholds
            self.expiresAt = expiresAt
            self.appliesTo = appliesTo
        }
    }
}

extension Vercel.Budget2.RefreshPeriod {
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

extension Vercel.Budget2.AppliesTo {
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

extension Vercel.Budget2 {
    public enum RefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case none
        case weekly
        case other(String)
    }
}

extension Vercel.Budget2 {
    public enum AppliesTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case user
        case other(String)
    }
}
