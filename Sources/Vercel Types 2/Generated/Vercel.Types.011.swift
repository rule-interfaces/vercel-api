import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirects: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var source: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var permanent: Bool?
        @Named("preserveQueryParams")
        public var preserveQueryParams: Bool?
        public var query: Bool?
        public var sensitive: Bool?
        @Named("statusCode")
        public var statusCode: Double?

        public init(
            destination: String,
            source: String,
            caseSensitive: Bool? = nil,
            permanent: Bool? = nil,
            preserveQueryParams: Bool? = nil,
            query: Bool? = nil,
            sensitive: Bool? = nil,
            statusCode: Double? = nil
        ) {
            self.destination = destination
            self.source = source
            self.caseSensitive = caseSensitive
            self.permanent = permanent
            self.preserveQueryParams = preserveQueryParams
            self.query = query
            self.sensitive = sensitive
            self.statusCode = statusCode
        }
    }
}
