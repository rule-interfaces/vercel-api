import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake)
    public struct Next13: Hashable, Sendable, JSON.Coded {
        @Named("poolTier")
        public var poolTier: String?

        public init(poolTier: String? = nil) {
            self.poolTier = poolTier
        }
    }
}
