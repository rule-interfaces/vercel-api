import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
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
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var generateRule: VercelContracts4.V1.Security.Firewall.Config.GenerateRule { get }
            func get() async throws(Vercel.Failure) -> Vercel.GetSecurityFirewallConfigReply
            func replace(
                _ query: VercelContracts4.V1.Security.Firewall.Config.Request.ReplaceQuery,
                _ request: VercelContracts4.V1.Security.Firewall.Config.Request.Replace
            ) async throws(Vercel.Failure) -> Vercel.PutFirewallConfigReply
            func update(
                _ query: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateQuery,
                _ request: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody
            ) async throws(Vercel.Failure) -> JSON
            func get(configVersion: String, _ query: VercelContracts4.V1.Security.Firewall.Config.Request.GetConfigVersionQuery) async throws(Vercel.Failure) -> Vercel.Versions
            func delete(configVersion: String, _ query: VercelContracts4.V1.Security.Firewall.Config.Request.DeleteQuery) async throws(Vercel.Failure) -> String
            func activate(configVersion: String, _ query: VercelContracts4.V1.Security.Firewall.Config.Request.ActivateQuery) async throws(Vercel.Failure) -> Vercel.Versions
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config: HTTP.Interface {}

extension VercelContracts4.V1.Security.Firewall.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/config"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/security/firewall/config"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Config.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.Firewall.Config.Request.Replace.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/security/firewall/config"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.GetConfigVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/config"
        \.configVersion
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Config.Request.GetConfigVersionQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/security/firewall/config"
        \.configVersion
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Config.Request.DeleteQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/firewall/config"
        \.configVersion
        "activate"
        HTTP.Query.form(VercelContracts4.V1.Security.Firewall.Config.Request.ActivateQuery.self)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config {
    public enum Request {}
}

extension VercelContracts4.V1.Security.Firewall.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        @Named("managedRules")
        public var managedRules: JSON?
        public var crs: Vercel.Crs2?
        public var rules: [VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules]?
        public var rulesets: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets?
        public var ips: [Vercel.Ips2]?
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.LogHeaders?

        public init(
            firewallEnabled: Bool,
            managedRules: JSON? = nil,
            crs: Vercel.Crs2? = nil,
            rules: [VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules]? = nil,
            rulesets: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets? = nil,
            ips: [Vercel.Ips2]? = nil,
            botIdEnabled: Bool? = nil,
            logHeaders: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.LogHeaders? = nil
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

extension VercelContracts4.V1.Security.Firewall.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case rulesetActionUpdate(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate)
        indirect case rulesetActionRemove(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove)
        indirect case firewallEnabled(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled)
        indirect case rulesInsert(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert)
        indirect case rulesUpdate(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate)
        indirect case rulesRemove(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove)
        indirect case rulesPriority(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority)
        indirect case crsUpdate(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate)
        indirect case crsDisable(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable)
        indirect case ipInsert(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert)
        indirect case ipUpdate(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate)
        indirect case ipRemove(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove)
        indirect case managedRulesUpdate(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate)
        indirect case managedRuleGroupUpdate(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate)
        indirect case botIdToggle(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle)
        indirect case logHeadersUpdate(VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetConfigVersionQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Action {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Action {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case rateLimit
        case other(String)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.LogHeaders {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Algo
        public var window: Double
        public var limit: Double
        public var keys: [String]
        public var action: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Algo,
            window: Double,
            limit: Double,
            keys: [String],
            action: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.window = window
            self.limit = limit
            self.keys = keys
            self.action = action
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var permanent: Bool

        public init(location: String, permanent: Bool) {
            self.location = location
            self.permanent = permanent
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Action
        @Named("rateLimit")
        public var rateLimit: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Redirect?
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.LogHeaders?

        public init(
            action: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Action,
            rateLimit: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Redirect? = nil,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.LogHeaders? = nil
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.ValidationErrors {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate?

        public init(mitigate: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ValidationErrors {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets.List {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Vercel.Rulesets3.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(Vercel.Rulesets3.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets {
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
        public var validationErrors: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup2],
            id: String? = nil,
            description: String? = nil,
            action: Vercel.Action4? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ValidationErrors? = nil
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace.LogHeaders {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.ConditionGroup2]
        public var action: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action
        public var id: String?
        public var description: String?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [Vercel.ConditionGroup2],
            action: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.Action,
            id: String? = nil,
            description: String? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rules.ValidationErrors? = nil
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts4.V1.Security.Firewall.Config.Request.Replace.Rulesets.List])
        indirect case object([String: Vercel.Rulesets3])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.Replace {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetActionUpdate = "rulesetAction.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetActionRemove = "rulesetAction.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case firewallEnabled
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesInsert = "rules.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesUpdate = "rules.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesRemove = "rules.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesPriority = "rules.priority"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsUpdate = "crs.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsDisable = "crs.disable"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipInsert = "ip.insert"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipUpdate = "ip.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipRemove = "ip.remove"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRulesUpdate = "managedRules.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRuleGroupUpdate = "managedRuleGroup.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate {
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

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case botIdToggle = "botId.toggle"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isString && [].contains(json) { return .empty2(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .empty(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .empty2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logHeadersUpdate = "logHeaders.update"
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case empty(String)
        indirect case list([String])
        indirect case empty2(String)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("rulesetAction.update") {
                    return .rulesetActionUpdate(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.update") {
                    return .rulesUpdate(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.priority") {
                    return .rulesPriority(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.update") {
                    return .crsUpdate(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.update") { return .ipUpdate(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("managedRules.update") {
                    return .managedRulesUpdate(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("managedRuleGroup.update") {
                    return .managedRuleGroupUpdate(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesetAction.remove") {
                    return .rulesetActionRemove(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("firewallEnabled") {
                    return .firewallEnabled(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.insert") {
                    return .rulesInsert(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.remove") {
                    return .rulesRemove(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.insert") { return .ipInsert(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("ip.remove") { return .ipRemove(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("botId.toggle") {
                    return .botIdToggle(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("logHeaders.update") {
                    return .logHeadersUpdate(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.disable") {
                    return .crsDisable(try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetActionUpdate(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.coder.json(value)
                case .rulesetActionRemove(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.coder.json(value)
                case .firewallEnabled(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.coder.json(value)
                case .rulesInsert(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.coder.json(value)
                case .rulesUpdate(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.coder.json(value)
                case .rulesRemove(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.coder.json(value)
                case .rulesPriority(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.coder.json(value)
                case .crsUpdate(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.coder.json(value)
                case .crsDisable(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.coder.json(value)
                case .ipInsert(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.coder.json(value)
                case .ipUpdate(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.coder.json(value)
                case .ipRemove(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.coder.json(value)
                case .managedRulesUpdate(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.coder.json(value)
                case .managedRuleGroupUpdate(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.coder.json(value)
                case .botIdToggle(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.coder.json(value)
                case .logHeadersUpdate(let value): try VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetActionUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Action
        public var id: String
        public var value: Vercel.Rulesets3

        public init(id: String, value: Vercel.Rulesets3) {
            self.id = id
            self.value = value
            self.action = .rulesetActionUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Action, id: String, value: Vercel.Rulesets3) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetActionRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesetActionRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallEnabled: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .firewallEnabled
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Action
        public var value: Vercel.Value4
        public var id: String?

        public init(value: Vercel.Value4, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .rulesInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Action, value: Vercel.Value4, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Action
        public var id: String
        public var value: Vercel.Value5

        public init(id: String, value: Vercel.Value5) {
            self.id = id
            self.value = value
            self.action = .rulesUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Action, id: String, value: Vercel.Value5) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesPriority: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.Action
        public var id: String
        public var value: Double

        public init(id: String, value: Double) {
            self.id = id
            self.value = value
            self.action = .rulesPriority
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.Action, id: String, value: Double) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id
        public var value: Vercel.Sd

        public init(id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id, value: Vercel.Sd) {
            self.id = id
            self.value = value
            self.action = .crsUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id,
            value: Vercel.Sd
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsDisable: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.Action
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .crsDisable
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.Action, id: String?, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Action
        public var value: Vercel.Value6
        public var id: String?

        public init(value: Vercel.Value6, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .ipInsert
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Action, value: Vercel.Value6, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Action
        public var id: String
        public var value: Vercel.Value6

        public init(id: String, value: Vercel.Value6) {
            self.id = id
            self.value = value
            self.action = .ipUpdate
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Action, id: String, value: Vercel.Value6) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .ipRemove
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id
        public var value: Vercel.Value7

        public init(id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id, value: Vercel.Value7) {
            self.id = id
            self.value = value
            self.action = .managedRulesUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id,
            value: Vercel.Value7
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRuleGroupUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Action
        public var id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id
        public var value: [String: Vercel.Value7]

        public init(id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id, value: [String: Vercel.Value7]) {
            self.id = id
            self.value = value
            self.action = .managedRuleGroupUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Action,
            id: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id,
            value: [String: Vercel.Value7]
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdToggle: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .botIdToggle
        }

        private init(action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogHeadersUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Action
        public var value: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value
        public var id: String?

        public init(value: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .logHeadersUpdate
        }

        private init(
            action: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Action,
            value: VercelContracts4.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value,
            id: String?
        ) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}
