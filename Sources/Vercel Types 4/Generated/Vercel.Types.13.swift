import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alias: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var environment: Vercel.Alias.Environment
        public var target: Vercel.Alias.Target
        @Named("configuredBy")
        public var configuredBy: Vercel.Alias.ConfiguredBy?
        @Named("configuredChangedAt")
        public var configuredChangedAt: Double?
        @Named("createdAt")
        public var createdAt: Double?
        public var deployment: Vercel.Deployment2?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?

        @inline(never)
        public init(
            domain: String,
            environment: Vercel.Alias.Environment,
            target: Vercel.Alias.Target,
            configuredBy: Vercel.Alias.ConfiguredBy? = nil,
            configuredChangedAt: Double? = nil,
            createdAt: Double? = nil,
            deployment: Vercel.Deployment2? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil
        ) {
            self.domain = domain
            self.environment = environment
            self.target = target
            self.configuredBy = configuredBy
            self.configuredChangedAt = configuredChangedAt
            self.createdAt = createdAt
            self.deployment = deployment
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}

extension Vercel.Alias.ConfiguredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "CNAME": .cname
            case "dns-01": .dns01
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .cname: "CNAME"
        case .dns01: "dns-01"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension Vercel.Alias.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.Alias.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREVIEW": .preview
            case "PRODUCTION": .production
            case "STAGING": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "PREVIEW"
        case .production: "PRODUCTION"
        case .staging: "STAGING"
        case .other(let value): value
        }
    }
}

extension Vercel.Alias {
    public enum ConfiguredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case cname
        case dns01
        case http
        case other(String)
    }
}

extension Vercel.Alias {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Alias {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case staging
        case other(String)
    }
}
