import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value4: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var active: Bool
        @Named("conditionGroup")
        public var conditionGroup: [Vercel.Value4.ConditionGroup]
        public var action: Vercel.Action5
        public var description: String?
        public var valid: Bool?
        @Named("validationErrors")
        public var validationErrors: Vercel.Value4.ValidationErrors?

        public init(
            name: String,
            active: Bool,
            conditionGroup: [Vercel.Value4.ConditionGroup],
            action: Vercel.Action5,
            description: String? = nil,
            valid: Bool? = nil,
            validationErrors: Vercel.Value4.ValidationErrors? = nil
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

extension Vercel.Value4.ConditionGroup.Conditions.TypeValue {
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

extension Vercel.Value4.ConditionGroup.Conditions.Op {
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

extension Vercel.Value4.ConditionGroup.Conditions.Value {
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

extension Vercel.Value4.ConditionGroup.Conditions {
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

extension Vercel.Value4.ConditionGroup.Conditions {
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

extension Vercel.Value4.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.Value4.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.Value4.ConditionGroup.Conditions.TypeValue
        public var op: Vercel.Value4.ConditionGroup.Conditions.Op
        public var neg: Bool?
        public var key: String?
        public var value: Vercel.Value4.ConditionGroup.Conditions.Value?

        public init(
            type: Vercel.Value4.ConditionGroup.Conditions.TypeValue,
            op: Vercel.Value4.ConditionGroup.Conditions.Op,
            neg: Bool? = nil,
            key: String? = nil,
            value: Vercel.Value4.ConditionGroup.Conditions.Value? = nil
        ) {
            self.type = type
            self.op = op
            self.neg = neg
            self.key = key
            self.value = value
        }
    }
}

extension Vercel.Value4.ValidationErrors {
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

extension Vercel.Value4 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [Vercel.Value4.ConditionGroup.Conditions]

        public init(conditions: [Vercel.Value4.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension Vercel.Value4 {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}
