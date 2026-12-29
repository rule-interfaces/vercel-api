public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips2: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: String
        public var action: Vercel.Ips2.Action
        public var id: String?
        public var notes: String?

        public init(hostname: String, ip: String, action: Vercel.Ips2.Action, id: String? = nil, notes: String? = nil) {
            self.hostname = hostname
            self.ip = ip
            self.action = action
            self.id = id
            self.notes = notes
        }
    }
}

extension Vercel.Ips2.Action {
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

extension Vercel.Ips2 {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case bypass
        case other(String)
    }
}
