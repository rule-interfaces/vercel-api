import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VcrRepositoryList: Hashable, Sendable, JSON.Coded {
        public var repositories: [Vercel.VcrRepository]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(repositories: [Vercel.VcrRepository], nextCursor: String? = nil) {
            self.repositories = repositories
            self.nextCursor = nextCursor
        }
    }
}
