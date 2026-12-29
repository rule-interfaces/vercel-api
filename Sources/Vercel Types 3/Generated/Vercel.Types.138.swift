import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictConnectors: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("updatedAt")
        public var updatedAt: Double

        public init(enabled: Bool, updatedAt: Double) {
            self.enabled = enabled
            self.updatedAt = updatedAt
        }
    }
}
