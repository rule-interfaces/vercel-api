public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionGroup: Hashable, Sendable, JSON.Coded {
        public var conditions: [Vercel.ConditionGroup.Conditions]

        public init(conditions: [Vercel.ConditionGroup.Conditions]) {
            self.conditions = conditions
        }
    }
}

extension Vercel.ConditionGroup.Conditions.Op {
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

extension Vercel.ConditionGroup.Conditions.TypeValue {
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

extension Vercel.ConditionGroup.Conditions.Value {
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

extension Vercel.ConditionGroup.Conditions {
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

extension Vercel.ConditionGroup.Conditions {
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

extension Vercel.ConditionGroup.Conditions {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.ConditionGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var op: Vercel.ConditionGroup.Conditions.Op
        public var type: Vercel.ConditionGroup.Conditions.TypeValue
        public var key: String?
        public var neg: Bool?
        public var value: Vercel.ConditionGroup.Conditions.Value?

        public init(
            op: Vercel.ConditionGroup.Conditions.Op,
            type: Vercel.ConditionGroup.Conditions.TypeValue,
            key: String? = nil,
            neg: Bool? = nil,
            value: Vercel.ConditionGroup.Conditions.Value? = nil
        ) {
            self.op = op
            self.type = type
            self.key = key
            self.neg = neg
            self.value = value
        }
    }
}
