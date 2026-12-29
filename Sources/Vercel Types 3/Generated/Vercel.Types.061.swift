public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value7: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: Vercel.Value7.Action?

        public init(active: Bool, action: Vercel.Value7.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension Vercel.Value7.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Vercel.Value7 {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case other(String)
    }
}
