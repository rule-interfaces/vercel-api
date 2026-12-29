import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts4.V1.Security.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TeamConfig: TeamConfig.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts4.V1.Security.Firewall.TeamConfig.Projects { get }
            func get(_ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetSecurityFirewallConfigReply
            func replace(
                _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.ReplaceQuery,
                _ request: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.PutFirewallConfigReply
            func update(
                _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody
            ) async throws(Vercel.Failure) -> Vercel.Versions
            func get(configVersion: String, _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.GetConfigVersionQuery) async throws(Vercel.Failure) -> Vercel.Versions
            func update(
                configVersion: String,
                _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionQuery,
                _ request: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody
            ) async throws(Vercel.Failure) -> Vercel.Versions
            func delete(configVersion: String, _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.DeleteQuery) async throws(Vercel.Failure) -> String
            func activate(configVersion: String, _ query: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.ActivateQuery) async throws(Vercel.Failure) -> Vercel.Versions
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig: HTTP.Interface {}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/team-config"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/security/firewall/team-config"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.UpdateQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/security/firewall/team-config"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.GetConfigVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/security/firewall/team-config/projects")
        "v1/security/firewall/team-config"
        \.configVersion
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.GetConfigVersionQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.UpdateConfigVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/security/firewall/team-config"
        \.configVersion
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/security/firewall/team-config"
        \.configVersion
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/firewall/team-config"
        \.configVersion
        "activate"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.ActivateQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig {
    public enum Request {}
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        @Named("managedRules")
        public var managedRules: [String: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules]?
        public var crs: Vercel.Crs2?
        public var rules: [VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules]?
        public var rulesets: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets?
        public var ips: [Vercel.Ips2]?
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.LogHeaders?

        public init(
            firewallEnabled: Bool,
            managedRules: [String: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules]? = nil,
            crs: Vercel.Crs2? = nil,
            rules: [VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules]? = nil,
            rulesets: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets? = nil,
            ips: [Vercel.Ips2]? = nil,
            botIdEnabled: Bool? = nil,
            logHeaders: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.LogHeaders? = nil
        ) {
            self.firewallEnabled = firewallEnabled
            self.managedRules = managedRules
            self.crs = crs
            self.rules = rules
            self.rulesets = rulesets
            self.ips = ips
            self.botIdEnabled = botIdEnabled
            self.logHeaders = logHeaders
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    public enum UpdateQueryBody: Hashable, Sendable, JSON.Coded {
        indirect case rulesetsInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsInsert)
        indirect case rulesetsUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsUpdate)
        indirect case rulesetsRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsRemove)
        indirect case rulesetsPriority(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsPriority)
        indirect case conditionsInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsInsert)
        indirect case conditionsUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsUpdate)
        indirect case conditionsRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsRemove)
        indirect case firewallEnabled(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.FirewallEnabled)
        indirect case rulesInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesInsert)
        indirect case rulesUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesUpdate)
        indirect case rulesRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesRemove)
        indirect case rulesPriority(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesPriority)
        indirect case crsUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate)
        indirect case crsDisable(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsDisable)
        indirect case ipInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpInsert)
        indirect case ipUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpUpdate)
        indirect case ipRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpRemove)
        indirect case managedRulesUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate)
        indirect case managedRuleGroupUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate)
        indirect case botIdToggle(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.BotIdToggle)
        indirect case logHeadersUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.LogHeadersUpdate)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConfigVersionQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateConfigVersionQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    public enum UpdateConfigVersionBody: Hashable, Sendable, JSON.Coded {
        indirect case rulesetsInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsInsert)
        indirect case rulesetsUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsUpdate)
        indirect case rulesetsRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsRemove)
        indirect case rulesetsPriority(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsPriority)
        indirect case conditionsInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsInsert)
        indirect case conditionsUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsUpdate)
        indirect case conditionsRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsRemove)
        indirect case firewallEnabled(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.FirewallEnabled)
        indirect case rulesInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesInsert)
        indirect case rulesUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesUpdate)
        indirect case rulesRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesRemove)
        indirect case rulesPriority(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesPriority)
        indirect case crsUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate)
        indirect case crsDisable(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsDisable)
        indirect case ipInsert(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpInsert)
        indirect case ipUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpUpdate)
        indirect case ipRemove(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpRemove)
        indirect case managedRulesUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate)
        indirect case managedRuleGroupUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate)
        indirect case botIdToggle(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.BotIdToggle)
        indirect case logHeadersUpdate(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.LogHeadersUpdate)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ActivateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.RuleGroups.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "challenge": .challenge
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .challenge: "challenge"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.RuleGroups {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleGroups: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.RuleGroups.Action?

        public init(active: Bool? = nil, action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.RuleGroups.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Action {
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

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Algo {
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

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action.Choice {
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

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("log"), .string("challenge"), .string("deny"), .string("rate_limit")].contains(json) {
                    return .choice(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case rateLimit
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["algo", "window", "limit", "keys"]) {
                    return .object(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Algo
        public var window: Double
        public var limit: Double
        public var keys: [String]
        public var action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action?

        public init(
            algo: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Algo,
            window: Double,
            limit: Double,
            keys: [String],
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object.Action? = nil
        ) {
            self.algo = algo
            self.window = window
            self.limit = limit
            self.keys = keys
            self.action = action
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Redirect {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["location", "permanent"]) {
                    return .object(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Redirect.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Redirect.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Redirect {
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

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate {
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

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate {
    public enum RateLimit: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate {
    public enum Redirect: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Redirect.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Action
        @Named("rateLimit")
        public var rateLimit: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Redirect?
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.LogHeaders?

        public init(
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Action,
            rateLimit: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.Redirect? = nil,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate.LogHeaders? = nil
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

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.ValidationErrors {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate?

        public init(mitigate: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets.List.ValidationErrors {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets.List {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Vercel.Rulesets3.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(Vercel.Rulesets3.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup2]
        public var id: String?
        public var description: String?
        public var action: Vercel.Action4?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets.List.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup2],
            id: String? = nil,
            description: String? = nil,
            action: Vercel.Action4? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets.List.ValidationErrors? = nil
        ) {
            self.name = name
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.description = description
            self.action = action
            self.valid = valid
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.Action?
        @Named("ruleGroups")
        public var ruleGroups: [String: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.RuleGroups]?

        public init(
            active: Bool,
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.Action? = nil,
            ruleGroups: [String: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.ManagedRules.RuleGroups]? = nil
        ) {
            self.active = active
            self.action = action
            self.ruleGroups = ruleGroups
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup2]
        public var action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action
        public var id: String?
        public var description: String?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup2],
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.Action,
            id: String? = nil,
            description: String? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rules.ValidationErrors? = nil
        ) {
            self.name = name
            self.active = active
            self.conditionGroup = conditionGroup
            self.action = action
            self.id = id
            self.description = description
            self.valid = valid
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace.Rulesets.List])
        indirect case object([String: Vercel.Rulesets3])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.Replace {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsInsert = "rulesets.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsUpdate = "rulesets.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsRemove = "rulesets.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsPriority.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsPriority {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsPriority = "rulesets.priority"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionsInsert = "conditions.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionsUpdate = "conditions.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionsRemove = "conditions.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.FirewallEnabled.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.FirewallEnabled {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case firewallEnabled
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesInsert = "rules.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesUpdate = "rules.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesRemove = "rules.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesPriority.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesPriority {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesPriority = "rules.priority"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sd": .sd
            case "ma": .ma
            case "lfi": .lfi
            case "rfi": .rfi
            case "rce": .rce
            case "php": .php
            case "gen": .gen
            case "xss": .xss
            case "sqli": .sqli
            case "sf": .sf
            case "java": .java
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sd: "sd"
        case .ma: "ma"
        case .lfi: "lfi"
        case .rfi: "rfi"
        case .rce: "rce"
        case .php: "php"
        case .gen: "gen"
        case .xss: "xss"
        case .sqli: "sqli"
        case .sf: "sf"
        case .java: "java"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsUpdate = "crs.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sd
        case ma
        case lfi
        case rfi
        case rce
        case php
        case gen
        case xss
        case sqli
        case sf
        case java
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsDisable.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsDisable {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsDisable = "crs.disable"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipInsert = "ip.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipUpdate = "ip.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipRemove = "ip.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai_bots": .aiBots
            case "bot_filter": .botFilter
            case "bot_protection": .botProtection
            case "traffic_sources": .trafficSources
            case "vercel_ruleset": .vercelRuleset
            case "owasp": .owasp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiBots: "ai_bots"
        case .botFilter: "bot_filter"
        case .botProtection: "bot_protection"
        case .trafficSources: "traffic_sources"
        case .vercelRuleset: "vercel_ruleset"
        case .owasp: "owasp"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRulesUpdate = "managedRules.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiBots
        case botFilter
        case botProtection
        case trafficSources
        case vercelRuleset
        case owasp
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai_bots": .aiBots
            case "bot_filter": .botFilter
            case "bot_protection": .botProtection
            case "traffic_sources": .trafficSources
            case "vercel_ruleset": .vercelRuleset
            case "owasp": .owasp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiBots: "ai_bots"
        case .botFilter: "bot_filter"
        case .botProtection: "bot_protection"
        case .trafficSources: "traffic_sources"
        case .vercelRuleset: "vercel_ruleset"
        case .owasp: "owasp"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRuleGroupUpdate = "managedRuleGroup.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiBots
        case botFilter
        case botProtection
        case trafficSources
        case vercelRuleset
        case owasp
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.BotIdToggle.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.BotIdToggle {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case botIdToggle = "botId.toggle"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.LogHeadersUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.LogHeadersUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logHeadersUpdate = "logHeaders.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("rulesets.update") {
                    return .rulesetsUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesets.priority") {
                    return .rulesetsPriority(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsPriority.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("conditions.update") {
                    return .conditionsUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.update") {
                    return .rulesUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.priority") {
                    return .rulesPriority(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesPriority.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.update") {
                    return .crsUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.update") {
                    return .ipUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("managedRules.update") {
                    return .managedRulesUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("managedRuleGroup.update") {
                    return .managedRuleGroupUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesets.insert") {
                    return .rulesetsInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesets.remove") {
                    return .rulesetsRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("conditions.insert") {
                    return .conditionsInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("conditions.remove") {
                    return .conditionsRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("firewallEnabled") {
                    return .firewallEnabled(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.FirewallEnabled.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.insert") {
                    return .rulesInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.remove") {
                    return .rulesRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.insert") {
                    return .ipInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.remove") {
                    return .ipRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("botId.toggle") {
                    return .botIdToggle(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.BotIdToggle.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.disable") {
                    return .crsDisable(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsDisable.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("logHeaders.update") {
                    return .logHeadersUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.LogHeadersUpdate.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetsInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsInsert.coder.json(value)
                case .rulesetsUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsUpdate.coder.json(value)
                case .rulesetsRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsRemove.coder.json(value)
                case .rulesetsPriority(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsPriority.coder.json(value)
                case .conditionsInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsInsert.coder.json(value)
                case .conditionsUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsUpdate.coder.json(value)
                case .conditionsRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsRemove.coder.json(value)
                case .firewallEnabled(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.FirewallEnabled.coder.json(value)
                case .rulesInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesInsert.coder.json(value)
                case .rulesUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesUpdate.coder.json(value)
                case .rulesRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesRemove.coder.json(value)
                case .rulesPriority(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesPriority.coder.json(value)
                case .crsUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.coder.json(value)
                case .crsDisable(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsDisable.coder.json(value)
                case .ipInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpInsert.coder.json(value)
                case .ipUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpUpdate.coder.json(value)
                case .ipRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpRemove.coder.json(value)
                case .managedRulesUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.coder.json(value)
                case .managedRuleGroupUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.coder.json(value)
                case .botIdToggle(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.BotIdToggle.coder.json(value)
                case .logHeadersUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.LogHeadersUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsInsert.Action
        public var value: Vercel.Value8
        public var id: String?

        public init(value: Vercel.Value8, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .rulesetsInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsInsert.Action, value: Vercel.Value8, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsUpdate.Action
        public var id: String
        public var value: Vercel.Value8

        public init(id: String, value: Vercel.Value8) {
            self.id = id
            self.value = value
            self.action = .rulesetsUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsUpdate.Action, id: String, value: Vercel.Value8) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesetsRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsPriority: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsPriority.Action
        public var id: String
        public var value: Double

        public init(id: String, value: Double) {
            self.id = id
            self.value = value
            self.action = .rulesetsPriority
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesetsPriority.Action, id: String, value: Double) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionsInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsInsert.Action
        public var value: Vercel.Value9
        public var id: String?

        public init(value: Vercel.Value9, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .conditionsInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsInsert.Action, value: Vercel.Value9, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsUpdate.Action
        public var id: String
        public var value: Vercel.Value9

        public init(id: String, value: Vercel.Value9) {
            self.id = id
            self.value = value
            self.action = .conditionsUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsUpdate.Action, id: String, value: Vercel.Value9) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionsRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .conditionsRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ConditionsRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallEnabled: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.FirewallEnabled.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .firewallEnabled
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.FirewallEnabled.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesInsert.Action
        public var value: Vercel.Value4
        public var id: String?

        public init(value: Vercel.Value4, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .rulesInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesInsert.Action, value: Vercel.Value4, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesUpdate.Action
        public var id: String
        public var value: Vercel.Value5

        public init(id: String, value: Vercel.Value5) {
            self.id = id
            self.value = value
            self.action = .rulesUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesUpdate.Action, id: String, value: Vercel.Value5) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesPriority: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesPriority.Action
        public var id: String
        public var value: Double

        public init(id: String, value: Double) {
            self.id = id
            self.value = value
            self.action = .rulesPriority
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.RulesPriority.Action, id: String, value: Double) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.Id
        public var value: Vercel.Sd

        public init(id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.Id, value: Vercel.Sd) {
            self.id = id
            self.value = value
            self.action = .crsUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsUpdate.Id,
            value: Vercel.Sd
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsDisable: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsDisable.Action
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .crsDisable
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.CrsDisable.Action, id: String?, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpInsert.Action
        public var value: Vercel.Value6
        public var id: String?

        public init(value: Vercel.Value6, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .ipInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpInsert.Action, value: Vercel.Value6, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpUpdate.Action
        public var id: String
        public var value: Vercel.Value6

        public init(id: String, value: Vercel.Value6) {
            self.id = id
            self.value = value
            self.action = .ipUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpUpdate.Action, id: String, value: Vercel.Value6) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .ipRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.IpRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.Id
        public var value: Vercel.Value7

        public init(id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.Id, value: Vercel.Value7) {
            self.id = id
            self.value = value
            self.action = .managedRulesUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRulesUpdate.Id,
            value: Vercel.Value7
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRuleGroupUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.Id
        public var value: [String: Vercel.Value7]

        public init(id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.Id, value: [String: Vercel.Value7]) {
            self.id = id
            self.value = value
            self.action = .managedRuleGroupUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.ManagedRuleGroupUpdate.Id,
            value: [String: Vercel.Value7]
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdToggle: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.BotIdToggle.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .botIdToggle
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.BotIdToggle.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogHeadersUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.LogHeadersUpdate.Action
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .logHeadersUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateQueryBody.LogHeadersUpdate.Action, id: String?, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsInsert = "rulesets.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsUpdate = "rulesets.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsRemove = "rulesets.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsPriority.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsPriority {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetsPriority = "rulesets.priority"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionsInsert = "conditions.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionsUpdate = "conditions.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conditionsRemove = "conditions.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.FirewallEnabled.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.FirewallEnabled {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case firewallEnabled
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesInsert = "rules.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesUpdate = "rules.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesRemove = "rules.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesPriority.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesPriority {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesPriority = "rules.priority"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sd": .sd
            case "ma": .ma
            case "lfi": .lfi
            case "rfi": .rfi
            case "rce": .rce
            case "php": .php
            case "gen": .gen
            case "xss": .xss
            case "sqli": .sqli
            case "sf": .sf
            case "java": .java
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sd: "sd"
        case .ma: "ma"
        case .lfi: "lfi"
        case .rfi: "rfi"
        case .rce: "rce"
        case .php: "php"
        case .gen: "gen"
        case .xss: "xss"
        case .sqli: "sqli"
        case .sf: "sf"
        case .java: "java"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsUpdate = "crs.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sd
        case ma
        case lfi
        case rfi
        case rce
        case php
        case gen
        case xss
        case sqli
        case sf
        case java
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsDisable.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsDisable {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsDisable = "crs.disable"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipInsert = "ip.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipUpdate = "ip.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipRemove = "ip.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai_bots": .aiBots
            case "bot_filter": .botFilter
            case "bot_protection": .botProtection
            case "traffic_sources": .trafficSources
            case "vercel_ruleset": .vercelRuleset
            case "owasp": .owasp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiBots: "ai_bots"
        case .botFilter: "bot_filter"
        case .botProtection: "bot_protection"
        case .trafficSources: "traffic_sources"
        case .vercelRuleset: "vercel_ruleset"
        case .owasp: "owasp"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRulesUpdate = "managedRules.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiBots
        case botFilter
        case botProtection
        case trafficSources
        case vercelRuleset
        case owasp
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai_bots": .aiBots
            case "bot_filter": .botFilter
            case "bot_protection": .botProtection
            case "traffic_sources": .trafficSources
            case "vercel_ruleset": .vercelRuleset
            case "owasp": .owasp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiBots: "ai_bots"
        case .botFilter: "bot_filter"
        case .botProtection: "bot_protection"
        case .trafficSources: "traffic_sources"
        case .vercelRuleset: "vercel_ruleset"
        case .owasp: "owasp"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRuleGroupUpdate = "managedRuleGroup.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiBots
        case botFilter
        case botProtection
        case trafficSources
        case vercelRuleset
        case owasp
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.BotIdToggle.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.BotIdToggle {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case botIdToggle = "botId.toggle"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.LogHeadersUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.LogHeadersUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logHeadersUpdate = "logHeaders.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("rulesets.update") {
                    return .rulesetsUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesets.priority") {
                    return .rulesetsPriority(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsPriority.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("conditions.update") {
                    return .conditionsUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.update") {
                    return .rulesUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.priority") {
                    return .rulesPriority(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesPriority.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.update") {
                    return .crsUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.update") {
                    return .ipUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("managedRules.update") {
                    return .managedRulesUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("managedRuleGroup.update") {
                    return .managedRuleGroupUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesets.insert") {
                    return .rulesetsInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesets.remove") {
                    return .rulesetsRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("conditions.insert") {
                    return .conditionsInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("conditions.remove") {
                    return .conditionsRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("firewallEnabled") {
                    return .firewallEnabled(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.FirewallEnabled.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.insert") {
                    return .rulesInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.remove") {
                    return .rulesRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.insert") {
                    return .ipInsert(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.remove") {
                    return .ipRemove(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("botId.toggle") {
                    return .botIdToggle(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.BotIdToggle.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.disable") {
                    return .crsDisable(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsDisable.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("logHeaders.update") {
                    return .logHeadersUpdate(try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.LogHeadersUpdate.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetsInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsInsert.coder.json(value)
                case .rulesetsUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsUpdate.coder.json(value)
                case .rulesetsRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsRemove.coder.json(value)
                case .rulesetsPriority(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsPriority.coder.json(value)
                case .conditionsInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsInsert.coder.json(value)
                case .conditionsUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsUpdate.coder.json(value)
                case .conditionsRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsRemove.coder.json(value)
                case .firewallEnabled(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.FirewallEnabled.coder.json(value)
                case .rulesInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesInsert.coder.json(value)
                case .rulesUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesUpdate.coder.json(value)
                case .rulesRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesRemove.coder.json(value)
                case .rulesPriority(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesPriority.coder.json(value)
                case .crsUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.coder.json(value)
                case .crsDisable(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsDisable.coder.json(value)
                case .ipInsert(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpInsert.coder.json(value)
                case .ipUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpUpdate.coder.json(value)
                case .ipRemove(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpRemove.coder.json(value)
                case .managedRulesUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.coder.json(value)
                case .managedRuleGroupUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.coder.json(value)
                case .botIdToggle(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.BotIdToggle.coder.json(value)
                case .logHeadersUpdate(let value): try VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.LogHeadersUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsInsert.Action
        public var value: Vercel.Value8
        public var id: String?

        public init(value: Vercel.Value8, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .rulesetsInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsInsert.Action, value: Vercel.Value8, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsUpdate.Action
        public var id: String
        public var value: Vercel.Value8

        public init(id: String, value: Vercel.Value8) {
            self.id = id
            self.value = value
            self.action = .rulesetsUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsUpdate.Action, id: String, value: Vercel.Value8) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesetsRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsPriority: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsPriority.Action
        public var id: String
        public var value: Double

        public init(id: String, value: Double) {
            self.id = id
            self.value = value
            self.action = .rulesetsPriority
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesetsPriority.Action, id: String, value: Double) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionsInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsInsert.Action
        public var value: Vercel.Value9
        public var id: String?

        public init(value: Vercel.Value9, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .conditionsInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsInsert.Action, value: Vercel.Value9, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsUpdate.Action
        public var id: String
        public var value: Vercel.Value9

        public init(id: String, value: Vercel.Value9) {
            self.id = id
            self.value = value
            self.action = .conditionsUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsUpdate.Action, id: String, value: Vercel.Value9) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionsRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .conditionsRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ConditionsRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallEnabled: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.FirewallEnabled.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .firewallEnabled
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.FirewallEnabled.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesInsert.Action
        public var value: Vercel.Value4
        public var id: String?

        public init(value: Vercel.Value4, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .rulesInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesInsert.Action, value: Vercel.Value4, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesUpdate.Action
        public var id: String
        public var value: Vercel.Value5

        public init(id: String, value: Vercel.Value5) {
            self.id = id
            self.value = value
            self.action = .rulesUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesUpdate.Action, id: String, value: Vercel.Value5) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesPriority: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesPriority.Action
        public var id: String
        public var value: Double

        public init(id: String, value: Double) {
            self.id = id
            self.value = value
            self.action = .rulesPriority
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.RulesPriority.Action, id: String, value: Double) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.Id
        public var value: Vercel.Sd

        public init(id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.Id, value: Vercel.Sd) {
            self.id = id
            self.value = value
            self.action = .crsUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsUpdate.Id,
            value: Vercel.Sd
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsDisable: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsDisable.Action
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .crsDisable
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.CrsDisable.Action, id: String?, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpInsert.Action
        public var value: Vercel.Value6
        public var id: String?

        public init(value: Vercel.Value6, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .ipInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpInsert.Action, value: Vercel.Value6, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpUpdate.Action
        public var id: String
        public var value: Vercel.Value6

        public init(id: String, value: Vercel.Value6) {
            self.id = id
            self.value = value
            self.action = .ipUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpUpdate.Action, id: String, value: Vercel.Value6) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .ipRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.IpRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.Id
        public var value: Vercel.Value7

        public init(id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.Id, value: Vercel.Value7) {
            self.id = id
            self.value = value
            self.action = .managedRulesUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRulesUpdate.Id,
            value: Vercel.Value7
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRuleGroupUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.Id
        public var value: [String: Vercel.Value7]

        public init(id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.Id, value: [String: Vercel.Value7]) {
            self.id = id
            self.value = value
            self.action = .managedRuleGroupUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.ManagedRuleGroupUpdate.Id,
            value: [String: Vercel.Value7]
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdToggle: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.BotIdToggle.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .botIdToggle
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.BotIdToggle.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogHeadersUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.LogHeadersUpdate.Action
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .logHeadersUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.TeamConfig.Request.UpdateConfigVersionBody.LogHeadersUpdate.Action, id: String?, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}
