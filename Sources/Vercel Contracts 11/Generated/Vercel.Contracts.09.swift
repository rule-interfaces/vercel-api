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
public import Vercel_Types_1

extension VercelContracts11.V3.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts11.V3.User.Tokens.Request.CreateQuery,
                _ request: VercelContracts11.V3.User.Tokens.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts11.V3.User.Tokens.Reply.Create
            func delete(tokenId: String, _ query: VercelContracts11.V3.User.Tokens.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts11.V3.User.Tokens.Reply.Delete
        }
    }
}

extension VercelContracts11.V3.User.Tokens: HTTP.Interface {}

extension VercelContracts11.V3.User.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/user/tokens"
        HTTP.Query.form(VercelContracts11.V3.User.Tokens.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts11.V3.User.Tokens.Request.Create.self)
    }
}

extension VercelContracts11.V3.User.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/user/tokens"
        \.tokenId
        HTTP.Query.form(VercelContracts11.V3.User.Tokens.Request.DeleteQuery.self)
    }
}

extension VercelContracts11.V3.User.Tokens {
    public enum Request {}
}

extension VercelContracts11.V3.User.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts11.V3.User.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("expiresAt")
        public var expiresAt: Double?
        @Named("projectId")
        public var projectId: String?

        public init(name: String, expiresAt: Double? = nil, projectId: String? = nil) {
            self.name = name
            self.expiresAt = expiresAt
            self.projectId = projectId
        }
    }
}

extension VercelContracts11.V3.User.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var reason: String?
        @Named("logoutSource")
        public var logoutSource: VercelContracts11.V3.User.Tokens.Request.DeleteQuery.LogoutSource?

        public init(reason: String? = nil, logoutSource: VercelContracts11.V3.User.Tokens.Request.DeleteQuery.LogoutSource? = nil) {
            self.reason = reason
            self.logoutSource = logoutSource
        }
    }
}

extension VercelContracts11.V3.User.Tokens {
    public enum Reply {}
}

extension VercelContracts11.V3.User.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bearerToken")
        public var bearerToken: String
        public var token: Vercel.AuthToken

        public init(bearerToken: String, token: Vercel.AuthToken) {
            self.bearerToken = bearerToken
            self.token = token
        }
    }
}

extension VercelContracts11.V3.User.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("tokenId")
        public var tokenId: String

        public init(tokenId: String) {
            self.tokenId = tokenId
        }
    }
}

extension VercelContracts11.V3.User.Tokens.Request.DeleteQuery.LogoutSource {
    public var description: String { rawValue }
}

extension VercelContracts11.V3.User.Tokens.Request.DeleteQuery {
    public enum LogoutSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case v0
        case vercel
    }
}
