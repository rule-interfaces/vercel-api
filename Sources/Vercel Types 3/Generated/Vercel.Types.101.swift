public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerConfig: Hashable, Sendable, JSON.Coded {
        public var issuer: String?
        public var authorizationEndpoint: String?
        public var tokenEndpoint: String?
        public var userinfoEndpoint: String?
        public var jwksUri: String?
        public var jwks: Vercel.ServerConfig.Jwks?
        public var revocationEndpoint: String?
        public var introspectionEndpoint: String?
        public var endSessionEndpoint: String?
        public var deviceAuthorizationEndpoint: String?
        public var registrationEndpoint: String?
        public var responseTypesSupported: [String]?
        public var tokenEndpointAuthMethodsSupported: [String]?
        public var tokenEndpointAuthSigningAlgValuesSupported: [String]?
        public var scopesSupported: [String]?
        public var grantTypesSupported: [String]?
        public var authorizationGrantProfilesSupported: [String]?
        public var identityChainingRequestedTokenTypesSupported: [String]?
        public var responseModesSupported: [String]?
        public var subjectTypesSupported: [String]?
        public var idTokenSigningAlgValuesSupported: [String]?
        public var idTokenEncryptionAlgValuesSupported: [String]?
        public var idTokenEncryptionEncValuesSupported: [String]?
        public var claimTypesSupported: [String]?
        public var claimsSupported: [String]?
        public var codeChallengeMethodsSupported: [String]?
        public var promptValuesSupported: [String]?
        public var claimsParameterSupported: Bool?
        public var requestParameterSupported: Bool?
        public var requestUriParameterSupported: Bool?
        public var requireRequestUriRegistration: Bool?
        public var serviceDocumentation: String?
        public var opPolicyUri: String?
        public var opTosUri: String?
        public var logoUri: String?
        public var clientIdMetadataDocumentSupported: Bool?
        public var authorizationDetailsTypesSupported: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(
            issuer: String? = nil,
            authorizationEndpoint: String? = nil,
            tokenEndpoint: String? = nil,
            userinfoEndpoint: String? = nil,
            jwksUri: String? = nil,
            jwks: Vercel.ServerConfig.Jwks? = nil,
            revocationEndpoint: String? = nil,
            introspectionEndpoint: String? = nil,
            endSessionEndpoint: String? = nil,
            deviceAuthorizationEndpoint: String? = nil,
            registrationEndpoint: String? = nil,
            responseTypesSupported: [String]? = nil,
            tokenEndpointAuthMethodsSupported: [String]? = nil,
            tokenEndpointAuthSigningAlgValuesSupported: [String]? = nil,
            scopesSupported: [String]? = nil,
            grantTypesSupported: [String]? = nil,
            authorizationGrantProfilesSupported: [String]? = nil,
            identityChainingRequestedTokenTypesSupported: [String]? = nil,
            responseModesSupported: [String]? = nil,
            subjectTypesSupported: [String]? = nil,
            idTokenSigningAlgValuesSupported: [String]? = nil,
            idTokenEncryptionAlgValuesSupported: [String]? = nil,
            idTokenEncryptionEncValuesSupported: [String]? = nil,
            claimTypesSupported: [String]? = nil,
            claimsSupported: [String]? = nil,
            codeChallengeMethodsSupported: [String]? = nil,
            promptValuesSupported: [String]? = nil,
            claimsParameterSupported: Bool? = nil,
            requestParameterSupported: Bool? = nil,
            requestUriParameterSupported: Bool? = nil,
            requireRequestUriRegistration: Bool? = nil,
            serviceDocumentation: String? = nil,
            opPolicyUri: String? = nil,
            opTosUri: String? = nil,
            logoUri: String? = nil,
            clientIdMetadataDocumentSupported: Bool? = nil,
            authorizationDetailsTypesSupported: [String]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.issuer = issuer
            self.authorizationEndpoint = authorizationEndpoint
            self.tokenEndpoint = tokenEndpoint
            self.userinfoEndpoint = userinfoEndpoint
            self.jwksUri = jwksUri
            self.jwks = jwks
            self.revocationEndpoint = revocationEndpoint
            self.introspectionEndpoint = introspectionEndpoint
            self.endSessionEndpoint = endSessionEndpoint
            self.deviceAuthorizationEndpoint = deviceAuthorizationEndpoint
            self.registrationEndpoint = registrationEndpoint
            self.responseTypesSupported = responseTypesSupported
            self.tokenEndpointAuthMethodsSupported = tokenEndpointAuthMethodsSupported
            self.tokenEndpointAuthSigningAlgValuesSupported = tokenEndpointAuthSigningAlgValuesSupported
            self.scopesSupported = scopesSupported
            self.grantTypesSupported = grantTypesSupported
            self.authorizationGrantProfilesSupported = authorizationGrantProfilesSupported
            self.identityChainingRequestedTokenTypesSupported = identityChainingRequestedTokenTypesSupported
            self.responseModesSupported = responseModesSupported
            self.subjectTypesSupported = subjectTypesSupported
            self.idTokenSigningAlgValuesSupported = idTokenSigningAlgValuesSupported
            self.idTokenEncryptionAlgValuesSupported = idTokenEncryptionAlgValuesSupported
            self.idTokenEncryptionEncValuesSupported = idTokenEncryptionEncValuesSupported
            self.claimTypesSupported = claimTypesSupported
            self.claimsSupported = claimsSupported
            self.codeChallengeMethodsSupported = codeChallengeMethodsSupported
            self.promptValuesSupported = promptValuesSupported
            self.claimsParameterSupported = claimsParameterSupported
            self.requestParameterSupported = requestParameterSupported
            self.requestUriParameterSupported = requestUriParameterSupported
            self.requireRequestUriRegistration = requireRequestUriRegistration
            self.serviceDocumentation = serviceDocumentation
            self.opPolicyUri = opPolicyUri
            self.opTosUri = opTosUri
            self.logoUri = logoUri
            self.clientIdMetadataDocumentSupported = clientIdMetadataDocumentSupported
            self.authorizationDetailsTypesSupported = authorizationDetailsTypesSupported
            self.additional = additional
        }
    }
}

extension Vercel.ServerConfig.Jwks.Keys.Use {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sig": .sig
            case "enc": .enc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sig: "sig"
        case .enc: "enc"
        case .other(let value): value
        }
    }
}

extension Vercel.ServerConfig.Jwks.Keys {
    public enum Use: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sig
        case enc
        case other(String)
    }
}

extension Vercel.ServerConfig.Jwks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public var kty: String
        public var kid: String?
        public var use: Vercel.ServerConfig.Jwks.Keys.Use?
        public var keyOps: [String]?
        public var alg: String?
        @Rest
        public var additional: [String: JSON]

        public init(kty: String, kid: String? = nil, use: Vercel.ServerConfig.Jwks.Keys.Use? = nil, keyOps: [String]? = nil, alg: String? = nil, additional: [String: JSON] = [:]) {
            self.kty = kty
            self.kid = kid
            self.use = use
            self.keyOps = keyOps
            self.alg = alg
            self.additional = additional
        }
    }
}

extension Vercel.ServerConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jwks: Hashable, Sendable, JSON.Coded {
        public var keys: [Vercel.ServerConfig.Jwks.Keys]
        @Rest
        public var additional: [String: JSON]

        public init(keys: [Vercel.ServerConfig.Jwks.Keys], additional: [String: JSON] = [:]) {
            self.keys = keys
            self.additional = additional
        }
    }
}
