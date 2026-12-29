public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Build: Hashable, Sendable, JSON.Coded {
        public var env: [String]

        public init(env: [String]) {
            self.env = env
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var config: JSON?
        public var src: String?

        public init(use: String, config: JSON? = nil, src: String? = nil) {
            self.use = use
            self.config = config
            self.src = src
        }
    }
}
