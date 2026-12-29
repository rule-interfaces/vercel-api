public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value6: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: String
        public var action: Vercel.Value6.Action
        public var notes: String?

        public init(hostname: String, ip: String, action: Vercel.Value6.Action, notes: String? = nil) {
            self.hostname = hostname
            self.ip = ip
            self.action = action
            self.notes = notes
        }
    }
}

extension Vercel.Value6.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "challenge": .challenge
            case "log": .log
            case "bypass": .bypass
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .challenge: "challenge"
        case .log: "log"
        case .bypass: "bypass"
        case .other(let value): value
        }
    }
}

extension Vercel.Value6 {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case bypass
        case other(String)
    }
}
