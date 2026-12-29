import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var date: Double
        @Named("deploymentId")
        public var deploymentId: String
        public var id: String
        public var serial: String
        public var created: Double?
        public var info: Vercel.Info?
        public var proxy: Vercel.Payload.Proxy?
        @Named("requestId")
        public var requestId: String?
        @Named("statusCode")
        public var statusCode: Double?
        public var text: String?

        public init(
            date: Double,
            deploymentId: String,
            id: String,
            serial: String,
            created: Double? = nil,
            info: Vercel.Info? = nil,
            proxy: Vercel.Payload.Proxy? = nil,
            requestId: String? = nil,
            statusCode: Double? = nil,
            text: String? = nil
        ) {
            self.date = date
            self.deploymentId = deploymentId
            self.id = id
            self.serial = serial
            self.created = created
            self.info = info
            self.proxy = proxy
            self.requestId = requestId
            self.statusCode = statusCode
            self.text = text
        }
    }
}

extension Vercel.Payload.Proxy.VercelCache {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BYPASS": .bypass
            case "HIT": .hit
            case "MISS": .miss
            case "PRERENDER": .prerender
            case "REVALIDATED": .revalidated
            case "STALE": .stale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "BYPASS"
        case .hit: "HIT"
        case .miss: "MISS"
        case .prerender: "PRERENDER"
        case .revalidated: "REVALIDATED"
        case .stale: "STALE"
        case .other(let value): value
        }
    }
}

extension Vercel.Payload.Proxy.WafAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bypass": .bypass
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
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension Vercel.Payload.Proxy {
    public enum VercelCache: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case hit
        case miss
        case prerender
        case revalidated
        case stale
        case other(String)
    }
}

extension Vercel.Payload.Proxy {
    public enum WafAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension Vercel.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proxy: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var method: String
        public var timestamp: Double
        @Named("cacheId")
        public var cacheId: String?
        @Named("clientIp")
        public var clientIp: String?
        @Named("lambdaRegion")
        public var lambdaRegion: String?
        public var path: String?
        @Named("pathType")
        public var pathType: String?
        @Named("pathTypeVariant")
        public var pathTypeVariant: String?
        public var referer: String?
        public var region: String?
        @Named("responseByteSize")
        public var responseByteSize: Double?
        public var scheme: String?
        @Named("statusCode")
        public var statusCode: Double?
        @Named("userAgent")
        public var userAgent: [String]?
        @Named("vercelCache")
        public var vercelCache: Vercel.Payload.Proxy.VercelCache?
        @Named("vercelId")
        public var vercelId: String?
        @Named("wafAction")
        public var wafAction: Vercel.Payload.Proxy.WafAction?
        @Named("wafRuleId")
        public var wafRuleId: String?

        public init(
            host: String,
            method: String,
            timestamp: Double,
            cacheId: String? = nil,
            clientIp: String? = nil,
            lambdaRegion: String? = nil,
            path: String? = nil,
            pathType: String? = nil,
            pathTypeVariant: String? = nil,
            referer: String? = nil,
            region: String? = nil,
            responseByteSize: Double? = nil,
            scheme: String? = nil,
            statusCode: Double? = nil,
            userAgent: [String]? = nil,
            vercelCache: Vercel.Payload.Proxy.VercelCache? = nil,
            vercelId: String? = nil,
            wafAction: Vercel.Payload.Proxy.WafAction? = nil,
            wafRuleId: String? = nil
        ) {
            self.host = host
            self.method = method
            self.timestamp = timestamp
            self.cacheId = cacheId
            self.clientIp = clientIp
            self.lambdaRegion = lambdaRegion
            self.path = path
            self.pathType = pathType
            self.pathTypeVariant = pathTypeVariant
            self.referer = referer
            self.region = region
            self.responseByteSize = responseByteSize
            self.scheme = scheme
            self.statusCode = statusCode
            self.userAgent = userAgent
            self.vercelCache = vercelCache
            self.vercelId = vercelId
            self.wafAction = wafAction
            self.wafRuleId = wafRuleId
        }
    }
}
