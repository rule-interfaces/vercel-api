import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildEntitlements: Hashable, Sendable, JSON.Coded {
        @Named("enhancedBuilds")
        public var enhancedBuilds: Bool?

        public init(enhancedBuilds: Bool? = nil) {
            self.enhancedBuilds = enhancedBuilds
        }
    }
}
