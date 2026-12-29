import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSrcNormalizationRules: Hashable, Sendable, JSON.Coded {
        public var defaults: [Vercel.ConnectSrcNormalizationRules.Defaults]
        @Named("disabledDefaults")
        public var disabledDefaults: [String]
        @Named("userRules")
        public var userRules: [Vercel.ConnectSrcNormalizationRules.UserRules]

        public init(defaults: [Vercel.ConnectSrcNormalizationRules.Defaults], disabledDefaults: [String], userRules: [Vercel.ConnectSrcNormalizationRules.UserRules]) {
            self.defaults = defaults
            self.disabledDefaults = disabledDefaults
            self.userRules = userRules
        }
    }
}

extension Vercel.ConnectSrcNormalizationRules {
    @Coded(keys: .snake)
    public struct Defaults: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool
        public var id: String
        public var justification: String?

        public init(disabled: Bool, id: String, justification: String? = nil) {
            self.disabled = disabled
            self.id = id
            self.justification = justification
        }
    }
}

extension Vercel.ConnectSrcNormalizationRules {
    @Coded(keys: .snake)
    public struct UserRules: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var justification: String?

        public init(pattern: String, justification: String? = nil) {
            self.pattern = pattern
            self.justification = justification
        }
    }
}
