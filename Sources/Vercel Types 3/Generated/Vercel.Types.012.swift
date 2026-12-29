public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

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
        public var serverConfig: Vercel.ServerConfig?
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
        public var userAuthorization: Vercel.UserAuthorization?
        @Named("refreshTokens")
        public var refreshTokens: Vercel.RefreshTokens?
        @Named("clientCredentials")
        public var clientCredentials: Vercel.UserAuthorization?
        @Named("forwardedClaims")
        public var forwardedClaims: Vercel.ForwardedClaims?
        @Named("defaultAudience")
        public var defaultAudience: String?
        @Named("defaultResource")
        public var defaultResource: String?
        @Named("defaultTokenExpiresIn")
        public var defaultTokenExpiresIn: Double?
        @Named("authorizationUrlParams")
        public var authorizationUrlParams: [String: String]?
        @Named("jwtBearer")
        public var jwtBearer: Vercel.JwtBearer?
        @Named("clientAssertion")
        public var clientAssertion: Vercel.ClientAssertion?

        @inline(never)
        public init(
            clientId: String,
            serverUrl: String? = nil,
            serverConfig: Vercel.ServerConfig? = nil,
            clientName: String? = nil,
            clientSecret: String? = nil,
            tokenEndpointAuthMethod: String? = nil,
            responseType: String? = nil,
            pkceRequired: Bool? = nil,
            codeChallengeMethod: String? = nil,
            userAuthorization: Vercel.UserAuthorization? = nil,
            refreshTokens: Vercel.RefreshTokens? = nil,
            clientCredentials: Vercel.UserAuthorization? = nil,
            forwardedClaims: Vercel.ForwardedClaims? = nil,
            defaultAudience: String? = nil,
            defaultResource: String? = nil,
            defaultTokenExpiresIn: Double? = nil,
            authorizationUrlParams: [String: String]? = nil,
            jwtBearer: Vercel.JwtBearer? = nil,
            clientAssertion: Vercel.ClientAssertion? = nil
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
        public var values: [Vercel.Values]?
        @Named("serviceUrls")
        public var serviceUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var instructions: String?

        public init(
            subjectType: Vercel.ConnectConnectorCreateData.TypeApiKey.SubjectType? = nil,
            values: [Vercel.Values]? = nil,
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
        public var owner: Vercel.Owner?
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
            owner: Vercel.Owner? = nil,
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
        public var ownerOrganization: Vercel.OwnerOrganization?
        public var application: Vercel.Application?
        public var extras: JSON?

        public init(
            clientId: String,
            clientSecret: String,
            appId: String? = nil,
            appName: String? = nil,
            webhookSecret: String? = nil,
            appScopes: [String]? = nil,
            userScopes: [String]? = nil,
            ownerOrganization: Vercel.OwnerOrganization? = nil,
            application: Vercel.Application? = nil,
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
        public var slackTeam: Vercel.SlackTeam?
        @Named("signingSecret")
        public var signingSecret: String?
        @Named("verificationToken")
        public var verificationToken: String?
        @Named("botScopes")
        public var botScopes: [String]?
        @Named("userScopes")
        public var userScopes: [String]?
        @Named("slashCommands")
        public var slashCommands: [Vercel.SlashCommands]?
        public var shortcuts: [Vercel.Shortcuts]?
        @Named("appHome")
        public var appHome: Vercel.AppHome?
        @Named("richPreviews")
        public var richPreviews: Vercel.RichPreviews?
        @Named("codeChannels")
        public var codeChannels: Vercel.CodeChannels?
        public var extras: JSON?

        public init(
            appId: String,
            appName: String,
            clientId: String,
            clientSecret: String,
            slackTeam: Vercel.SlackTeam? = nil,
            signingSecret: String? = nil,
            verificationToken: String? = nil,
            botScopes: [String]? = nil,
            userScopes: [String]? = nil,
            slashCommands: [Vercel.SlashCommands]? = nil,
            shortcuts: [Vercel.Shortcuts]? = nil,
            appHome: Vercel.AppHome? = nil,
            richPreviews: Vercel.RichPreviews? = nil,
            codeChannels: Vercel.CodeChannels? = nil,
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
