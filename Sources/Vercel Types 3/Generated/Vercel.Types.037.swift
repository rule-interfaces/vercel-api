import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var prefix: String?
        @Named("environmentOverrides")
        public var environmentOverrides: Vercel.Secrets.EnvironmentOverrides?

        public init(name: String, value: String, prefix: String? = nil, environmentOverrides: Vercel.Secrets.EnvironmentOverrides? = nil) {
            self.name = name
            self.value = value
            self.prefix = prefix
            self.environmentOverrides = environmentOverrides
        }
    }
}

extension Vercel.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentOverrides: Hashable, Sendable, JSON.Coded {
        public var development: String?
        public var preview: String?
        public var production: String?

        public init(development: String? = nil, preview: String? = nil, production: String? = nil) {
            self.development = development
            self.preview = preview
            self.production = production
        }
    }
}
