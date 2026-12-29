import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasons: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var description: String

        public init(slug: String, description: String) {
            self.slug = slug
            self.description = description
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repl: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("supportsReadOnlyMode")
        public var supportsReadOnlyMode: Bool
        @Named("welcomeMessage")
        public var welcomeMessage: String?

        public init(enabled: Bool, supportsReadOnlyMode: Bool, welcomeMessage: String? = nil) {
            self.enabled = enabled
            self.supportsReadOnlyMode = supportsReadOnlyMode
            self.welcomeMessage = welcomeMessage
        }
    }
}
