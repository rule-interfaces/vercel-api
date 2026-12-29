public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: Vercel.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension Vercel.Ips.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension Vercel.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}
