public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Vercel {
    public enum ConnectConnectorCreateData: Hashable, Sendable, JSON.Coded {
        indirect case typeOauth(Vercel.ConnectConnectorCreateData.TypeOauth)
        indirect case typeApiKey(Vercel.ConnectConnectorCreateData.TypeApiKey)
        indirect case typeGithub(Vercel.ConnectConnectorCreateData.TypeGithub)
        indirect case typeLinear(Vercel.ConnectConnectorCreateData.TypeLinear)
        indirect case typeLinq(Vercel.ConnectConnectorCreateData.TypeLinq)
        indirect case typeSalesforce(Vercel.ConnectConnectorCreateData.TypeSalesforce)
        indirect case typeSendblue(Vercel.ConnectConnectorCreateData.TypeSendblue)
        indirect case typeSlack(Vercel.ConnectConnectorCreateData.TypeSlack)
        indirect case typeSnowflake(Vercel.ConnectConnectorCreateData.TypeSnowflake)
        indirect case typeSnowflakeWif(Vercel.ConnectConnectorCreateData.TypeSnowflakeWif)
        indirect case typePhoton(Vercel.ConnectConnectorCreateData.TypePhoton)
        indirect case typeOther(JSON)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks.Keys.Use {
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

extension Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks.Keys {
    public enum Use: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sig
        case enc
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public var kty: String
        public var kid: String?
        public var use: Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks.Keys.Use?
        public var keyOps: [String]?
        public var alg: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            kty: String,
            kid: String? = nil,
            use: Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks.Keys.Use? = nil,
            keyOps: [String]? = nil,
            alg: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.kty = kty
            self.kid = kid
            self.use = use
            self.keyOps = keyOps
            self.alg = alg
            self.additional = additional
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jwks: Hashable, Sendable, JSON.Coded {
        public var keys: [Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks.Keys]
        @Rest
        public var additional: [String: JSON]

        public init(keys: [Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks.Keys], additional: [String: JSON] = [:]) {
            self.keys = keys
            self.additional = additional
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerConfig: Hashable, Sendable, JSON.Coded {
        public var issuer: String?
        public var authorizationEndpoint: String?
        public var tokenEndpoint: String?
        public var userinfoEndpoint: String?
        public var jwksUri: String?
        public var jwks: Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks?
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
            jwks: Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig.Jwks? = nil,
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

extension Vercel.ConnectConnectorCreateData.TypeOauth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorization: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var scopes: [String]?

        public init(enabled: Bool, scopes: [String]? = nil) {
            self.enabled = enabled
            self.scopes = scopes
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshTokens: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientCredentials: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var scopes: [String]?

        public init(enabled: Bool, scopes: [String]? = nil) {
            self.enabled = enabled
            self.scopes = scopes
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForwardedClaims: Hashable, Sendable, JSON.Coded {
        @Named("idToken")
        public var idToken: [String]?

        public init(idToken: [String]? = nil) {
            self.idToken = idToken
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeOauth {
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

extension Vercel.ConnectConnectorCreateData.TypeOauth {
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

extension Vercel.ConnectConnectorCreateData.TypeApiKey.SubjectType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeApiKey {
    public enum SubjectType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case user
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateData.TypeApiKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Values: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var scope: String?
        @Named("expiresAt")
        public var expiresAt: Int64?

        public init(value: String, scope: String? = nil, expiresAt: Int64? = nil) {
            self.value = value
            self.scope = scope
            self.expiresAt = expiresAt
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeGithub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: Int64
        public var slug: String
        public var name: String?

        public init(type: String, id: Int64, slug: String, name: String? = nil) {
            self.type = type
            self.id = id
            self.slug = slug
            self.name = name
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeLinear {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerOrganization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String
        public var name: String
        @Named("logoUrl")
        public var logoUrl: String?

        public init(id: String, slug: String, name: String, logoUrl: String? = nil) {
            self.id = id
            self.slug = slug
            self.name = name
            self.logoUrl = logoUrl
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeLinear {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Application: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String
        public var name: String
        public var description: String?
        public var developer: String?
        @Named("developerUrl")
        public var developerUrl: String?
        @Named("imageUrl")
        public var imageUrl: String?
        @Named("redirectUris")
        public var redirectUris: [String]?
        public var distribution: String?
        @Named("webhookResourceTypes")
        public var webhookResourceTypes: [String]?
        @Named("webhookUrl")
        public var webhookUrl: String?
        @Named("webhookEnabled")
        public var webhookEnabled: Bool?
        @Named("createdAt")
        public var createdAt: String?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(
            id: String,
            clientId: String,
            name: String,
            description: String? = nil,
            developer: String? = nil,
            developerUrl: String? = nil,
            imageUrl: String? = nil,
            redirectUris: [String]? = nil,
            distribution: String? = nil,
            webhookResourceTypes: [String]? = nil,
            webhookUrl: String? = nil,
            webhookEnabled: Bool? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.name = name
            self.description = description
            self.developer = developer
            self.developerUrl = developerUrl
            self.imageUrl = imageUrl
            self.redirectUris = redirectUris
            self.distribution = distribution
            self.webhookResourceTypes = webhookResourceTypes
            self.webhookUrl = webhookUrl
            self.webhookEnabled = webhookEnabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack.Shortcuts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "message": .message
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .message: "message"
        case .other(let value): value
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack.Shortcuts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case message
        case other(String)
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackTeam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?
        public var domain: String?

        public init(id: String, name: String? = nil, domain: String? = nil) {
            self.id = id
            self.name = name
            self.domain = domain
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlashCommands: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var description: String
        @Named("usageHint")
        public var usageHint: String?
        @Named("shouldEscape")
        public var shouldEscape: Bool?

        public init(command: String, description: String, usageHint: String? = nil, shouldEscape: Bool? = nil) {
            self.command = command
            self.description = description
            self.usageHint = usageHint
            self.shouldEscape = shouldEscape
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shortcuts: Hashable, Sendable, JSON.Coded {
        public var type: Vercel.ConnectConnectorCreateData.TypeSlack.Shortcuts.TypeValue
        public var name: String
        @Named("callbackId")
        public var callbackId: String
        public var description: String

        public init(type: Vercel.ConnectConnectorCreateData.TypeSlack.Shortcuts.TypeValue, name: String, callbackId: String, description: String) {
            self.type = type
            self.name = name
            self.callbackId = callbackId
            self.description = description
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppHome: Hashable, Sendable, JSON.Coded {
        @Named("homeTabEnabled")
        public var homeTabEnabled: Bool?
        @Named("messagesTabEnabled")
        public var messagesTabEnabled: Bool?
        @Named("messagesTabReadOnlyEnabled")
        public var messagesTabReadOnlyEnabled: Bool?

        public init(homeTabEnabled: Bool? = nil, messagesTabEnabled: Bool? = nil, messagesTabReadOnlyEnabled: Bool? = nil) {
            self.homeTabEnabled = homeTabEnabled
            self.messagesTabEnabled = messagesTabEnabled
            self.messagesTabReadOnlyEnabled = messagesTabReadOnlyEnabled
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RichPreviews: Hashable, Sendable, JSON.Coded {
        @Named("isActive")
        public var isActive: Bool?
        @Named("entityTypes")
        public var entityTypes: [String]?

        public init(isActive: Bool? = nil, entityTypes: [String]? = nil) {
            self.isActive = isActive
            self.entityTypes = entityTypes
        }
    }
}

extension Vercel.ConnectConnectorCreateData.TypeSlack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeChannels: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["appId", "appSlug", "appName", "clientId"]) { return .typeGithub(try Vercel.ConnectConnectorCreateData.TypeGithub.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["appId", "appName", "clientId", "clientSecret"]) { return .typeSlack(try Vercel.ConnectConnectorCreateData.TypeSlack.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["consumerKey", "consumerSecret", "loginHost"]) {
                    return .typeSalesforce(try Vercel.ConnectConnectorCreateData.TypeSalesforce.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["clientId", "clientSecret"]) { return .typeLinear(try Vercel.ConnectConnectorCreateData.TypeLinear.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["apiKeyId", "apiSecretKey"]) { return .typeSendblue(try Vercel.ConnectConnectorCreateData.TypeSendblue.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["projectId", "projectSecret"]) { return .typePhoton(try Vercel.ConnectConnectorCreateData.TypePhoton.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["clientId"]) { return .typeOauth(try Vercel.ConnectConnectorCreateData.TypeOauth.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["apiToken"]) { return .typeLinq(try Vercel.ConnectConnectorCreateData.TypeLinq.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["accountIdentifier"]) { return .typeSnowflake(try Vercel.ConnectConnectorCreateData.TypeSnowflake.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeApiKey(try Vercel.ConnectConnectorCreateData.TypeApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeSnowflakeWif(try Vercel.ConnectConnectorCreateData.TypeSnowflakeWif.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .typeOther(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typeOauth(let value): try Vercel.ConnectConnectorCreateData.TypeOauth.coder.json(value)
                case .typeApiKey(let value): try Vercel.ConnectConnectorCreateData.TypeApiKey.coder.json(value)
                case .typeGithub(let value): try Vercel.ConnectConnectorCreateData.TypeGithub.coder.json(value)
                case .typeLinear(let value): try Vercel.ConnectConnectorCreateData.TypeLinear.coder.json(value)
                case .typeLinq(let value): try Vercel.ConnectConnectorCreateData.TypeLinq.coder.json(value)
                case .typeSalesforce(let value): try Vercel.ConnectConnectorCreateData.TypeSalesforce.coder.json(value)
                case .typeSendblue(let value): try Vercel.ConnectConnectorCreateData.TypeSendblue.coder.json(value)
                case .typeSlack(let value): try Vercel.ConnectConnectorCreateData.TypeSlack.coder.json(value)
                case .typeSnowflake(let value): try Vercel.ConnectConnectorCreateData.TypeSnowflake.coder.json(value)
                case .typeSnowflakeWif(let value): try Vercel.ConnectConnectorCreateData.TypeSnowflakeWif.coder.json(value)
                case .typePhoton(let value): try Vercel.ConnectConnectorCreateData.TypePhoton.coder.json(value)
                case .typeOther(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeOauth: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("serverUrl")
        public var serverUrl: String?
        @Named("serverConfig")
        public var serverConfig: Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig?
        @Named("clientName")
        public var clientName: String?
        @Named("clientSecret")
        public var clientSecret: String?
        @Named("tokenEndpointAuthMethod")
        public var tokenEndpointAuthMethod: String?
        @Named("responseType")
        public var responseType: String?
        @Named("pkceRequired")
        public var pkceRequired: Bool?
        @Named("codeChallengeMethod")
        public var codeChallengeMethod: String?
        @Named("userAuthorization")
        public var userAuthorization: Vercel.ConnectConnectorCreateData.TypeOauth.UserAuthorization?
        @Named("refreshTokens")
        public var refreshTokens: Vercel.ConnectConnectorCreateData.TypeOauth.RefreshTokens?
        @Named("clientCredentials")
        public var clientCredentials: Vercel.ConnectConnectorCreateData.TypeOauth.ClientCredentials?
        @Named("forwardedClaims")
        public var forwardedClaims: Vercel.ConnectConnectorCreateData.TypeOauth.ForwardedClaims?
        @Named("defaultAudience")
        public var defaultAudience: String?
        @Named("defaultResource")
        public var defaultResource: String?
        @Named("defaultTokenExpiresIn")
        public var defaultTokenExpiresIn: Double?
        @Named("authorizationUrlParams")
        public var authorizationUrlParams: [String: String]?
        @Named("jwtBearer")
        public var jwtBearer: Vercel.ConnectConnectorCreateData.TypeOauth.JwtBearer?
        @Named("clientAssertion")
        public var clientAssertion: Vercel.ConnectConnectorCreateData.TypeOauth.ClientAssertion?

        @inline(never)
        public init(
            clientId: String,
            serverUrl: String? = nil,
            serverConfig: Vercel.ConnectConnectorCreateData.TypeOauth.ServerConfig? = nil,
            clientName: String? = nil,
            clientSecret: String? = nil,
            tokenEndpointAuthMethod: String? = nil,
            responseType: String? = nil,
            pkceRequired: Bool? = nil,
            codeChallengeMethod: String? = nil,
            userAuthorization: Vercel.ConnectConnectorCreateData.TypeOauth.UserAuthorization? = nil,
            refreshTokens: Vercel.ConnectConnectorCreateData.TypeOauth.RefreshTokens? = nil,
            clientCredentials: Vercel.ConnectConnectorCreateData.TypeOauth.ClientCredentials? = nil,
            forwardedClaims: Vercel.ConnectConnectorCreateData.TypeOauth.ForwardedClaims? = nil,
            defaultAudience: String? = nil,
            defaultResource: String? = nil,
            defaultTokenExpiresIn: Double? = nil,
            authorizationUrlParams: [String: String]? = nil,
            jwtBearer: Vercel.ConnectConnectorCreateData.TypeOauth.JwtBearer? = nil,
            clientAssertion: Vercel.ConnectConnectorCreateData.TypeOauth.ClientAssertion? = nil
        ) {
            self.clientId = clientId
            self.serverUrl = serverUrl
            self.serverConfig = serverConfig
            self.clientName = clientName
            self.clientSecret = clientSecret
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.responseType = responseType
            self.pkceRequired = pkceRequired
            self.codeChallengeMethod = codeChallengeMethod
            self.userAuthorization = userAuthorization
            self.refreshTokens = refreshTokens
            self.clientCredentials = clientCredentials
            self.forwardedClaims = forwardedClaims
            self.defaultAudience = defaultAudience
            self.defaultResource = defaultResource
            self.defaultTokenExpiresIn = defaultTokenExpiresIn
            self.authorizationUrlParams = authorizationUrlParams
            self.jwtBearer = jwtBearer
            self.clientAssertion = clientAssertion
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeApiKey: Hashable, Sendable, JSON.Coded {
        @Named("subjectType")
        public var subjectType: Vercel.ConnectConnectorCreateData.TypeApiKey.SubjectType?
        public var values: [Vercel.ConnectConnectorCreateData.TypeApiKey.Values]?
        @Named("serviceUrls")
        public var serviceUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var instructions: String?

        public init(
            subjectType: Vercel.ConnectConnectorCreateData.TypeApiKey.SubjectType? = nil,
            values: [Vercel.ConnectConnectorCreateData.TypeApiKey.Values]? = nil,
            serviceUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            instructions: String? = nil
        ) {
            self.subjectType = subjectType
            self.values = values
            self.serviceUrls = serviceUrls
            self.instructions = instructions
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeGithub: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: Int64
        @Named("appSlug")
        public var appSlug: String
        @Named("appName")
        public var appName: String
        @Named("clientId")
        public var clientId: String
        public var owner: Vercel.ConnectConnectorCreateData.TypeGithub.Owner?
        @Named("clientSecret")
        public var clientSecret: String?
        @Named("privateKeyPem")
        public var privateKeyPem: String?
        @Named("webhookSecret")
        public var webhookSecret: String?
        public var extras: JSON?

        public init(
            appId: Int64,
            appSlug: String,
            appName: String,
            clientId: String,
            owner: Vercel.ConnectConnectorCreateData.TypeGithub.Owner? = nil,
            clientSecret: String? = nil,
            privateKeyPem: String? = nil,
            webhookSecret: String? = nil,
            extras: JSON? = nil
        ) {
            self.appId = appId
            self.appSlug = appSlug
            self.appName = appName
            self.clientId = clientId
            self.owner = owner
            self.clientSecret = clientSecret
            self.privateKeyPem = privateKeyPem
            self.webhookSecret = webhookSecret
            self.extras = extras
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeLinear: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String
        @Named("appId")
        public var appId: String?
        @Named("appName")
        public var appName: String?
        @Named("webhookSecret")
        public var webhookSecret: String?
        @Named("appScopes")
        public var appScopes: [String]?
        @Named("userScopes")
        public var userScopes: [String]?
        @Named("ownerOrganization")
        public var ownerOrganization: Vercel.ConnectConnectorCreateData.TypeLinear.OwnerOrganization?
        public var application: Vercel.ConnectConnectorCreateData.TypeLinear.Application?
        public var extras: JSON?

        public init(
            clientId: String,
            clientSecret: String,
            appId: String? = nil,
            appName: String? = nil,
            webhookSecret: String? = nil,
            appScopes: [String]? = nil,
            userScopes: [String]? = nil,
            ownerOrganization: Vercel.ConnectConnectorCreateData.TypeLinear.OwnerOrganization? = nil,
            application: Vercel.ConnectConnectorCreateData.TypeLinear.Application? = nil,
            extras: JSON? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.appId = appId
            self.appName = appName
            self.webhookSecret = webhookSecret
            self.appScopes = appScopes
            self.userScopes = userScopes
            self.ownerOrganization = ownerOrganization
            self.application = application
            self.extras = extras
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeLinq: Hashable, Sendable, JSON.Coded {
        @Named("apiToken")
        public var apiToken: String
        @Named("phoneNumbers")
        public var phoneNumbers: [String]?

        public init(apiToken: String, phoneNumbers: [String]? = nil) {
            self.apiToken = apiToken
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSalesforce: Hashable, Sendable, JSON.Coded {
        @Named("consumerKey")
        public var consumerKey: String
        @Named("consumerSecret")
        public var consumerSecret: String
        @Named("loginHost")
        public var loginHost: String

        public init(consumerKey: String, consumerSecret: String, loginHost: String) {
            self.consumerKey = consumerKey
            self.consumerSecret = consumerSecret
            self.loginHost = loginHost
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSendblue: Hashable, Sendable, JSON.Coded {
        @Named("apiKeyId")
        public var apiKeyId: String
        @Named("apiSecretKey")
        public var apiSecretKey: String
        @Named("phoneNumbers")
        public var phoneNumbers: [String]?

        public init(apiKeyId: String, apiSecretKey: String, phoneNumbers: [String]? = nil) {
            self.apiKeyId = apiKeyId
            self.apiSecretKey = apiSecretKey
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSlack: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        @Named("appName")
        public var appName: String
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String
        @Named("slackTeam")
        public var slackTeam: Vercel.ConnectConnectorCreateData.TypeSlack.SlackTeam?
        @Named("signingSecret")
        public var signingSecret: String?
        @Named("verificationToken")
        public var verificationToken: String?
        @Named("botScopes")
        public var botScopes: [String]?
        @Named("userScopes")
        public var userScopes: [String]?
        @Named("slashCommands")
        public var slashCommands: [Vercel.ConnectConnectorCreateData.TypeSlack.SlashCommands]?
        public var shortcuts: [Vercel.ConnectConnectorCreateData.TypeSlack.Shortcuts]?
        @Named("appHome")
        public var appHome: Vercel.ConnectConnectorCreateData.TypeSlack.AppHome?
        @Named("richPreviews")
        public var richPreviews: Vercel.ConnectConnectorCreateData.TypeSlack.RichPreviews?
        @Named("codeChannels")
        public var codeChannels: Vercel.ConnectConnectorCreateData.TypeSlack.CodeChannels?
        public var extras: JSON?

        public init(
            appId: String,
            appName: String,
            clientId: String,
            clientSecret: String,
            slackTeam: Vercel.ConnectConnectorCreateData.TypeSlack.SlackTeam? = nil,
            signingSecret: String? = nil,
            verificationToken: String? = nil,
            botScopes: [String]? = nil,
            userScopes: [String]? = nil,
            slashCommands: [Vercel.ConnectConnectorCreateData.TypeSlack.SlashCommands]? = nil,
            shortcuts: [Vercel.ConnectConnectorCreateData.TypeSlack.Shortcuts]? = nil,
            appHome: Vercel.ConnectConnectorCreateData.TypeSlack.AppHome? = nil,
            richPreviews: Vercel.ConnectConnectorCreateData.TypeSlack.RichPreviews? = nil,
            codeChannels: Vercel.ConnectConnectorCreateData.TypeSlack.CodeChannels? = nil,
            extras: JSON? = nil
        ) {
            self.appId = appId
            self.appName = appName
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.slackTeam = slackTeam
            self.signingSecret = signingSecret
            self.verificationToken = verificationToken
            self.botScopes = botScopes
            self.userScopes = userScopes
            self.slashCommands = slashCommands
            self.shortcuts = shortcuts
            self.appHome = appHome
            self.richPreviews = richPreviews
            self.codeChannels = codeChannels
            self.extras = extras
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSnowflake: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentifier")
        public var accountIdentifier: String
        @Named("clientName")
        public var clientName: String?
        @Named("defaultSessionRole")
        public var defaultSessionRole: String?
        public var extras: JSON?

        public init(accountIdentifier: String, clientName: String? = nil, defaultSessionRole: String? = nil, extras: JSON? = nil) {
            self.accountIdentifier = accountIdentifier
            self.clientName = clientName
            self.defaultSessionRole = defaultSessionRole
            self.extras = extras
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSnowflakeWif: Hashable, Sendable, JSON.Coded {
        @Named("clientName")
        public var clientName: String?
        @Named("accountIdentifier")
        public var accountIdentifier: String?
        public var extras: JSON?

        public init(clientName: String? = nil, accountIdentifier: String? = nil, extras: JSON? = nil) {
            self.clientName = clientName
            self.accountIdentifier = accountIdentifier
            self.extras = extras
        }
    }
}

extension Vercel.ConnectConnectorCreateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypePhoton: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("projectSecret")
        public var projectSecret: String
        @Named("webhookSecret")
        public var webhookSecret: String?

        public init(projectId: String, projectSecret: String, webhookSecret: String? = nil) {
            self.projectId = projectId
            self.projectSecret = projectSecret
            self.webhookSecret = webhookSecret
        }
    }
}
