import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracing: Hashable, Sendable, JSON.Coded {
        public var domains: String?
        @Named("ignorePaths")
        public var ignorePaths: [String]?
        @Named("samplingRules")
        public var samplingRules: [Vercel.Tracing.SamplingRules]?

        public init(domains: String? = nil, ignorePaths: [String]? = nil, samplingRules: [Vercel.Tracing.SamplingRules]? = nil) {
            self.domains = domains
            self.ignorePaths = ignorePaths
            self.samplingRules = samplingRules
        }
    }
}

extension Vercel.Tracing.SamplingRules.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension Vercel.Tracing.SamplingRules.Env {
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

extension Vercel.Tracing.SamplingRules {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case `internal`
        case other(String)
    }
}

extension Vercel.Tracing.SamplingRules {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingRules: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var destination: Vercel.Tracing.SamplingRules.Destination?
        public var env: Vercel.Tracing.SamplingRules.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, destination: Vercel.Tracing.SamplingRules.Destination? = nil, env: Vercel.Tracing.SamplingRules.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.destination = destination
            self.env = env
            self.requestPath = requestPath
        }
    }
}
