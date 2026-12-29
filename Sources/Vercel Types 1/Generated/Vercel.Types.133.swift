import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BootstrappingStarted: Hashable, Sendable, JSON.Coded {
        @Named("startedAt")
        public var startedAt: Double

        public init(startedAt: Double) {
            self.startedAt = startedAt
        }
    }
}
