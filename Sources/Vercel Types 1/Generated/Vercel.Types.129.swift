import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action5: Hashable, Sendable, JSON.Coded {
        public var mitigate: Vercel.Action5.Mitigate?

        public init(mitigate: Vercel.Action5.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension Vercel.Action5.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "challenge": .challenge
            case "deny": .deny
            case "bypass": .bypass
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .challenge: "challenge"
        case .deny: "deny"
        case .bypass: "bypass"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension Vercel.Action5.Mitigate.RateLimit.Object.Algo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_window": .fixedWindow
            case "token_bucket": .tokenBucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedWindow: "fixed_window"
        case .tokenBucket: "token_bucket"
        case .other(let value): value
        }
    }
}

extension Vercel.Action5.Mitigate.RateLimit.Object.Action.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "challenge": .challenge
            case "deny": .deny
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .challenge: "challenge"
        case .deny: "deny"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension Vercel.Action5.Mitigate.RateLimit.Object.Action {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("log"), .string("challenge"), .string("deny"), .string("rate_limit")].contains(json) {
                    return .choice(try Vercel.Action5.Mitigate.RateLimit.Object.Action.Choice.coder.parse(json: json))
                }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Vercel.Action5.Mitigate.RateLimit.Object.Action.Choice.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Action5.Mitigate.RateLimit.Object.Action {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case rateLimit
        case other(String)
    }
}

extension Vercel.Action5.Mitigate.RateLimit.Object {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension Vercel.Action5.Mitigate.RateLimit.Object {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case choice(Vercel.Action5.Mitigate.RateLimit.Object.Action.Choice)
        indirect case empty(String)
        case other(JSON)
    }
}

extension Vercel.Action5.Mitigate.RateLimit {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["algo", "window", "limit", "keys"]) { return .object(try Vercel.Action5.Mitigate.RateLimit.Object.coder.parse(json: json)) }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Action5.Mitigate.RateLimit.Object.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Action5.Mitigate.RateLimit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var algo: Vercel.Action5.Mitigate.RateLimit.Object.Algo
        public var window: Double
        public var limit: Double
        public var keys: [String]
        public var action: Vercel.Action5.Mitigate.RateLimit.Object.Action?

        public init(algo: Vercel.Action5.Mitigate.RateLimit.Object.Algo, window: Double, limit: Double, keys: [String], action: Vercel.Action5.Mitigate.RateLimit.Object.Action? = nil) {
            self.algo = algo
            self.window = window
            self.limit = limit
            self.keys = keys
            self.action = action
        }
    }
}

extension Vercel.Action5.Mitigate.Redirect {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["location", "permanent"]) { return .object(try Vercel.Action5.Mitigate.Redirect.Object.coder.parse(json: json)) }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Action5.Mitigate.Redirect.Object.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Action5.Mitigate.Redirect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var permanent: Bool

        public init(location: String, permanent: Bool) {
            self.location = location
            self.permanent = permanent
        }
    }
}

extension Vercel.Action5.Mitigate.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .empty(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Action5.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case bypass
        case rateLimit
        case redirect
        case other(String)
    }
}

extension Vercel.Action5.Mitigate {
    public enum RateLimit: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Action5.Mitigate.RateLimit.Object)
        indirect case empty(String)
        case other(JSON)
    }
}

extension Vercel.Action5.Mitigate {
    public enum Redirect: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Action5.Mitigate.Redirect.Object)
        indirect case empty(String)
        case other(JSON)
    }
}

extension Vercel.Action5.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case empty(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.Action5 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.Action5.Mitigate.Action
        @Named("rateLimit")
        public var rateLimit: Vercel.Action5.Mitigate.RateLimit?
        public var redirect: Vercel.Action5.Mitigate.Redirect?
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: Vercel.Action5.Mitigate.LogHeaders?

        public init(
            action: Vercel.Action5.Mitigate.Action,
            rateLimit: Vercel.Action5.Mitigate.RateLimit? = nil,
            redirect: Vercel.Action5.Mitigate.Redirect? = nil,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: Vercel.Action5.Mitigate.LogHeaders? = nil
        ) {
            self.action = action
            self.rateLimit = rateLimit
            self.redirect = redirect
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
        }
    }
}
