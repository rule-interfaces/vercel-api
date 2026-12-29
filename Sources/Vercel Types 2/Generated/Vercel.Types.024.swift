import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var rate: Double
        public var env: Vercel.Sampling2.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(type: String, rate: Double, env: Vercel.Sampling2.Env? = nil, requestPath: String? = nil) {
            self.type = type
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension Vercel.Sampling2.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension Vercel.Sampling2 {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}
