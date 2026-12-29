public import JSON
public import JSON_Macros

extension Vercel {
    public enum Atproto: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.Atproto.Object)
        indirect case subscription(Vercel.Atproto.Subscription)
        case other(JSON)
    }
}

extension Vercel.Atproto.Object.Enabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Vercel.Atproto.Object {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension Vercel.Atproto.Subscription.Enabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Vercel.Atproto.Subscription.SubscriptionValue.Kinds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account": .account
            case "commit": .commit
            case "identity": .identity
            case "sync": .sync
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "account"
        case .commit: "commit"
        case .identity: "identity"
        case .sync: "sync"
        case .other(let value): value
        }
    }
}

extension Vercel.Atproto.Subscription.SubscriptionValue {
    public enum Kinds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case commit
        case identity
        case sync
        case other(String)
    }
}

extension Vercel.Atproto.Subscription {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Atproto.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionValue: Hashable, Sendable, JSON.Coded {
        public var collections: [String]
        public var path: String
        public var dids: [String]?
        public var kinds: [Vercel.Atproto.Subscription.SubscriptionValue.Kinds]?

        public init(collections: [String], path: String, dids: [String]? = nil, kinds: [Vercel.Atproto.Subscription.SubscriptionValue.Kinds]? = nil) {
            self.collections = collections
            self.path = path
            self.dids = dids
            self.kinds = kinds
        }
    }
}

extension Vercel.Atproto {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) { return .subscription(try Vercel.Atproto.Subscription.coder.parse(json: json)) }
                if json.isObject && json["enabled"] == .bool(false) { return .object(try Vercel.Atproto.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.Atproto.Object.coder.json(value)
                case .subscription(let value): try Vercel.Atproto.Subscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Atproto {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let enabled: Vercel.Atproto.Object.Enabled

        public init() {
            self.enabled = .`false`
        }

        private init(enabled: Vercel.Atproto.Object.Enabled) {
            self.enabled = enabled
        }
    }
}

extension Vercel.Atproto {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public let enabled: Vercel.Atproto.Subscription.Enabled
        public var subscription: Vercel.Atproto.Subscription.SubscriptionValue

        public init(subscription: Vercel.Atproto.Subscription.SubscriptionValue) {
            self.subscription = subscription
            self.enabled = .`true`
        }

        private init(enabled: Vercel.Atproto.Subscription.Enabled, subscription: Vercel.Atproto.Subscription.SubscriptionValue) {
            self.enabled = enabled
            self.subscription = subscription
        }
    }
}
