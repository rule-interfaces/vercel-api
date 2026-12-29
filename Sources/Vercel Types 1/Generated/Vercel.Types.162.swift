public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeReviewSelection: Hashable, Sendable, JSON.Coded {
        public var initial: Bool
        public var submitted: Bool

        public init(initial: Bool, submitted: Bool) {
            self.initial = initial
            self.submitted = submitted
        }
    }
}
