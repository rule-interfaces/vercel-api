public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has2: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.Has2.TypeValue
        public var key: String?
        public var value: Vercel.Value3?

        public init(type: Vercel.Has2.TypeValue, key: String? = nil, value: Vercel.Value3? = nil) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension Vercel.Has2.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cookie": .cookie
            case "domain_environment": .domainEnvironment
            case "environment": .environment
            case "header": .header
            case "headers": .headers
            case "host": .host
            case "initial_request_path": .initialRequestPath
            case "ip_address": .ipAddress
            case "method": .method
            case "path": .path
            case "protocol": .`protocol`
            case "query": .query
            case "region": .region
            case "scheme": .scheme
            case "trusted_source": .trustedSource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cookie: "cookie"
        case .domainEnvironment: "domain_environment"
        case .environment: "environment"
        case .header: "header"
        case .headers: "headers"
        case .host: "host"
        case .initialRequestPath: "initial_request_path"
        case .ipAddress: "ip_address"
        case .method: "method"
        case .path: "path"
        case .`protocol`: "protocol"
        case .query: "query"
        case .region: "region"
        case .scheme: "scheme"
        case .trustedSource: "trusted_source"
        case .other(let value): value
        }
    }
}

extension Vercel.Has2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cookie
        case domainEnvironment
        case environment
        case header
        case headers
        case host
        case initialRequestPath
        case ipAddress
        case method
        case path
        case `protocol`
        case query
        case region
        case scheme
        case trustedSource
        case other(String)
    }
}
