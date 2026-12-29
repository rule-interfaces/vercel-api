public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientAssertion: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var ttl: Double?
        public var claims: JSON?

        public init(type: String? = nil, ttl: Double? = nil, claims: JSON? = nil) {
            self.type = type
            self.ttl = ttl
            self.claims = claims
        }
    }
}
