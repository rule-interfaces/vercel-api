import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next12: Hashable, Sendable, JSON.Coded {
        @Named("autoAddReviewers")
        public var autoAddReviewers: Bool
        public var enabled: Bool

        public init(autoAddReviewers: Bool, enabled: Bool) {
            self.autoAddReviewers = autoAddReviewers
            self.enabled = enabled
        }
    }
}
