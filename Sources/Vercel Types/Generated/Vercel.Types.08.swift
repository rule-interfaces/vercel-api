import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var changes: [Vercel.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [Vercel.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [Vercel.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [Vercel.BotIdRoutes2]?
        public var conditions: [Vercel.Conditions2]?
        public var crs: Vercel.Crs?
        @Named("logHeaders")
        public var logHeaders: Vercel.Versions.LogHeaders?
        @Named("managedRules")
        public var managedRules: Vercel.ManagedRules2?
        public var rulesets: Vercel.Versions.Rulesets?

        @inline(never)
        public init(
            changes: [Vercel.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [Vercel.Ips],
            ownerId: String,
            projectKey: String,
            rules: [Vercel.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [Vercel.BotIdRoutes2]? = nil,
            conditions: [Vercel.Conditions2]? = nil,
            crs: Vercel.Crs? = nil,
            logHeaders: Vercel.Versions.LogHeaders? = nil,
            managedRules: Vercel.ManagedRules2? = nil,
            rulesets: Vercel.Versions.Rulesets? = nil
        ) {
            self.changes = changes
            self.firewallEnabled = firewallEnabled
            self.id = id
            self.ips = ips
            self.ownerId = ownerId
            self.projectKey = projectKey
            self.rules = rules
            self.updatedAt = updatedAt
            self.version = version
            self.botIdEnabled = botIdEnabled
            self.botIdRoutes = botIdRoutes
            self.conditions = conditions
            self.crs = crs
            self.logHeaders = logHeaders
            self.managedRules = managedRules
            self.rulesets = rulesets
        }
    }
}

extension Vercel.Versions.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Versions.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Vercel.Rulesets2.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Vercel.Rulesets.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.Rulesets2.coder).json(value)
                case .object(let value): try JSON.Dictionary(Vercel.Rulesets.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Versions {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension Vercel.Versions {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.Rulesets2])
        indirect case object([String: Vercel.Rulesets])
        case other(JSON)
    }
}
