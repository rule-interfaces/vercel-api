import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathValue: Hashable, Sendable, JSON.Coded {
        public var exact: String?
        @Named("startsWith")
        public var startsWith: String?

        public init(exact: String? = nil, startsWith: String? = nil) {
            self.exact = exact
            self.startsWith = startsWith
        }
    }
}
