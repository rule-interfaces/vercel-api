import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: Vercel.Sampling.TypeValue
        public var env: Vercel.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: Vercel.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(rate: Double, type: Vercel.Sampling.TypeValue, env: Vercel.Sampling.Env?, requestPath: String?) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension Vercel.Sampling.Env {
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

extension Vercel.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}
