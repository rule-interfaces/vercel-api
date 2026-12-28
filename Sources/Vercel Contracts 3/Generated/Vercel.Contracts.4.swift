import Coder_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts3.V1.Security.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var generateRule: VercelContracts3.V1.Security.Firewall.Config.GenerateRule { get }
            func get() async throws(Vercel.Failure) -> VercelContracts3.V1.Security.Firewall.Config.Reply.Get
            func replace(
                _ query: VercelContracts3.V1.Security.Firewall.Config.Request.ReplaceQuery,
                _ request: VercelContracts3.V1.Security.Firewall.Config.Request.Replace
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Security.Firewall.Config.Reply.Replace
            func update(
                _ query: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateQuery,
                _ request: VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody
            ) async throws(Vercel.Failure) -> JSON
            func get(
                configVersion: String,
                _ query: VercelContracts3.V1.Security.Firewall.Config.Request.GetConfigVersionQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion
            func delete(configVersion: String, _ query: VercelContracts3.V1.Security.Firewall.Config.Request.DeleteQuery) async throws(Vercel.Failure) -> String
            func activate(
                configVersion: String,
                _ query: VercelContracts3.V1.Security.Firewall.Config.Request.ActivateQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Security.Firewall.Config.Reply.Activate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config: HTTP.Interface {}

extension VercelContracts3.V1.Security.Firewall.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/config"
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/security/firewall/config"
        HTTP.Query.form(VercelContracts3.V1.Security.Firewall.Config.Request.ReplaceQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Security.Firewall.Config.Request.Replace.self)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/security/firewall/config"
        HTTP.Query.form(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Security.Firewall.Config.Request.UpdateBody.self)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.GetConfigVersion: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/config"
        \.configVersion
        HTTP.Query.form(VercelContracts3.V1.Security.Firewall.Config.Request.GetConfigVersionQuery.self)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/security/firewall/config"
        \.configVersion
        HTTP.Query.form(VercelContracts3.V1.Security.Firewall.Config.Request.DeleteQuery.self)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/security/firewall/config"
        \.configVersion
        "activate"
        HTTP.Query.form(VercelContracts3.V1.Security.Firewall.Config.Request.ActivateQuery.self)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config {
    public enum Reply {}
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var versions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions]
        public var active: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active?
        public var draft: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft?

        @inline(never)
        public init(
            versions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions],
            active: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active? = nil,
            draft: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft? = nil
        ) {
            self.versions = versions
            self.active = active
            self.draft = draft
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var active: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active

        @inline(never)
        public init(active: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active) {
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConfigVersion: Hashable, Sendable, JSON.Coded {
        public var changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.BotIdRoutes]?
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions]?
        public var crs: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules?
        public var rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets?

        @inline(never)
        public init(
            changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Ips],
            ownerId: String,
            projectKey: String,
            rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.BotIdRoutes]? = nil,
            conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions]? = nil,
            crs: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.LogHeaders? = nil,
            managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activate: Hashable, Sendable, JSON.Coded {
        public var changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.BotIdRoutes]?
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions]?
        public var crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules?
        public var rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets?

        @inline(never)
        public init(
            changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Ips],
            ownerId: String,
            projectKey: String,
            rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.BotIdRoutes]? = nil,
            conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions]? = nil,
            crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.LogHeaders? = nil,
            managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.BotIdRoutes.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "DELETE": .delete
            case "GET": .get
            case "HEAD": .head
            case "OPTIONS": .options
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .delete: "DELETE"
        case .get: "GET"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.BotIdRoutes {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case delete
        case get
        case head
        case options
        case patch
        case post
        case put
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Gen.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Java.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Lfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Ma.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Php.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rce.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sd.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sf.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sqli.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Xss.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Gen.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Java.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Java.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Lfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Lfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Ma.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Ma.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Php.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Php.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rce.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rce.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sd.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sd.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sf.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sf.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sqli.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sqli.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Xss.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Xss.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.AiBots.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.BotProtection.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.BotProtection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.Owasp.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.TrafficSources.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.AiBots.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtection: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.BotProtection.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.BotProtection.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.Owasp.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.Owasp.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.TrafficSources.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.TrafficSources.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.VercelRuleset.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.VercelRuleset.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) { return .object2(try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.coder.parse(json: json)) }
                if json.isObject && json["valid"] == .bool(true) { return .object(try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            validationErrors: JSON? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.validationErrors = validationErrors
            self.valid = .`true`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object.Valid,
            description: String?,
            validationErrors: JSON?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.description = description
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            validationErrors: [String],
            description: String? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.validationErrors = validationErrors
            self.description = description
            self.valid = .`false`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2.Valid,
            validationErrors: [String],
            description: String?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.validationErrors = validationErrors
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List.Action? = nil
        ) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.BotIdRoutes.Method
        public var path: String

        public init(id: String, method: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.BotIdRoutes.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes.Creator?

        public init(creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?

        public init(active: Bool, conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions.ConditionGroup], id: String, name: String, description: String? = nil) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Gen
        public var java: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Java
        public var lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Lfi
        public var ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Ma
        public var php: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Php
        public var rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rce
        public var rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rfi
        public var sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sd
        public var sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sf
        public var sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sqli
        public var xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Xss

        public init(
            gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Gen,
            java: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Java,
            lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Lfi,
            ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Ma,
            php: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Php,
            rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rce,
            rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Rfi,
            sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sd,
            sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sf,
            sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Sqli,
            xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs.Xss
        ) {
            self.gen = gen
            self.java = java
            self.lfi = lfi
            self.ma = ma
            self.php = php
            self.rce = rce
            self.rfi = rfi
            self.sd = sd
            self.sf = sf
            self.sqli = sqli
            self.xss = xss
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.AiBots?
        public var botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.BotProtection?
        public var owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.Owasp?
        public var trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.TrafficSources?
        public var vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.VercelRuleset?

        public init(
            aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.AiBots? = nil,
            botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.BotProtection? = nil,
            owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.Owasp? = nil,
            trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.TrafficSources? = nil,
            vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules.VercelRuleset? = nil
        ) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object)
        indirect case object2(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets.Object])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.BotIdRoutes.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "DELETE": .delete
            case "GET": .get
            case "HEAD": .head
            case "OPTIONS": .options
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .delete: "DELETE"
        case .get: "GET"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.BotIdRoutes {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case delete
        case get
        case head
        case options
        case patch
        case post
        case put
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Gen.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Java.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Lfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Ma.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Php.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rce.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sd.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sf.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sqli.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Xss.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Gen.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Java.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Java.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Lfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Lfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Ma.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Ma.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Php.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Php.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rce.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rce.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sd.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sd.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sf.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sf.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sqli.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sqli.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Xss.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Xss.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.AiBots.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.BotProtection.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.BotProtection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.Owasp.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.TrafficSources.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.AiBots.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtection: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.BotProtection.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.BotProtection.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.Owasp.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.Owasp.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.TrafficSources.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.TrafficSources.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.VercelRuleset.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.VercelRuleset.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) { return .object2(try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.coder.parse(json: json)) }
                if json.isObject && json["valid"] == .bool(true) { return .object(try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            validationErrors: JSON? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.validationErrors = validationErrors
            self.valid = .`true`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object.Valid,
            description: String?,
            validationErrors: JSON?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.description = description
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            validationErrors: [String],
            description: String? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.validationErrors = validationErrors
            self.description = description
            self.valid = .`false`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2.Valid,
            validationErrors: [String],
            description: String?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.validationErrors = validationErrors
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List.Action? = nil
        ) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.BotIdRoutes.Method
        public var path: String

        public init(id: String, method: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.BotIdRoutes.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes.Creator?

        public init(creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?

        public init(active: Bool, conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions.ConditionGroup], id: String, name: String, description: String? = nil) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Gen
        public var java: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Java
        public var lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Lfi
        public var ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Ma
        public var php: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Php
        public var rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rce
        public var rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rfi
        public var sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sd
        public var sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sf
        public var sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sqli
        public var xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Xss

        public init(
            gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Gen,
            java: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Java,
            lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Lfi,
            ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Ma,
            php: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Php,
            rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rce,
            rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Rfi,
            sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sd,
            sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sf,
            sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Sqli,
            xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs.Xss
        ) {
            self.gen = gen
            self.java = java
            self.lfi = lfi
            self.ma = ma
            self.php = php
            self.rce = rce
            self.rfi = rfi
            self.sd = sd
            self.sf = sf
            self.sqli = sqli
            self.xss = xss
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.AiBots?
        public var botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.BotProtection?
        public var owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.Owasp?
        public var trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.TrafficSources?
        public var vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.VercelRuleset?

        public init(
            aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.AiBots? = nil,
            botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.BotProtection? = nil,
            owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.Owasp? = nil,
            trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.TrafficSources? = nil,
            vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules.VercelRuleset? = nil
        ) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object)
        indirect case object2(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets.Object])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.BotIdRoutes.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "DELETE": .delete
            case "GET": .get
            case "HEAD": .head
            case "OPTIONS": .options
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .delete: "DELETE"
        case .get: "GET"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.BotIdRoutes {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case delete
        case get
        case head
        case options
        case patch
        case post
        case put
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Gen.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Java.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Lfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Ma.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Php.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rce.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sd.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sf.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sqli.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Xss.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Gen.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Java.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Java.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Lfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Lfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Ma.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Ma.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Php.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Php.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rce.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rce.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sd.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sd.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sf.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sf.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sqli.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sqli.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Xss.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Xss.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.AiBots.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.BotProtection.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.BotProtection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.Owasp.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.TrafficSources.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.AiBots.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtection: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.BotProtection.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.BotProtection.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.Owasp.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.Owasp.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.TrafficSources.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.TrafficSources.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.VercelRuleset.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.VercelRuleset.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) { return .object2(try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.coder.parse(json: json)) }
                if json.isObject && json["valid"] == .bool(true) { return .object(try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            validationErrors: JSON? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.validationErrors = validationErrors
            self.valid = .`true`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object.Valid,
            description: String?,
            validationErrors: JSON?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.description = description
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            validationErrors: [String],
            description: String? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.validationErrors = validationErrors
            self.description = description
            self.valid = .`false`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2.Valid,
            validationErrors: [String],
            description: String?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.validationErrors = validationErrors
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List.Action? = nil
        ) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.BotIdRoutes.Method
        public var path: String

        public init(id: String, method: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.BotIdRoutes.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes.Creator?

        public init(creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?

        public init(active: Bool, conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions.ConditionGroup], id: String, name: String, description: String? = nil) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Gen
        public var java: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Java
        public var lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Lfi
        public var ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Ma
        public var php: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Php
        public var rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rce
        public var rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rfi
        public var sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sd
        public var sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sf
        public var sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sqli
        public var xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Xss

        public init(
            gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Gen,
            java: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Java,
            lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Lfi,
            ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Ma,
            php: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Php,
            rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rce,
            rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Rfi,
            sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sd,
            sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sf,
            sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Sqli,
            xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs.Xss
        ) {
            self.gen = gen
            self.java = java
            self.lfi = lfi
            self.ma = ma
            self.php = php
            self.rce = rce
            self.rfi = rfi
            self.sd = sd
            self.sf = sf
            self.sqli = sqli
            self.xss = xss
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.AiBots?
        public var botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.BotProtection?
        public var owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.Owasp?
        public var trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.TrafficSources?
        public var vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.VercelRuleset?

        public init(
            aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.AiBots? = nil,
            botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.BotProtection? = nil,
            owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.Owasp? = nil,
            trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.TrafficSources? = nil,
            vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules.VercelRuleset? = nil
        ) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object)
        indirect case object2(VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets.Object])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Active: Hashable, Sendable, JSON.Coded {
        public var changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.BotIdRoutes]?
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions]?
        public var crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules?
        public var rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets?

        @inline(never)
        public init(
            changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Ips],
            ownerId: String,
            projectKey: String,
            rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.BotIdRoutes]? = nil,
            conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Conditions]? = nil,
            crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Crs? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.LogHeaders? = nil,
            managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.ManagedRules? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Active.Rulesets? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Draft: Hashable, Sendable, JSON.Coded {
        public var changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.BotIdRoutes]?
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions]?
        public var crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules?
        public var rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets?

        @inline(never)
        public init(
            changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Ips],
            ownerId: String,
            projectKey: String,
            rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.BotIdRoutes]? = nil,
            conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Conditions]? = nil,
            crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Crs? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.LogHeaders? = nil,
            managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.ManagedRules? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Draft.Rulesets? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.BotIdRoutes]?
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions]?
        public var crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules?
        public var rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets?

        @inline(never)
        public init(
            changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Ips],
            ownerId: String,
            projectKey: String,
            rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.BotIdRoutes]? = nil,
            conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Conditions]? = nil,
            crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Crs? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.LogHeaders? = nil,
            managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.ManagedRules? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Get.Versions.Rulesets? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.BotIdRoutes.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "DELETE": .delete
            case "GET": .get
            case "HEAD": .head
            case "OPTIONS": .options
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .delete: "DELETE"
        case .get: "GET"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.BotIdRoutes {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case delete
        case get
        case head
        case options
        case patch
        case post
        case put
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Gen.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Java.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Lfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Ma.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Php.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rce.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sd.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sf.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sqli.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Xss.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Gen.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Java.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Java.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Lfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Lfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Ma.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Ma.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Php.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Php.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rce.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rce.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sd.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sd.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sf.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sf.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sqli.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sqli.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Xss.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Xss.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.AiBots.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.BotProtection.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.BotProtection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.Owasp.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.TrafficSources.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.AiBots.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtection: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.BotProtection.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.BotProtection.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.Owasp.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.Owasp.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.TrafficSources.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.TrafficSources.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.VercelRuleset.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.VercelRuleset.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) { return .object2(try VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.coder.parse(json: json)) }
                if json.isObject && json["valid"] == .bool(true) { return .object(try VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            validationErrors: JSON? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.validationErrors = validationErrors
            self.valid = .`true`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object.Valid,
            description: String?,
            validationErrors: JSON?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.description = description
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            validationErrors: [String],
            description: String? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.validationErrors = validationErrors
            self.description = description
            self.valid = .`false`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2.Valid,
            validationErrors: [String],
            description: String?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.validationErrors = validationErrors
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List.Action? = nil
        ) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.BotIdRoutes.Method
        public var path: String

        public init(id: String, method: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.BotIdRoutes.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes.Creator?

        public init(creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?

        public init(active: Bool, conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions.ConditionGroup], id: String, name: String, description: String? = nil) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Gen
        public var java: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Java
        public var lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Lfi
        public var ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Ma
        public var php: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Php
        public var rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rce
        public var rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rfi
        public var sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sd
        public var sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sf
        public var sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sqli
        public var xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Xss

        public init(
            gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Gen,
            java: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Java,
            lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Lfi,
            ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Ma,
            php: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Php,
            rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rce,
            rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Rfi,
            sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sd,
            sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sf,
            sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Sqli,
            xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs.Xss
        ) {
            self.gen = gen
            self.java = java
            self.lfi = lfi
            self.ma = ma
            self.php = php
            self.rce = rce
            self.rfi = rfi
            self.sd = sd
            self.sf = sf
            self.sqli = sqli
            self.xss = xss
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.AiBots?
        public var botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.BotProtection?
        public var owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.Owasp?
        public var trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.TrafficSources?
        public var vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.VercelRuleset?

        public init(
            aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.AiBots? = nil,
            botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.BotProtection? = nil,
            owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.Owasp? = nil,
            trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.TrafficSources? = nil,
            vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules.VercelRuleset? = nil
        ) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object)
        indirect case object2(VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets.Object])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Active: Hashable, Sendable, JSON.Coded {
        public var changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.BotIdRoutes]?
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions]?
        public var crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules?
        public var rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets?

        @inline(never)
        public init(
            changes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Ips],
            ownerId: String,
            projectKey: String,
            rules: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.BotIdRoutes]? = nil,
            conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Conditions]? = nil,
            crs: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Crs? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.LogHeaders? = nil,
            managedRules: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.ManagedRules? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.Config.Reply.Replace.Active.Rulesets? = nil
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.BotIdRoutes.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "DELETE": .delete
            case "GET": .get
            case "HEAD": .head
            case "OPTIONS": .options
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .delete: "DELETE"
        case .get: "GET"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.BotIdRoutes {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case delete
        case get
        case head
        case options
        case patch
        case post
        case put
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Gen.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Java.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Lfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Ma.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Php.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rce.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sd.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sf.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sqli.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Xss.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Gen.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Java.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Java.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Lfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Lfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Ma.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Ma.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Php.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Php.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rce.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rce.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sd.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sd.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sf.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sf.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sqli.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sqli.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Xss.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Xss.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.AiBots.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.BotProtection.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.BotProtection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.Owasp.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.TrafficSources.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.AiBots.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtection: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.BotProtection.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.BotProtection.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.Owasp.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.Owasp.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.TrafficSources.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.TrafficSources.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.VercelRuleset.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.VercelRuleset.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) { return .object2(try VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.coder.parse(json: json)) }
                if json.isObject && json["valid"] == .bool(true) { return .object(try VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            validationErrors: JSON? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.validationErrors = validationErrors
            self.valid = .`true`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object.Valid,
            description: String?,
            validationErrors: JSON?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.description = description
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            validationErrors: [String],
            description: String? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.validationErrors = validationErrors
            self.description = description
            self.valid = .`false`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2.Valid,
            validationErrors: [String],
            description: String?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.validationErrors = validationErrors
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List.Action? = nil
        ) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.BotIdRoutes.Method
        public var path: String

        public init(id: String, method: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.BotIdRoutes.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes.Creator?

        public init(creator: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Changes.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Conditions.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil
        ) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Gen
        public var java: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Java
        public var lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Lfi
        public var ma: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Ma
        public var php: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Php
        public var rce: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rce
        public var rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rfi
        public var sd: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sd
        public var sf: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sf
        public var sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sqli
        public var xss: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Xss

        public init(
            gen: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Gen,
            java: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Java,
            lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Lfi,
            ma: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Ma,
            php: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Php,
            rce: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rce,
            rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Rfi,
            sd: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sd,
            sf: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sf,
            sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Sqli,
            xss: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Crs.Xss
        ) {
            self.gen = gen
            self.java = java
            self.lfi = lfi
            self.ma = ma
            self.php = php
            self.rce = rce
            self.rfi = rfi
            self.sd = sd
            self.sf = sf
            self.sqli = sqli
            self.xss = xss
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.AiBots?
        public var botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.BotProtection?
        public var owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.Owasp?
        public var trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.TrafficSources?
        public var vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.VercelRuleset?

        public init(
            aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.AiBots? = nil,
            botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.BotProtection? = nil,
            owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.Owasp? = nil,
            trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.TrafficSources? = nil,
            vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.ManagedRules.VercelRuleset? = nil
        ) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object)
        indirect case object2(VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rules.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.Config.Reply.GetConfigVersion.Rulesets.Object])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.BotIdRoutes.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "*": .empty
            case "DELETE": .delete
            case "GET": .get
            case "HEAD": .head
            case "OPTIONS": .options
            case "PATCH": .patch
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .empty: "*"
        case .delete: "DELETE"
        case .get: "GET"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .patch: "PATCH"
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.BotIdRoutes {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case empty
        case delete
        case get
        case head
        case options
        case patch
        case post
        case put
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Gen.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Java.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Lfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Ma.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Php.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rce.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sd.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sf.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sqli.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Xss.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Gen.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Java.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Java.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Lfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Lfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Ma.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Ma.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Php.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Php.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rce.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rce.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sd.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sd.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sf.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sf.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sqli.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sqli.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Xss.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Xss.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.AiBots.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.BotProtection.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.BotProtection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.Owasp.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.TrafficSources.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.AiBots.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtection: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.BotProtection.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.BotProtection.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.Owasp.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.Owasp.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.TrafficSources.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.TrafficSources.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.VercelRuleset.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.VercelRuleset.Action? = nil,
            updatedAt: String? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.active = active
            self.action = action
            self.updatedAt = updatedAt
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Valid {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) { return .object2(try VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.coder.parse(json: json)) }
                if json.isObject && json["valid"] == .bool(true) { return .object(try VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            validationErrors: JSON? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.validationErrors = validationErrors
            self.valid = .`true`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object.Valid,
            description: String?,
            validationErrors: JSON?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.description = description
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            validationErrors: [String],
            description: String? = nil
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.validationErrors = validationErrors
            self.description = description
            self.valid = .`false`
        }

        private init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2.Valid,
            validationErrors: [String],
            description: String?
        ) {
            self.action = action
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.valid = valid
            self.validationErrors = validationErrors
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ex": .ex
            case "gt": .gt
            case "gte": .gte
            case "inc": .inc
            case "list": .list
            case "lt": .lt
            case "lte": .lte
            case "neq": .neq
            case "nex": .nex
            case "ninc": .ninc
            case "pre": .pre
            case "re": .re
            case "sub": .sub
            case "suf": .suf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ex: "ex"
        case .gt: "gt"
        case .gte: "gte"
        case .inc: "inc"
        case .list: "list"
        case .lt: "lt"
        case .lte: "lte"
        case .neq: "neq"
        case .nex: "nex"
        case .ninc: "ninc"
        case .pre: "pre"
        case .re: "re"
        case .sub: "sub"
        case .suf: "suf"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_category": .botCategory
            case "bot_name": .botName
            case "bot_protection": .botProtection
            case "bot_status": .botStatus
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "geo_as_number": .geoAsNumber
            case "geo_city": .geoCity
            case "geo_continent": .geoContinent
            case "geo_country": .geoCountry
            case "geo_country_region": .geoCountryRegion
            case "header": .header
            case "host": .host
            case "ip_address": .ipAddress
            case "ja3_digest": .ja3Digest
            case "ja4_digest": .ja4Digest
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "rate_limit_api_id": .rateLimitApiId
            case "raw_path": .rawPath
            case "region": .region
            case "response_code": .responseCode
            case "response_header": .responseHeader
            case "route": .route
            case "ruleset": .ruleset
            case "scheme": .scheme
            case "server_action": .serverAction
            case "shared_condition": .sharedCondition
            case "target_path": .targetPath
            case "traffic_source": .trafficSource
            case "trusted_source": .trustedSource
            case "user_agent": .userAgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botCategory: "bot_category"
        case .botName: "bot_name"
        case .botProtection: "bot_protection"
        case .botStatus: "bot_status"
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .geoAsNumber: "geo_as_number"
        case .geoCity: "geo_city"
        case .geoContinent: "geo_continent"
        case .geoCountry: "geo_country"
        case .geoCountryRegion: "geo_country_region"
        case .header: "header"
        case .host: "host"
        case .ipAddress: "ip_address"
        case .ja3Digest: "ja3_digest"
        case .ja4Digest: "ja4_digest"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .rateLimitApiId: "rate_limit_api_id"
        case .rawPath: "raw_path"
        case .region: "region"
        case .responseCode: "response_code"
        case .responseHeader: "response_header"
        case .route: "route"
        case .ruleset: "ruleset"
        case .scheme: "scheme"
        case .serverAction: "server_action"
        case .sharedCondition: "shared_condition"
        case .targetPath: "target_path"
        case .trafficSource: "traffic_source"
        case .trustedSource: "trusted_source"
        case .userAgent: "user_agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ex
        case gt
        case gte
        case inc
        case list
        case lt
        case lte
        case neq
        case nex
        case ninc
        case pre
        case re
        case sub
        case suf
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botCategory
        case botName
        case botProtection
        case botStatus
        case cookie
        case domainEnvironment
        case environment
        case geoAsNumber
        case geoCity
        case geoContinent
        case geoCountry
        case geoCountryRegion
        case header
        case host
        case ipAddress
        case ja3Digest
        case ja4Digest
        case method
        case path
        case `protocol`
        case query
        case rateLimitApiId
        case rawPath
        case region
        case responseCode
        case responseHeader
        case route
        case ruleset
        case scheme
        case serverAction
        case sharedCondition
        case targetPath
        case trafficSource
        case trustedSource
        case userAgent
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List.Action? = nil
        ) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.BotIdRoutes.Method
        public var path: String

        public init(id: String, method: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.BotIdRoutes.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes.Creator?

        public init(creator: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Changes.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?

        public init(active: Bool, conditionGroup: [VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Conditions.ConditionGroup], id: String, name: String, description: String? = nil) {
            self.active = active
            self.conditionGroup = conditionGroup
            self.id = id
            self.name = name
            self.description = description
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Gen
        public var java: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Java
        public var lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Lfi
        public var ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Ma
        public var php: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Php
        public var rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rce
        public var rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rfi
        public var sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sd
        public var sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sf
        public var sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sqli
        public var xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Xss

        public init(
            gen: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Gen,
            java: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Java,
            lfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Lfi,
            ma: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Ma,
            php: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Php,
            rce: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rce,
            rfi: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Rfi,
            sd: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sd,
            sf: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sf,
            sqli: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Sqli,
            xss: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Crs.Xss
        ) {
            self.gen = gen
            self.java = java
            self.lfi = lfi
            self.ma = ma
            self.php = php
            self.rce = rce
            self.rfi = rfi
            self.sd = sd
            self.sf = sf
            self.sqli = sqli
            self.xss = xss
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.AiBots?
        public var botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.BotProtection?
        public var owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.Owasp?
        public var trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.TrafficSources?
        public var vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.VercelRuleset?

        public init(
            aiBots: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.AiBots? = nil,
            botProtection: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.BotProtection? = nil,
            owasp: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.Owasp? = nil,
            trafficSources: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.TrafficSources? = nil,
            vercelRuleset: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.ManagedRules.VercelRuleset? = nil
        ) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object)
        indirect case object2(VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rules.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.Config.Reply.Activate {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.Config.Reply.Activate.Rulesets.Object])
        case other(JSON)
    }
}
