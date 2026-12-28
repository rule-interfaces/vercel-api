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

extension VercelContracts3.V1.Security.Firewall.TeamConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Request.ListQuery
            ) async throws(Vercel.Failure) -> [String: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List]
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects: HTTP.Interface {}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/security/firewall/team-config/projects"
        HTTP.Query.form(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects {
    public enum Request {}
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectIds")
        public var projectIds: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectIds: String, teamId: String? = nil, slug: String? = nil) {
            self.projectIds = projectIds
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects {
    public enum Reply {}
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String
        @Named("avatarDarkModeUrl")
        public var avatarDarkModeUrl: String?
        @Named("avatarUrl")
        public var avatarUrl: String?
        public var config: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config?

        @inline(never)
        public init(
            id: String,
            name: String,
            slug: String,
            avatarDarkModeUrl: String? = nil,
            avatarUrl: String? = nil,
            config: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config? = nil
        ) {
            self.id = id
            self.name = name
            self.slug = slug
            self.avatarDarkModeUrl = avatarDarkModeUrl
            self.avatarUrl = avatarUrl
            self.config = config
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.BotIdRoutes.Method {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.BotIdRoutes {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes.Creator.TypeValue {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes.Creator.TypeValue
        public var name: String?

        public init(id: String, type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes.Creator.TypeValue, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.Op {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.TypeValue {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.Value {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Gen.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Gen {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Java.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Java {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Lfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Lfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Ma.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Ma {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Php.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Php {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rce.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rce {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rfi.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rfi {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sd.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sd {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sf.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sf {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sqli.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sqli {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Xss.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Xss {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gen: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Gen.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Gen.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Java: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Java.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Java.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Lfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Lfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ma: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Ma.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Ma.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Php: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Php.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Php.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rce: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rce.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rce.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rfi: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rfi.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rfi.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sd: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sd.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sd.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sf: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sf.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sf.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqli: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sqli.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sqli.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Xss: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Xss.Action
        public var active: Bool

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Xss.Action, active: Bool) {
            self.action = action
            self.active = active
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Ips.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Ips {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.AiBots.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.BotProtection.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.BotProtection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.Owasp.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.TrafficSources.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.AiBots.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.AiBots.Action? = nil,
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotProtection: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.BotProtection.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.BotProtection.Action? = nil,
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.Owasp.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.Owasp.Action? = nil,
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.TrafficSources.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.TrafficSources.Action? = nil,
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.VercelRuleset.Action?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            active: Bool,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.VercelRuleset.Action? = nil,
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate.Redirect? = nil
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.Op {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.TypeValue {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.Value {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Valid {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate.Redirect? = nil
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.Op {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.TypeValue {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.Value {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Valid {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2 {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["valid"] == .bool(false) {
                    return .object2(try VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.coder.parse(json: json))
                }
                if json.isObject && json["valid"] == .bool(true) {
                    return .object(try VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Valid
        public var description: String?
        @Named("validationErrors")
        public var validationErrors: JSON?

        public init(
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup],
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
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object.Valid,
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup]
        public var id: String
        public var name: String
        public let valid: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Valid
        @Named("validationErrors")
        public var validationErrors: [String]
        public var description: String?

        public init(
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup],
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
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Action,
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.ConditionGroup],
            id: String,
            name: String,
            valid: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2.Valid,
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.Op {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.TypeValue {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.Value {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.Op
        public var type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.Value?

        public init(
            op: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.Op,
            type: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate.Redirect? = nil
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions]

        public init(conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mitigate: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate?

        public init(mitigate: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action.Mitigate? = nil) {
            self.mitigate = mitigate
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.LogHeaders {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit.Action {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit.Algo {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit.Action?

        public init(
            algo: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object {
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.coder).json(value)
                case .object(let value): try JSON.Dictionary(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.ConditionGroup],
            id: String,
            name: String,
            description: String? = nil,
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List.Action? = nil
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit?
        public var redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.Redirect?

        public init(
            action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.LogHeaders? = nil,
            rateLimit: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.RateLimit? = nil,
            redirect: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object.Redirect? = nil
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var method: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.BotIdRoutes.Method
        public var path: String

        public init(id: String, method: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.BotIdRoutes.Method, path: String) {
            self.id = id
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Changes: Hashable, Sendable, JSON.Coded {
        public var creator: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes.Creator?

        public init(creator: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes.Creator? = nil) {
            self.creator = creator
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup]
        public var id: String
        public var name: String
        public var description: String?

        public init(
            active: Bool,
            conditionGroup: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions.ConditionGroup],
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Crs: Hashable, Sendable, JSON.Coded {
        public var gen: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Gen
        public var java: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Java
        public var lfi: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Lfi
        public var ma: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Ma
        public var php: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Php
        public var rce: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rce
        public var rfi: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rfi
        public var sd: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sd
        public var sf: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sf
        public var sqli: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sqli
        public var xss: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Xss

        public init(
            gen: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Gen,
            java: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Java,
            lfi: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Lfi,
            ma: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Ma,
            php: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Php,
            rce: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rce,
            rfi: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Rfi,
            sd: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sd,
            sf: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sf,
            sqli: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Sqli,
            xss: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs.Xss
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

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Ips.Action
        public var hostname: String
        public var id: String
        public var ip: String
        public var notes: String?

        public init(action: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Ips.Action, hostname: String, id: String, ip: String, notes: String? = nil) {
            self.action = action
            self.hostname = hostname
            self.id = id
            self.ip = ip
            self.notes = notes
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.AiBots?
        public var botProtection: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.BotProtection?
        public var owasp: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.Owasp?
        public var trafficSources: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.TrafficSources?
        public var vercelRuleset: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.VercelRuleset?

        public init(
            aiBots: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.AiBots? = nil,
            botProtection: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.BotProtection? = nil,
            owasp: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.Owasp? = nil,
            trafficSources: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.TrafficSources? = nil,
            vercelRuleset: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules.VercelRuleset? = nil
        ) {
            self.aiBots = aiBots
            self.botProtection = botProtection
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    public enum Rules: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object)
        indirect case object2(VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config {
    public enum Rulesets: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.List])
        indirect case object([String: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets.Object])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var changes: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes]
        @Named("firewallEnabled")
        public var firewallEnabled: Bool
        public var id: String
        public var ips: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Ips]
        @Named("ownerId")
        public var ownerId: String
        @Named("projectKey")
        public var projectKey: String
        public var rules: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules]
        @Named("updatedAt")
        public var updatedAt: String
        public var version: Double
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.BotIdRoutes]?
        public var conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions]?
        public var crs: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs?
        @Named("logHeaders")
        public var logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules?
        public var rulesets: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets?

        @inline(never)
        public init(
            changes: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Changes],
            firewallEnabled: Bool,
            id: String,
            ips: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Ips],
            ownerId: String,
            projectKey: String,
            rules: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rules],
            updatedAt: String,
            version: Double,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.BotIdRoutes]? = nil,
            conditions: [VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Conditions]? = nil,
            crs: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Crs? = nil,
            logHeaders: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.LogHeaders? = nil,
            managedRules: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.ManagedRules? = nil,
            rulesets: VercelContracts3.V1.Security.Firewall.TeamConfig.Projects.Reply.List.Config.Rulesets? = nil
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
