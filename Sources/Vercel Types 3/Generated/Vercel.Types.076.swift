import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2

extension Vercel {
    public enum ConnectConnectorUpdateData: Hashable, Sendable, JSON.Coded {
        indirect case typeOauth(Vercel.ConnectConnectorUpdateData.TypeOauth)
        indirect case typeApiKey(Vercel.ConnectConnectorUpdateData.TypeApiKey)
        indirect case typeGithub(Vercel.ConnectConnectorUpdateData.TypeGithub)
        indirect case typeLinear(Vercel.ConnectConnectorUpdateData.TypeLinear)
        indirect case typeSalesforce(Vercel.ConnectConnectorUpdateData.TypeSalesforce)
        indirect case typeSlack(Vercel.ConnectConnectorUpdateData.TypeSlack)
        indirect case typeSnowflake(Vercel.ConnectConnectorUpdateData.TypeSnowflake)
        indirect case typeSnowflakeWif(Vercel.ConnectConnectorUpdateData.TypeSnowflakeWif)
        indirect case typeLinq(Vercel.ConnectConnectorUpdateData.TypeLinq)
        indirect case typeSendblue(Vercel.ConnectConnectorUpdateData.TypeSendblue)
        indirect case typePhoton(Vercel.ConnectConnectorUpdateData.TypePhoton)
        indirect case typeOther(JSON)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorUpdateData.TypeApiKey.ToUpdate.ExpiresAt {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorUpdateData.TypeApiKey.ToUpdate {
    public enum ExpiresAt: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorUpdateData.TypeApiKey.Instructions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorUpdateData.TypeApiKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var value: String?
        public var scope: String?
        @Named("expiresAt")
        public var expiresAt: Vercel.ConnectConnectorUpdateData.TypeApiKey.ToUpdate.ExpiresAt?

        public init(id: String, value: String? = nil, scope: String? = nil, expiresAt: Vercel.ConnectConnectorUpdateData.TypeApiKey.ToUpdate.ExpiresAt? = nil) {
            self.id = id
            self.value = value
            self.scope = scope
            self.expiresAt = expiresAt
        }
    }
}

extension Vercel.ConnectConnectorUpdateData.TypeApiKey {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Vercel.ConnectConnectorUpdateData {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeOauth(try Vercel.ConnectConnectorUpdateData.TypeOauth.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeApiKey(try Vercel.ConnectConnectorUpdateData.TypeApiKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeGithub(try Vercel.ConnectConnectorUpdateData.TypeGithub.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeLinear(try Vercel.ConnectConnectorUpdateData.TypeLinear.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeSalesforce(try Vercel.ConnectConnectorUpdateData.TypeSalesforce.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeSlack(try Vercel.ConnectConnectorUpdateData.TypeSlack.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeSnowflake(try Vercel.ConnectConnectorUpdateData.TypeSnowflake.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeSnowflakeWif(try Vercel.ConnectConnectorUpdateData.TypeSnowflakeWif.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeLinq(try Vercel.ConnectConnectorUpdateData.TypeLinq.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typeSendblue(try Vercel.ConnectConnectorUpdateData.TypeSendblue.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .typePhoton(try Vercel.ConnectConnectorUpdateData.TypePhoton.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .typeOther(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typeOauth(let value): try Vercel.ConnectConnectorUpdateData.TypeOauth.coder.json(value)
                case .typeApiKey(let value): try Vercel.ConnectConnectorUpdateData.TypeApiKey.coder.json(value)
                case .typeGithub(let value): try Vercel.ConnectConnectorUpdateData.TypeGithub.coder.json(value)
                case .typeLinear(let value): try Vercel.ConnectConnectorUpdateData.TypeLinear.coder.json(value)
                case .typeSalesforce(let value): try Vercel.ConnectConnectorUpdateData.TypeSalesforce.coder.json(value)
                case .typeSlack(let value): try Vercel.ConnectConnectorUpdateData.TypeSlack.coder.json(value)
                case .typeSnowflake(let value): try Vercel.ConnectConnectorUpdateData.TypeSnowflake.coder.json(value)
                case .typeSnowflakeWif(let value): try Vercel.ConnectConnectorUpdateData.TypeSnowflakeWif.coder.json(value)
                case .typeLinq(let value): try Vercel.ConnectConnectorUpdateData.TypeLinq.coder.json(value)
                case .typeSendblue(let value): try Vercel.ConnectConnectorUpdateData.TypeSendblue.coder.json(value)
                case .typePhoton(let value): try Vercel.ConnectConnectorUpdateData.TypePhoton.coder.json(value)
                case .typeOther(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeOauth: Hashable, Sendable, JSON.Coded {
        @Named("serverUrl")
        public var serverUrl: String?
        @Named("serverConfig")
        public var serverConfig: Vercel.ServerConfig?
        @Named("clientId")
        public var clientId: String?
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
            serverUrl: String? = nil,
            serverConfig: Vercel.ServerConfig? = nil,
            clientId: String? = nil,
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
            self.serverUrl = serverUrl
            self.serverConfig = serverConfig
            self.clientId = clientId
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

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeApiKey: Hashable, Sendable, JSON.Coded {
        @Named("toDelete")
        public var toDelete: [String]?
        @Named("toAdd")
        public var toAdd: [Vercel.Values]?
        @Named("toUpdate")
        public var toUpdate: [Vercel.ConnectConnectorUpdateData.TypeApiKey.ToUpdate]?
        public var instructions: Vercel.ConnectConnectorUpdateData.TypeApiKey.Instructions?

        public init(
            toDelete: [String]? = nil,
            toAdd: [Vercel.Values]? = nil,
            toUpdate: [Vercel.ConnectConnectorUpdateData.TypeApiKey.ToUpdate]? = nil,
            instructions: Vercel.ConnectConnectorUpdateData.TypeApiKey.Instructions? = nil
        ) {
            self.toDelete = toDelete
            self.toAdd = toAdd
            self.toUpdate = toUpdate
            self.instructions = instructions
        }
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeGithub: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: Int64?
        @Named("appSlug")
        public var appSlug: String?
        @Named("appName")
        public var appName: String?
        @Named("clientId")
        public var clientId: String?
        public var owner: Vercel.Owner?
        @Named("clientSecret")
        public var clientSecret: String?
        @Named("privateKeyPem")
        public var privateKeyPem: String?
        @Named("webhookSecret")
        public var webhookSecret: String?
        public var extras: JSON?

        public init(
            appId: Int64? = nil,
            appSlug: String? = nil,
            appName: String? = nil,
            clientId: String? = nil,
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

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeLinear: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String?
        @Named("appName")
        public var appName: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?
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
            appId: String? = nil,
            appName: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            webhookSecret: String? = nil,
            appScopes: [String]? = nil,
            userScopes: [String]? = nil,
            ownerOrganization: Vercel.OwnerOrganization? = nil,
            application: Vercel.Application? = nil,
            extras: JSON? = nil
        ) {
            self.appId = appId
            self.appName = appName
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.webhookSecret = webhookSecret
            self.appScopes = appScopes
            self.userScopes = userScopes
            self.ownerOrganization = ownerOrganization
            self.application = application
            self.extras = extras
        }
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSalesforce: Hashable, Sendable, JSON.Coded {
        @Named("consumerKey")
        public var consumerKey: String?
        @Named("consumerSecret")
        public var consumerSecret: String?
        @Named("loginHost")
        public var loginHost: String?

        public init(consumerKey: String? = nil, consumerSecret: String? = nil, loginHost: String? = nil) {
            self.consumerKey = consumerKey
            self.consumerSecret = consumerSecret
            self.loginHost = loginHost
        }
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSlack: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String?
        @Named("appName")
        public var appName: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?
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
            appId: String? = nil,
            appName: String? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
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

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSnowflake: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentifier")
        public var accountIdentifier: String?
        @Named("defaultSessionRole")
        public var defaultSessionRole: String?

        public init(accountIdentifier: String? = nil, defaultSessionRole: String? = nil) {
            self.accountIdentifier = accountIdentifier
            self.defaultSessionRole = defaultSessionRole
        }
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSnowflakeWif: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentifier")
        public var accountIdentifier: String?

        public init(accountIdentifier: String? = nil) {
            self.accountIdentifier = accountIdentifier
        }
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeLinq: Hashable, Sendable, JSON.Coded {
        @Named("apiToken")
        public var apiToken: String?
        @Named("phoneNumbers")
        public var phoneNumbers: [String]?

        public init(apiToken: String? = nil, phoneNumbers: [String]? = nil) {
            self.apiToken = apiToken
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeSendblue: Hashable, Sendable, JSON.Coded {
        @Named("apiKeyId")
        public var apiKeyId: String?
        @Named("apiSecretKey")
        public var apiSecretKey: String?
        @Named("phoneNumbers")
        public var phoneNumbers: [String]?

        public init(apiKeyId: String? = nil, apiSecretKey: String? = nil, phoneNumbers: [String]? = nil) {
            self.apiKeyId = apiKeyId
            self.apiSecretKey = apiSecretKey
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension Vercel.ConnectConnectorUpdateData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypePhoton: Hashable, Sendable, JSON.Coded {
        @Named("projectSecret")
        public var projectSecret: String?
        @Named("webhookSecret")
        public var webhookSecret: String?
        @Named("repairWebhook")
        public var repairWebhook: Bool?

        public init(projectSecret: String? = nil, webhookSecret: String? = nil, repairWebhook: Bool? = nil) {
            self.projectSecret = projectSecret
            self.webhookSecret = webhookSecret
            self.repairWebhook = repairWebhook
        }
    }
}
