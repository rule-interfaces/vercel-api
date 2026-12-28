public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Installations.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                integrationConfigurationId: String,
                _ request: VercelContracts6.V1.Installations.Credentials.Rotate.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Credentials.Rotate.Reply.Create
        }
    }
}

extension VercelContracts6.V1.Installations.Credentials.Rotate: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Credentials.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "credentials/rotate"
        HTTP.Body.json(VercelContracts6.V1.Installations.Credentials.Rotate.Request.Create.self)
    }
}

extension VercelContracts6.V1.Installations.Credentials.Rotate {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Credentials.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientSecret: String
        public var clientId: String?

        public init(clientSecret: String, clientId: String? = nil) {
            self.clientSecret = clientSecret
            self.clientId = clientId
        }
    }
}

extension VercelContracts6.V1.Installations.Credentials.Rotate {
    public enum Reply {}
}

extension VercelContracts6.V1.Installations.Credentials.Rotate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var expiresIn: Double
        public var scope: String
        public let tokenType: VercelContracts6.V1.Installations.Credentials.Rotate.Reply.Create.TokenType

        public init(accessToken: String, expiresIn: Double, scope: String) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.scope = scope
            self.tokenType = .oauth2Token
        }

        private init(accessToken: String, expiresIn: Double, scope: String, tokenType: VercelContracts6.V1.Installations.Credentials.Rotate.Reply.Create.TokenType) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.scope = scope
            self.tokenType = tokenType
        }
    }
}

extension VercelContracts6.V1.Installations.Credentials.Rotate.Reply.Create.TokenType {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Installations.Credentials.Rotate.Reply.Create {
    public enum TokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2Token = "oauth2-token"
    }
}
