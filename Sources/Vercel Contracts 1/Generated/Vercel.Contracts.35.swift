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
public import Vercel_Types_3

extension VercelContracts1.V1.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func update(
                connector: String,
                _ query: VercelContracts1.V1.Connect.Token.Request.UpdateQuery,
                _ request: VercelContracts1.V1.Connect.Token.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Connect.Token.Reply.Update
        }
    }
}

extension VercelContracts1.V1.Connect.Token: HTTP.Interface {}

extension VercelContracts1.V1.Connect.Token.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connect/token"
        \.connector
        HTTP.Query.form(VercelContracts1.V1.Connect.Token.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Connect.Token.Request.Update.self)
    }
}

extension VercelContracts1.V1.Connect.Token {
    public enum Request {}
}

extension VercelContracts1.V1.Connect.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Connect.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subject: Vercel.Subject?
        @Named("installationId")
        public var installationId: String?
        public var audience: [String]?
        public var scopes: [String]?
        public var resources: [String]?
        @Named("authorizationDetails")
        public var authorizationDetails: [Vercel.AuthorizationDetails]?
        @Named("validityBufferMs")
        public var validityBufferMs: Double?

        public init(
            subject: Vercel.Subject? = nil,
            installationId: String? = nil,
            audience: [String]? = nil,
            scopes: [String]? = nil,
            resources: [String]? = nil,
            authorizationDetails: [Vercel.AuthorizationDetails]? = nil,
            validityBufferMs: Double? = nil
        ) {
            self.subject = subject
            self.installationId = installationId
            self.audience = audience
            self.scopes = scopes
            self.resources = resources
            self.authorizationDetails = authorizationDetails
            self.validityBufferMs = validityBufferMs
        }
    }
}

extension VercelContracts1.V1.Connect.Token {
    public enum Reply {}
}

extension VercelContracts1.V1.Connect.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var connector: VercelContracts1.V1.Connect.Token.Reply.Update.Connector
        @Named("expiresAt")
        public var expiresAt: Double
        public var token: String
        @Named("tokenId")
        public var tokenId: String
        @Named("authorizationId")
        public var authorizationId: String?
        public var claims: JSON?
        @Named("externalSubject")
        public var externalSubject: String?
        @Named("installationId")
        public var installationId: String?
        public var metadata: JSON?
        public var name: String?
        @Named("tenantId")
        public var tenantId: String?
        @Named("tokenGroupId")
        public var tokenGroupId: String?

        public init(
            connector: VercelContracts1.V1.Connect.Token.Reply.Update.Connector,
            expiresAt: Double,
            token: String,
            tokenId: String,
            authorizationId: String? = nil,
            claims: JSON? = nil,
            externalSubject: String? = nil,
            installationId: String? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            tenantId: String? = nil,
            tokenGroupId: String? = nil
        ) {
            self.connector = connector
            self.expiresAt = expiresAt
            self.token = token
            self.tokenId = tokenId
            self.authorizationId = authorizationId
            self.claims = claims
            self.externalSubject = externalSubject
            self.installationId = installationId
            self.metadata = metadata
            self.name = name
            self.tenantId = tenantId
            self.tokenGroupId = tokenGroupId
        }
    }
}

extension VercelContracts1.V1.Connect.Token.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connector: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var uid: String
        public var service: String?

        public init(id: String, type: String, uid: String, service: String? = nil) {
            self.id = id
            self.type = type
            self.uid = uid
            self.service = service
        }
    }
}
