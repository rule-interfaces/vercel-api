public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedZones: Hashable, Sendable, JSON.Coded {
        public var count: Double

        public init(count: Double) {
            self.count = count
        }
    }
}
