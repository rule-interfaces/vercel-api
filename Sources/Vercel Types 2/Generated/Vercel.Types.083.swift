public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Mitigate.Action

        public init(action: Vercel.Mitigate.Action) {
            self.action = action
        }
    }
}

extension Vercel.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Vercel.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case other(String)
    }
}
