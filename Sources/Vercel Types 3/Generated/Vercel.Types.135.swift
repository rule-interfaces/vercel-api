public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSummary: Hashable, Sendable, JSON.Coded {
        public var failed: Double
        public var pending: Double
        public var succeeded: Double
        public var total: Double

        public init(failed: Double, pending: Double, succeeded: Double, total: Double) {
            self.failed = failed
            self.pending = pending
            self.succeeded = succeeded
            self.total = total
        }
    }
}
