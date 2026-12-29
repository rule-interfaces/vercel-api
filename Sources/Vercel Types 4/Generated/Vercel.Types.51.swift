import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match3: Hashable, Sendable, JSON.Coded {
        public var path: Vercel.PathValue?
        public var method: [String]?
        @Named("queryString")
        public var queryString: [Vercel.QueryString]?
        public var headers: [Vercel.QueryString]?

        public init(path: Vercel.PathValue? = nil, method: [String]? = nil, queryString: [Vercel.QueryString]? = nil, headers: [Vercel.QueryString]? = nil) {
            self.path = path
            self.method = method
            self.queryString = queryString
            self.headers = headers
        }
    }
}
