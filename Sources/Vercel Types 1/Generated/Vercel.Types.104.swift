import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardedClaims: Hashable, Sendable, JSON.Coded {
        @Named("idToken")
        public var idToken: [String]?

        public init(idToken: [String]? = nil) {
            self.idToken = idToken
        }
    }
}

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var scopes: [String]?
        public var sub: String?
        public var iss: String?
        public var aud: String?
        @Named("additionalClaims")
        public var additionalClaims: JSON?
        public var ttl: Double?
        @Named("useClientCredentials")
        public var useClientCredentials: Bool?

        public init(
            enabled: Bool? = nil,
            scopes: [String]? = nil,
            sub: String? = nil,
            iss: String? = nil,
            aud: String? = nil,
            additionalClaims: JSON? = nil,
            ttl: Double? = nil,
            useClientCredentials: Bool? = nil
        ) {
            self.enabled = enabled
            self.scopes = scopes
            self.sub = sub
            self.iss = iss
            self.aud = aud
            self.additionalClaims = additionalClaims
            self.ttl = ttl
            self.useClientCredentials = useClientCredentials
        }
    }
}
