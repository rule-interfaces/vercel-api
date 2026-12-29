public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleGroups: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: Vercel.RuleGroups.Action?

        public init(active: Bool, action: Vercel.RuleGroups.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension Vercel.RuleGroups.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Vercel.RuleGroups {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}
