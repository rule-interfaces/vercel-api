public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Integrations.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Sso.Token.Reply.Create
        }
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token: HTTP.Interface {}

extension VercelContracts6.V1.Integrations.Sso.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/integrations/sso/token"
        HTTP.Body.json(VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.self)
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token {
    public enum Request {}
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case authorizationCode(VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.AuthorizationCode)
        indirect case refreshToken(VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.RefreshToken)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token {
    public enum Reply {}
}

extension VercelContracts6.V1.Integrations.Sso.Token.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Integrations.Sso.Token.Reply.Create.Object)
        indirect case object2(VercelContracts6.V1.Integrations.Sso.Token.Reply.Create.Object2)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.AuthorizationCode.GrantType {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.AuthorizationCode {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authorizationCode = "authorization_code"
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.RefreshToken.GrantType {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.RefreshToken {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refreshToken = "refresh_token"
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["grant_type"] == .string("authorization_code") {
                    return .authorizationCode(try VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.AuthorizationCode.coder.parse(json: json))
                }
                if json.isObject && json["grant_type"] == .string("refresh_token") {
                    return .refreshToken(try VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.RefreshToken.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authorizationCode(let value): try VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.AuthorizationCode.coder.json(value)
                case .refreshToken(let value): try VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.RefreshToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationCode: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var clientId: String
        public var clientSecret: String
        public let grantType: VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.AuthorizationCode.GrantType
        public var state: String?
        public var redirectUri: String?

        public init(code: String, clientId: String, clientSecret: String, state: String? = nil, redirectUri: String? = nil) {
            self.code = code
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.state = state
            self.redirectUri = redirectUri
            self.grantType = .authorizationCode
        }

        private init(
            code: String,
            clientId: String,
            clientSecret: String,
            grantType: VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.AuthorizationCode.GrantType,
            state: String?,
            redirectUri: String?
        ) {
            self.code = code
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.state = state
            self.redirectUri = redirectUri
        }
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshToken: Hashable, Sendable, JSON.Coded {
        public var refreshToken: String
        public var clientId: String
        public var clientSecret: String
        public let grantType: VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.RefreshToken.GrantType

        public init(refreshToken: String, clientId: String, clientSecret: String) {
            self.refreshToken = refreshToken
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = .refreshToken
        }

        private init(refreshToken: String, clientId: String, clientSecret: String, grantType: VercelContracts6.V1.Integrations.Sso.Token.Request.CreateBody.RefreshToken.GrantType) {
            self.refreshToken = refreshToken
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
        }
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["access_token", "expires_in", "id_token", "refresh_token", "token_type"]) {
                    return .object2(try VercelContracts6.V1.Integrations.Sso.Token.Reply.Create.Object2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["id_token"]) { return .object(try VercelContracts6.V1.Integrations.Sso.Token.Reply.Create.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Integrations.Sso.Token.Reply.Create.Object.coder.json(value)
                case .object2(let value): try VercelContracts6.V1.Integrations.Sso.Token.Reply.Create.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var idToken: String
        public var accessToken: String?
        public var expiresIn: Double?
        public var refreshToken: String?
        public var tokenType: String?

        public init(idToken: String, accessToken: String? = nil, expiresIn: Double? = nil, refreshToken: String? = nil, tokenType: String? = nil) {
            self.idToken = idToken
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.refreshToken = refreshToken
            self.tokenType = tokenType
        }
    }
}

extension VercelContracts6.V1.Integrations.Sso.Token.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var expiresIn: Double
        public var idToken: String
        public var refreshToken: String
        public var tokenType: String

        public init(accessToken: String, expiresIn: Double, idToken: String, refreshToken: String, tokenType: String) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.idToken = idToken
            self.refreshToken = refreshToken
            self.tokenType = tokenType
        }
    }
}
