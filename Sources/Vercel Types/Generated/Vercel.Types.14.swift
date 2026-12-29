import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allow: Hashable, Sendable, JSON.Coded {
        public var match: Vercel.Match3?
        public var transform: [Vercel.Allow.Transform]?
        @Named("forwardURL")
        public var forwardUrl: String?
        public var response: Vercel.Allow.Response?

        public init(match: Vercel.Match3? = nil, transform: [Vercel.Allow.Transform]? = nil, forwardUrl: String? = nil, response: Vercel.Allow.Response? = nil) {
            self.match = match
            self.transform = transform
            self.forwardUrl = forwardUrl
            self.response = response
        }
    }
}

extension Vercel.Allow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transform: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?

        public init(headers: [String: String]? = nil) {
            self.headers = headers
        }
    }
}

extension Vercel.Allow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: Int64
        public var headers: [String: String]?
        public var body: String?
        @Named("contentType")
        public var contentType: String?

        public init(statusCode: Int64, headers: [String: String]? = nil, body: String? = nil, contentType: String? = nil) {
            self.statusCode = statusCode
            self.headers = headers
            self.body = body
            self.contentType = contentType
        }
    }
}
