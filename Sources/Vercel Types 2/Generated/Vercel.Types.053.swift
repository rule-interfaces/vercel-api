import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination8: Hashable, Sendable, JSON.Coded {
        @Named("nextCursor")
        public var nextCursor: String?

        public init(nextCursor: String? = nil) {
            self.nextCursor = nextCursor
        }
    }
}
