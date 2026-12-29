public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skipped: Hashable, Sendable, JSON.Coded {
        public var reason: String

        public init(reason: String) {
            self.reason = reason
        }
    }
}
