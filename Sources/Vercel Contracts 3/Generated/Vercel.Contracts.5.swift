import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts3.V1.Security.Firewall.Config {
    public enum Request {}
}

extension VercelContracts3.V1.Security.Firewall.Config.Request {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        @Named("managedRules")
        public var managedRules: JSON?
        public var crs: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs?
        public var rules: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules]?
        public var rulesets: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets?
        public var ips: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Ips]?
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.LogHeaders?

        public init(
            firewallEnabled: Bool,
            managedRules: JSON? = nil,
            crs: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs? = nil,
            rules: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules]? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets? = nil,
            ips: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Ips]? = nil,
            botIdEnabled: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.LogHeaders? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Request {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case rulesetActionUpdate(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate)
        indirect case rulesetActionRemove(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove)
        indirect case firewallEnabled(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled)
        indirect case rulesInsert(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert)
        indirect case rulesUpdate(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate)
        indirect case rulesRemove(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove)
        indirect case rulesPriority(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority)
        indirect case crsUpdate(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate)
        indirect case crsDisable(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable)
        indirect case ipInsert(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert)
        indirect case ipUpdate(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate)
        indirect case ipRemove(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove)
        indirect case managedRulesUpdate(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate)
        indirect case managedRuleGroupUpdate(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate)
        indirect case botIdToggle(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle)
        indirect case logHeadersUpdate(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sd.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Ma.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Lfi.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rfi.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rce.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Php.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Gen.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Xss.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sqli.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sf.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Java.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sd.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sd.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Ma.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Ma.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Lfi.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Lfi.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rfi.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rfi.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rce.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rce.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Php.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Php.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Gen.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Gen.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Xss.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Xss.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sqli.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sqli.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sf.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sf.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Java.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Java.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "path": .path
            case "method": .method
            case "header": .header
            case "query": .query
            case "cookie": .cookie
            case "target_path": .targetPath
            case "route": .route
            case "raw_path": .rawPath
            case "ip_address": .ipAddress
            case "region": .region
            case "protocol": .`protocol`
            case "scheme": .scheme
            case "environment": .environment
            case "domain_environment": .domainEnvironment
            case "user_agent": .userAgent
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "geo_city": .geoCity
            case "geo_as_number": .geoAsNumber
            case "ja4_digest": .ja4Digest
            case "ja3_digest": .ja3Digest
            case "rate_limit_api_id": .rateLimitApiId
            case "server_action": .serverAction
            case "bot_name": .botName
            case "bot_category": .botCategory
            case "bot_status": .botStatus
            case "bot_protection": .botProtection
            case "shared_condition": .sharedCondition
            case "traffic_source": .trafficSource
            case "ruleset": .ruleset
            case "response_code": .responseCode
            case "response_header": .responseHeader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .path: "path"
        case .method: "method"
        case .header: "header"
        case .query: "query"
        case .cookie: "cookie"
        case .targetPath: "target_path"
        case .route: "route"
        case .rawPath: "raw_path"
        case .ipAddress: "ip_address"
        case .region: "region"
        case .`protocol`: "protocol"
        case .scheme: "scheme"
        case .environment: "environment"
        case .domainEnvironment: "domain_environment"
        case .userAgent: "user_agent"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .geoCity: "geo_city"
        case .geoAsNumber: "geo_as_number"
        case .ja4Digest: "ja4_digest"
        case .ja3Digest: "ja3_digest"
        case .rateLimitApiId: "rate_limit_api_id"
        case .serverAction: "server_action"
        case .botName: "bot_name"
        case .botCategory: "bot_category"
        case .botStatus: "bot_status"
        case .botProtection: "bot_protection"
        case .sharedCondition: "shared_condition"
        case .trafficSource: "traffic_source"
        case .ruleset: "ruleset"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "re": .re
            case "eq": .eq
            case "neq": .neq
            case "ex": .ex
            case "nex": .nex
            case "inc": .inc
            case "ninc": .ninc
            case "pre": .pre
            case "suf": .suf
            case "sub": .sub
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .re: "re"
        case .eq: "eq"
        case .neq: "neq"
        case .ex: "ex"
        case .nex: "nex"
        case .inc: "inc"
        case .ninc: "ninc"
        case .pre: "pre"
        case .suf: "suf"
        case .sub: "sub"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case path
        case method
        case header
        case query
        case cookie
        case targetPath
        case route
        case rawPath
        case ipAddress
        case region
        case `protocol`
        case scheme
        case environment
        case domainEnvironment
        case userAgent
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case geoCity
        case geoAsNumber
        case ja4Digest
        case ja3Digest
        case rateLimitApiId
        case serverAction
        case botName
        case botCategory
        case botStatus
        case botProtection
        case sharedCondition
        case trafficSource
        case ruleset
        case responseCode
        case responseHeader
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case re
        case eq
        case neq
        case ex
        case nex
        case inc
        case ninc
        case pre
        case suf
        case sub
        case gt
        case gte
        case lt
        case lte
        case list
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.TypeValue
        public var op: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.Op
        public var neg: Bool?
        public var key: String?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.Value?

        public init(
            type: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.TypeValue,
            op: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.Op,
            neg: Bool? = nil,
            key: String? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions.Value? = nil
        ) {
            self.type = type
            self.op = op
            self.neg = neg
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Algo
        public var window: Double
        public var limit: Double
        public var keys: [String]
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Algo,
            window: Double,
            limit: Double,
            keys: [String],
            action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.window = window
            self.limit = limit
            self.keys = keys
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Action
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Redirect?
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.LogHeaders?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Action,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.Redirect? = nil,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate.LogHeaders? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ValidationErrors {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "path": .path
            case "method": .method
            case "header": .header
            case "query": .query
            case "cookie": .cookie
            case "target_path": .targetPath
            case "route": .route
            case "raw_path": .rawPath
            case "ip_address": .ipAddress
            case "region": .region
            case "protocol": .`protocol`
            case "scheme": .scheme
            case "environment": .environment
            case "domain_environment": .domainEnvironment
            case "user_agent": .userAgent
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "geo_city": .geoCity
            case "geo_as_number": .geoAsNumber
            case "ja4_digest": .ja4Digest
            case "ja3_digest": .ja3Digest
            case "rate_limit_api_id": .rateLimitApiId
            case "server_action": .serverAction
            case "bot_name": .botName
            case "bot_category": .botCategory
            case "bot_status": .botStatus
            case "bot_protection": .botProtection
            case "shared_condition": .sharedCondition
            case "traffic_source": .trafficSource
            case "ruleset": .ruleset
            case "response_code": .responseCode
            case "response_header": .responseHeader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .path: "path"
        case .method: "method"
        case .header: "header"
        case .query: "query"
        case .cookie: "cookie"
        case .targetPath: "target_path"
        case .route: "route"
        case .rawPath: "raw_path"
        case .ipAddress: "ip_address"
        case .region: "region"
        case .`protocol`: "protocol"
        case .scheme: "scheme"
        case .environment: "environment"
        case .domainEnvironment: "domain_environment"
        case .userAgent: "user_agent"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .geoCity: "geo_city"
        case .geoAsNumber: "geo_as_number"
        case .ja4Digest: "ja4_digest"
        case .ja3Digest: "ja3_digest"
        case .rateLimitApiId: "rate_limit_api_id"
        case .serverAction: "server_action"
        case .botName: "bot_name"
        case .botCategory: "bot_category"
        case .botStatus: "bot_status"
        case .botProtection: "bot_protection"
        case .sharedCondition: "shared_condition"
        case .trafficSource: "traffic_source"
        case .ruleset: "ruleset"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "re": .re
            case "eq": .eq
            case "neq": .neq
            case "ex": .ex
            case "nex": .nex
            case "inc": .inc
            case "ninc": .ninc
            case "pre": .pre
            case "suf": .suf
            case "sub": .sub
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .re: "re"
        case .eq: "eq"
        case .neq: "neq"
        case .ex: "ex"
        case .nex: "nex"
        case .inc: "inc"
        case .ninc: "ninc"
        case .pre: "pre"
        case .suf: "suf"
        case .sub: "sub"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case path
        case method
        case header
        case query
        case cookie
        case targetPath
        case route
        case rawPath
        case ipAddress
        case region
        case `protocol`
        case scheme
        case environment
        case domainEnvironment
        case userAgent
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case geoCity
        case geoAsNumber
        case ja4Digest
        case ja3Digest
        case rateLimitApiId
        case serverAction
        case botName
        case botCategory
        case botStatus
        case botProtection
        case sharedCondition
        case trafficSource
        case ruleset
        case responseCode
        case responseHeader
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case re
        case eq
        case neq
        case ex
        case nex
        case inc
        case ninc
        case pre
        case suf
        case sub
        case gt
        case gte
        case lt
        case lte
        case list
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var op: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.Op
        public var neg: Bool?
        public var key: String?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            type: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            op: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.Op,
            neg: Bool? = nil,
            key: String? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.type = type
            self.op = op
            self.neg = neg
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "challenge": .challenge
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .challenge: "challenge"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action.Mitigate.Action

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ValidationErrors {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "challenge": .challenge
            case "log": .log
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .challenge: "challenge"
        case .log: "log"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case allow
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup]
        public var id: String?
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ConditionGroup],
            id: String? = nil,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.Action? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List.ValidationErrors? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.Object.Action

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.Object.Action) {
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case bypass
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var sd: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sd?
        public var ma: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Ma?
        public var lfi: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Lfi?
        public var rfi: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rfi?
        public var rce: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rce?
        public var php: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Php?
        public var gen: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Gen?
        public var xss: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Xss?
        public var sqli: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sqli?
        public var sf: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sf?
        public var java: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Java?

        public init(
            sd: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sd? = nil,
            ma: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Ma? = nil,
            lfi: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Lfi? = nil,
            rfi: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rfi? = nil,
            rce: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Rce? = nil,
            php: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Php? = nil,
            gen: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Gen? = nil,
            xss: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Xss? = nil,
            sqli: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sqli? = nil,
            sf: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Sf? = nil,
            java: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Crs.Java? = nil
        ) {
            self.sd = sd
            self.ma = ma
            self.lfi = lfi
            self.rfi = rfi
            self.rce = rce
            self.php = php
            self.gen = gen
            self.xss = xss
            self.sqli = sqli
            self.sf = sf
            self.java = java
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup]
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action
        public var id: String?
        public var description: String?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ConditionGroup],
            action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.Action,
            id: String? = nil,
            description: String? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rules.ValidationErrors? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Rulesets.Object])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: String
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Ips.Action
        public var id: String?
        public var notes: String?

        public init(hostname: String, ip: String, action: VercelContracts3.V1.Security.Firewall.Config.Request.Replace.Ips.Action, id: String? = nil, notes: String? = nil) {
            self.hostname = hostname
            self.ip = ip
            self.action = action
            self.id = id
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.Replace {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Value.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "challenge": .challenge
            case "log": .log
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .challenge: "challenge"
        case .log: "log"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Value {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case allow
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetActionUpdate = "rulesetAction.update"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Value.Action

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Value.Action) {
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetActionRemove = "rulesetAction.remove"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case firewallEnabled
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "path": .path
            case "method": .method
            case "header": .header
            case "query": .query
            case "cookie": .cookie
            case "target_path": .targetPath
            case "route": .route
            case "raw_path": .rawPath
            case "ip_address": .ipAddress
            case "region": .region
            case "protocol": .`protocol`
            case "scheme": .scheme
            case "environment": .environment
            case "domain_environment": .domainEnvironment
            case "user_agent": .userAgent
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "geo_city": .geoCity
            case "geo_as_number": .geoAsNumber
            case "ja4_digest": .ja4Digest
            case "ja3_digest": .ja3Digest
            case "rate_limit_api_id": .rateLimitApiId
            case "server_action": .serverAction
            case "bot_name": .botName
            case "bot_category": .botCategory
            case "bot_status": .botStatus
            case "bot_protection": .botProtection
            case "shared_condition": .sharedCondition
            case "traffic_source": .trafficSource
            case "ruleset": .ruleset
            case "response_code": .responseCode
            case "response_header": .responseHeader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .path: "path"
        case .method: "method"
        case .header: "header"
        case .query: "query"
        case .cookie: "cookie"
        case .targetPath: "target_path"
        case .route: "route"
        case .rawPath: "raw_path"
        case .ipAddress: "ip_address"
        case .region: "region"
        case .`protocol`: "protocol"
        case .scheme: "scheme"
        case .environment: "environment"
        case .domainEnvironment: "domain_environment"
        case .userAgent: "user_agent"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .geoCity: "geo_city"
        case .geoAsNumber: "geo_as_number"
        case .ja4Digest: "ja4_digest"
        case .ja3Digest: "ja3_digest"
        case .rateLimitApiId: "rate_limit_api_id"
        case .serverAction: "server_action"
        case .botName: "bot_name"
        case .botCategory: "bot_category"
        case .botStatus: "bot_status"
        case .botProtection: "bot_protection"
        case .sharedCondition: "shared_condition"
        case .trafficSource: "traffic_source"
        case .ruleset: "ruleset"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "re": .re
            case "eq": .eq
            case "neq": .neq
            case "ex": .ex
            case "nex": .nex
            case "inc": .inc
            case "ninc": .ninc
            case "pre": .pre
            case "suf": .suf
            case "sub": .sub
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .re: "re"
        case .eq: "eq"
        case .neq: "neq"
        case .ex: "ex"
        case .nex: "nex"
        case .inc: "inc"
        case .ninc: "ninc"
        case .pre: "pre"
        case .suf: "suf"
        case .sub: "sub"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case path
        case method
        case header
        case query
        case cookie
        case targetPath
        case route
        case rawPath
        case ipAddress
        case region
        case `protocol`
        case scheme
        case environment
        case domainEnvironment
        case userAgent
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case geoCity
        case geoAsNumber
        case ja4Digest
        case ja3Digest
        case rateLimitApiId
        case serverAction
        case botName
        case botCategory
        case botStatus
        case botProtection
        case sharedCondition
        case trafficSource
        case ruleset
        case responseCode
        case responseHeader
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case re
        case eq
        case neq
        case ex
        case nex
        case inc
        case ninc
        case pre
        case suf
        case sub
        case gt
        case gte
        case lt
        case lte
        case list
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.TypeValue
        public var op: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.Op
        public var neg: Bool?
        public var key: String?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.Value?

        public init(
            type: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.TypeValue,
            op: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.Op,
            neg: Bool? = nil,
            key: String? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions.Value? = nil
        ) {
            self.type = type
            self.op = op
            self.neg = neg
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action.Choice {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("log"), .string("challenge"), .string("deny"), .string("rate_limit")].contains(json) {
                    return .choice(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action.Choice.coder.parse(json: json))
                }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action.Choice.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action.Choice)
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["algo", "window", "limit", "keys"]) {
                    return .object(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.coder.parse(json: json))
                }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Algo
        public var window: Double
        public var limit: Double
        public var keys: [String]
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Algo,
            window: Double,
            limit: Double,
            keys: [String],
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object.Action? = nil
        ) {
            self.algo = algo
            self.window = window
            self.limit = limit
            self.keys = keys
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Redirect {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["location", "permanent"]) {
                    return .object(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Redirect.Object.coder.parse(json: json))
                }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Redirect.Object.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Redirect {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate {
    public enum RateLimit: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit.Object)
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate {
    public enum Redirect: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Redirect.Object)
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case empty(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Action
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Redirect?
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.LogHeaders?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Action,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.Redirect? = nil,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate.LogHeaders? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ValidationErrors {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesInsert = "rules.insert"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup]
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action
        public var description: String?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ConditionGroup],
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.Action,
            description: String? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value.ValidationErrors? = nil
        ) {
            self.name = name
            self.active = active
            self.conditionGroup = conditionGroup
            self.action = action
            self.description = description
            self.valid = valid
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "path": .path
            case "method": .method
            case "header": .header
            case "query": .query
            case "cookie": .cookie
            case "target_path": .targetPath
            case "route": .route
            case "raw_path": .rawPath
            case "ip_address": .ipAddress
            case "region": .region
            case "protocol": .`protocol`
            case "scheme": .scheme
            case "environment": .environment
            case "domain_environment": .domainEnvironment
            case "user_agent": .userAgent
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "geo_city": .geoCity
            case "geo_as_number": .geoAsNumber
            case "ja4_digest": .ja4Digest
            case "ja3_digest": .ja3Digest
            case "rate_limit_api_id": .rateLimitApiId
            case "server_action": .serverAction
            case "bot_name": .botName
            case "bot_category": .botCategory
            case "bot_status": .botStatus
            case "bot_protection": .botProtection
            case "shared_condition": .sharedCondition
            case "traffic_source": .trafficSource
            case "ruleset": .ruleset
            case "response_code": .responseCode
            case "response_header": .responseHeader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .path: "path"
        case .method: "method"
        case .header: "header"
        case .query: "query"
        case .cookie: "cookie"
        case .targetPath: "target_path"
        case .route: "route"
        case .rawPath: "raw_path"
        case .ipAddress: "ip_address"
        case .region: "region"
        case .`protocol`: "protocol"
        case .scheme: "scheme"
        case .environment: "environment"
        case .domainEnvironment: "domain_environment"
        case .userAgent: "user_agent"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .geoCity: "geo_city"
        case .geoAsNumber: "geo_as_number"
        case .ja4Digest: "ja4_digest"
        case .ja3Digest: "ja3_digest"
        case .rateLimitApiId: "rate_limit_api_id"
        case .serverAction: "server_action"
        case .botName: "bot_name"
        case .botCategory: "bot_category"
        case .botStatus: "bot_status"
        case .botProtection: "bot_protection"
        case .sharedCondition: "shared_condition"
        case .trafficSource: "traffic_source"
        case .ruleset: "ruleset"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "re": .re
            case "eq": .eq
            case "neq": .neq
            case "ex": .ex
            case "nex": .nex
            case "inc": .inc
            case "ninc": .ninc
            case "pre": .pre
            case "suf": .suf
            case "sub": .sub
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .re: "re"
        case .eq: "eq"
        case .neq: "neq"
        case .ex: "ex"
        case .nex: "nex"
        case .inc: "inc"
        case .ninc: "ninc"
        case .pre: "pre"
        case .suf: "suf"
        case .sub: "sub"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case path
        case method
        case header
        case query
        case cookie
        case targetPath
        case route
        case rawPath
        case ipAddress
        case region
        case `protocol`
        case scheme
        case environment
        case domainEnvironment
        case userAgent
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case geoCity
        case geoAsNumber
        case ja4Digest
        case ja3Digest
        case rateLimitApiId
        case serverAction
        case botName
        case botCategory
        case botStatus
        case botProtection
        case sharedCondition
        case trafficSource
        case ruleset
        case responseCode
        case responseHeader
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case re
        case eq
        case neq
        case ex
        case nex
        case inc
        case ninc
        case pre
        case suf
        case sub
        case gt
        case gte
        case lt
        case lte
        case list
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.TypeValue
        public var op: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.Op
        public var neg: Bool?
        public var key: String?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.Value?

        public init(
            type: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.TypeValue,
            op: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.Op,
            neg: Bool? = nil,
            key: String? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions.Value? = nil
        ) {
            self.type = type
            self.op = op
            self.neg = neg
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action.Choice {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("log"), .string("challenge"), .string("deny"), .string("rate_limit")].contains(json) {
                    return .choice(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action.Choice.coder.parse(json: json))
                }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action.Choice.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case choice(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action.Choice)
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["algo", "window", "limit", "keys"]) {
                    return .object(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.coder.parse(json: json))
                }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Algo
        public var window: Double
        public var limit: Double
        public var keys: [String]
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Algo,
            window: Double,
            limit: Double,
            keys: [String],
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object.Action? = nil
        ) {
            self.algo = algo
            self.window = window
            self.limit = limit
            self.keys = keys
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Redirect {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["location", "permanent"]) {
                    return .object(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Redirect.Object.coder.parse(json: json))
                }
                if json.isString && [].contains(json) { return .empty(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Redirect.Object.coder.json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Redirect {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate {
    public enum RateLimit: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit.Object)
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate {
    public enum Redirect: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Redirect.Object)
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case empty(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Action
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Redirect?
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.LogHeaders?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Action,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.Redirect? = nil,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate.LogHeaders? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ValidationErrors {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesUpdate = "rules.update"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup]
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action
        public var description: String?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ConditionGroup],
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.Action,
            description: String? = nil,
            valid: Bool? = nil,
            validationErrors: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value.ValidationErrors? = nil
        ) {
            self.name = name
            self.active = active
            self.conditionGroup = conditionGroup
            self.action = action
            self.description = description
            self.valid = valid
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesRemove = "rules.remove"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesPriority = "rules.priority"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Value.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Value {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsUpdate = "crs.update"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Value.Action

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Value.Action) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crsDisable = "crs.disable"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Value.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Value {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case bypass
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipInsert = "ip.insert"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: String
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Value.Action
        public var notes: String?

        public init(hostname: String, ip: String, action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Value.Action, notes: String? = nil) {
            self.hostname = hostname
            self.ip = ip
            self.action = action
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Value.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Value {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case challenge
        case log
        case bypass
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipUpdate = "ip.update"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: String
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Value.Action
        public var notes: String?

        public init(hostname: String, ip: String, action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Value.Action, notes: String? = nil) {
            self.hostname = hostname
            self.ip = ip
            self.action = action
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ipRemove = "ip.remove"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Value.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Value {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRulesUpdate = "managedRules.update"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Value.Action?

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Value.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Value.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Value {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case challenge
        case deny
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedRuleGroupUpdate = "managedRuleGroup.update"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Value.Action?

        public init(active: Bool, action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Value.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case botIdToggle = "botId.toggle"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Action {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value {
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

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logHeadersUpdate = "logHeaders.update"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case empty(String)
        indirect case list([String])
        indirect case empty2(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["action"] == .string("rulesetAction.update") {
                    return .rulesetActionUpdate(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.update") {
                    return .rulesUpdate(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.priority") {
                    return .rulesPriority(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.update") {
                    return .crsUpdate(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.update") { return .ipUpdate(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("managedRules.update") {
                    return .managedRulesUpdate(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("managedRuleGroup.update") {
                    return .managedRuleGroupUpdate(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rulesetAction.remove") {
                    return .rulesetActionRemove(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("firewallEnabled") {
                    return .firewallEnabled(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.insert") {
                    return .rulesInsert(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("rules.remove") {
                    return .rulesRemove(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("ip.insert") { return .ipInsert(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("ip.remove") { return .ipRemove(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.coder.parse(json: json)) }
                if json.isObject && json["action"] == .string("botId.toggle") {
                    return .botIdToggle(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("logHeaders.update") {
                    return .logHeadersUpdate(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.coder.parse(json: json))
                }
                if json.isObject && json["action"] == .string("crs.disable") {
                    return .crsDisable(try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rulesetActionUpdate(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.coder.json(value)
                case .rulesetActionRemove(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.coder.json(value)
                case .firewallEnabled(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.coder.json(value)
                case .rulesInsert(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.coder.json(value)
                case .rulesUpdate(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.coder.json(value)
                case .rulesRemove(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.coder.json(value)
                case .rulesPriority(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.coder.json(value)
                case .crsUpdate(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.coder.json(value)
                case .crsDisable(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.coder.json(value)
                case .ipInsert(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.coder.json(value)
                case .ipUpdate(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.coder.json(value)
                case .ipRemove(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.coder.json(value)
                case .managedRulesUpdate(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.coder.json(value)
                case .managedRuleGroupUpdate(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.coder.json(value)
                case .botIdToggle(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.coder.json(value)
                case .logHeadersUpdate(let value): try VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetActionUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Action
        public var id: String
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Value

        public init(id: String, value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Value) {
            self.id = id
            self.value = value
            self.action = .rulesetActionUpdate
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Action,
            id: String,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionUpdate.Value
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetActionRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesetActionRemove
        }

        private init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesetActionRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallEnabled: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .firewallEnabled
        }

        private init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.FirewallEnabled.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Action
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value
        public var id: String?

        public init(value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .rulesInsert
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Action,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesInsert.Value,
            id: String?
        ) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Action
        public var id: String
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value

        public init(id: String, value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value) {
            self.id = id
            self.value = value
            self.action = .rulesUpdate
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Action,
            id: String,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesUpdate.Value
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .rulesRemove
        }

        private init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesPriority: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.Action
        public var id: String
        public var value: Double

        public init(id: String, value: Double) {
            self.id = id
            self.value = value
            self.action = .rulesPriority
        }

        private init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.RulesPriority.Action, id: String, value: Double) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Action
        public var id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Value

        public init(id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id, value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Value) {
            self.id = id
            self.value = value
            self.action = .crsUpdate
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Action,
            id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Id,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsUpdate.Value
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrsDisable: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.Action
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .crsDisable
        }

        private init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.CrsDisable.Action, id: String?, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpInsert: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Action
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Value
        public var id: String?

        public init(value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Value, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .ipInsert
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Action,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpInsert.Value,
            id: String?
        ) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Action
        public var id: String
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Value

        public init(id: String, value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Value) {
            self.id = id
            self.value = value
            self.action = .ipUpdate
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Action,
            id: String,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpUpdate.Value
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpRemove: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.Action
        public var id: String
        public var value: String?

        public init(id: String, value: String? = nil) {
            self.id = id
            self.value = value
            self.action = .ipRemove
        }

        private init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.IpRemove.Action, id: String, value: String?) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRulesUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Action
        public var id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Value

        public init(
            id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Value
        ) {
            self.id = id
            self.value = value
            self.action = .managedRulesUpdate
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Action,
            id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Id,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRulesUpdate.Value
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRuleGroupUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Action
        public var id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id
        public var value: [String: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Value]

        public init(
            id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id,
            value: [String: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Value]
        ) {
            self.id = id
            self.value = value
            self.action = .managedRuleGroupUpdate
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Action,
            id: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Id,
            value: [String: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.ManagedRuleGroupUpdate.Value]
        ) {
            self.action = action
            self.id = id
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdToggle: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.Action
        public var value: Bool
        public var id: String?

        public init(value: Bool, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .botIdToggle
        }

        private init(action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.BotIdToggle.Action, value: Bool, id: String?) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogHeadersUpdate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Action
        public var value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value
        public var id: String?

        public init(value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value, id: String? = nil) {
            self.value = value
            self.id = id
            self.action = .logHeadersUpdate
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Action,
            value: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.LogHeadersUpdate.Value,
            id: String?
        ) {
            self.action = action
            self.value = value
            self.id = id
        }
    }
}
