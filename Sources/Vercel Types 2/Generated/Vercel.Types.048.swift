public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rulesets3: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Rulesets3.Action

        public init(action: Vercel.Rulesets3.Action) {
            self.action = action
        }
    }
}

extension Vercel.Rulesets3.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "challenge": .challenge
            case "log": .log
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .challenge: "challenge"
        case .log: "log"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension Vercel.Rulesets3 {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case allow
        case other(String)
    }
}
