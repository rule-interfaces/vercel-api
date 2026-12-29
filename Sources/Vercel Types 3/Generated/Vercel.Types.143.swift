import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Next4: Hashable, Sendable, JSON.Coded {
        @Named("branchMatcher")
        public var branchMatcher: Vercel.BranchMatcher?

        public init(branchMatcher: Vercel.BranchMatcher? = nil) {
            self.branchMatcher = branchMatcher
        }
    }
}
