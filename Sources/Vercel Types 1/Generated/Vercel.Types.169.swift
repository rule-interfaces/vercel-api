import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: Vercel.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(active: Bool, action: Vercel.AiBots.Action? = nil, updatedAt: String? = nil, userId: String? = nil, username: String? = nil) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension Vercel.AiBots.Action {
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

extension Vercel.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}
