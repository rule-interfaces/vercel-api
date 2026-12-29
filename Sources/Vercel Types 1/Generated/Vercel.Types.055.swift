public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action4: Hashable, Sendable, JSON.Coded {
        public var mitigate: Vercel.Action4.Mitigate?

        public init(mitigate: Vercel.Action4.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension Vercel.Action4.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "challenge": .challenge
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .challenge: "challenge"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Vercel.Action4.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case other(String)
    }
}

extension Vercel.Action4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Action4.Mitigate.Action

        public init(action: Vercel.Action4.Mitigate.Action) {
            self.action = action
        }
    }
}
