import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func token(
                resource: String,
                _ query: VercelContracts6.V1.Integrations.Resources.Request.TokenQuery,
                _ request: VercelContracts6.V1.Integrations.Resources.Request.Token
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Resources.Reply.Token
        }
    }
}

extension VercelContracts6.V1.Integrations.Resources: HTTP.Interface {}

extension VercelContracts6.V1.Integrations.Resources.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/integrations/resources"
        \.resource
        "token"
        HTTP.Query.form(VercelContracts6.V1.Integrations.Resources.Request.TokenQuery.self)
        HTTP.Body.json(VercelContracts6.V1.Integrations.Resources.Request.Token.self)
    }
}

extension VercelContracts6.V1.Integrations.Resources {
    public enum Request {}
}

extension VercelContracts6.V1.Integrations.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TokenQuery: Hashable, Sendable, Form.Coded {
        public var role: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(role: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.role = role
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Integrations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var claims: [String: String]?

        public init(claims: [String: String]? = nil) {
            self.claims = claims
        }
    }
}

extension VercelContracts6.V1.Integrations.Resources {
    public enum Reply {}
}

extension VercelContracts6.V1.Integrations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Double
        @Named("expiresIn")
        public var expiresIn: Double
        public var token: String
        @Named("tokenType")
        public let tokenType: VercelContracts6.V1.Integrations.Resources.Reply.Token.TokenType

        public init(expiresAt: Double, expiresIn: Double, token: String) {
            self.expiresAt = expiresAt
            self.expiresIn = expiresIn
            self.token = token
            self.tokenType = .bearer
        }

        private init(expiresAt: Double, expiresIn: Double, token: String, tokenType: VercelContracts6.V1.Integrations.Resources.Reply.Token.TokenType) {
            self.expiresAt = expiresAt
            self.expiresIn = expiresIn
            self.token = token
            self.tokenType = tokenType
        }
    }
}

extension VercelContracts6.V1.Integrations.Resources.Reply.Token.TokenType {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Resources.Reply.Token {
    public enum TokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearer
    }
}
