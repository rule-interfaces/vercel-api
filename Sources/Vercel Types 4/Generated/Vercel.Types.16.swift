import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Security: Hashable, Sendable, JSON.Coded {
        @Named("attackModeActiveUntil")
        public var attackModeActiveUntil: Double?
        @Named("attackModeEnabled")
        public var attackModeEnabled: Bool?
        @Named("attackModeUpdatedAt")
        public var attackModeUpdatedAt: Double?
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [Vercel.BotIdRoutes]?
        @Named("firewallBypassIps")
        public var firewallBypassIps: [String]?
        @Named("firewallConfigVersion")
        public var firewallConfigVersion: Double?
        @Named("firewallEnabled")
        public var firewallEnabled: Bool?
        @Named("firewallSeawallEnabled")
        public var firewallSeawallEnabled: Bool?
        @Named("firewallUpdatedAt")
        public var firewallUpdatedAt: Double?
        @Named("ja3Enabled")
        public var ja3Enabled: Bool?
        @Named("ja4Enabled")
        public var ja4Enabled: Bool?
        public var logHeaders: Vercel.Security.LogHeaders?
        @Named("managedRules")
        public var managedRules: Vercel.ManagedRules?
        @Named("pageIntegrityEnabled")
        public var pageIntegrityEnabled: Bool?
        public var rulesets: [String: Vercel.Rulesets]?

        public init(
            attackModeActiveUntil: Double? = nil,
            attackModeEnabled: Bool? = nil,
            attackModeUpdatedAt: Double? = nil,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [Vercel.BotIdRoutes]? = nil,
            firewallBypassIps: [String]? = nil,
            firewallConfigVersion: Double? = nil,
            firewallEnabled: Bool? = nil,
            firewallSeawallEnabled: Bool? = nil,
            firewallUpdatedAt: Double? = nil,
            ja3Enabled: Bool? = nil,
            ja4Enabled: Bool? = nil,
            logHeaders: Vercel.Security.LogHeaders? = nil,
            managedRules: Vercel.ManagedRules? = nil,
            pageIntegrityEnabled: Bool? = nil,
            rulesets: [String: Vercel.Rulesets]? = nil
        ) {
            self.attackModeActiveUntil = attackModeActiveUntil
            self.attackModeEnabled = attackModeEnabled
            self.attackModeUpdatedAt = attackModeUpdatedAt
            self.botIdEnabled = botIdEnabled
            self.botIdRoutes = botIdRoutes
            self.firewallBypassIps = firewallBypassIps
            self.firewallConfigVersion = firewallConfigVersion
            self.firewallEnabled = firewallEnabled
            self.firewallSeawallEnabled = firewallSeawallEnabled
            self.firewallUpdatedAt = firewallUpdatedAt
            self.ja3Enabled = ja3Enabled
            self.ja4Enabled = ja4Enabled
            self.logHeaders = logHeaders
            self.managedRules = managedRules
            self.pageIntegrityEnabled = pageIntegrityEnabled
            self.rulesets = rulesets
        }
    }
}

extension Vercel.Security.LogHeaders {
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

extension Vercel.Security {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}
