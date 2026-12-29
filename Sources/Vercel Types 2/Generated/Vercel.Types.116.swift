import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next18: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("totpVerified")
        public var totpVerified: Bool

        public init(enabled: Bool, totpVerified: Bool) {
            self.enabled = enabled
            self.totpVerified = totpVerified
        }
    }
}
