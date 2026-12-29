public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Gen.Action
        public var active: Bool

        public init(action: Vercel.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension Vercel.Gen.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Vercel.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}
