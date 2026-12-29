import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1
public import Vercel_Types_2

extension VercelContracts5.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByokCredentials: ByokCredentials.Interface, Sendable {
        public protocol Interface {
            var list: VercelContracts5.AiGateway.ByokCredentials.List { get }
            func create(
                _ query: VercelContracts5.AiGateway.ByokCredentials.Request.CreateQuery,
                _ request: VercelContracts5.AiGateway.ByokCredentials.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.CreateAiGatewayByokCredentialReply
            func get(credentialId: String, _ query: VercelContracts5.AiGateway.ByokCredentials.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.CreateAiGatewayByokCredentialReply
            func update(
                credentialId: String,
                _ query: VercelContracts5.AiGateway.ByokCredentials.Request.UpdateQuery,
                _ request: VercelContracts5.AiGateway.ByokCredentials.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.CreateAiGatewayByokCredentialReply
            func delete(credentialId: String, _ query: VercelContracts5.AiGateway.ByokCredentials.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.AiGateway.ByokCredentials: HTTP.Interface {}

extension VercelContracts5.AiGateway.ByokCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai-gateway/byok-credentials"
        HTTP.Query.form(VercelContracts5.AiGateway.ByokCredentials.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.AiGateway.ByokCredentials.Request.Create.self)
    }
}

extension VercelContracts5.AiGateway.ByokCredentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("ai-gateway/byok-credentials/list")
        "ai-gateway/byok-credentials"
        \.credentialId
        HTTP.Query.form(VercelContracts5.AiGateway.ByokCredentials.Request.GetQuery.self)
    }
}

extension VercelContracts5.AiGateway.ByokCredentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ai-gateway/byok-credentials"
        \.credentialId
        HTTP.Query.form(VercelContracts5.AiGateway.ByokCredentials.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.AiGateway.ByokCredentials.Request.Update.self)
    }
}

extension VercelContracts5.AiGateway.ByokCredentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/byok-credentials"
        \.credentialId
        HTTP.Query.form(VercelContracts5.AiGateway.ByokCredentials.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.AiGateway.ByokCredentials {
    public enum Request {}
}

extension VercelContracts5.AiGateway.ByokCredentials.Request {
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

extension VercelContracts5.AiGateway.ByokCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("providerSlug")
        public var providerSlug: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String?
        public var active: Bool?
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool?
        @Named("userId")
        public var userId: String?
        public var mappings: [Vercel.Mappings]?

        public init(providerSlug: String, name: String, ownerId: String? = nil, active: Bool? = nil, zeroDataRetention: Bool? = nil, userId: String? = nil, mappings: [Vercel.Mappings]? = nil) {
            self.providerSlug = providerSlug
            self.name = name
            self.ownerId = ownerId
            self.active = active
            self.zeroDataRetention = zeroDataRetention
            self.userId = userId
            self.mappings = mappings
        }
    }
}

extension VercelContracts5.AiGateway.ByokCredentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ownerId = ownerId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.ByokCredentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ownerId = ownerId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.AiGateway.ByokCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var active: Bool?
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool?
        @Named("userId")
        public var userId: String?

        public init(name: String? = nil, active: Bool? = nil, zeroDataRetention: Bool? = nil, userId: String? = nil) {
            self.name = name
            self.active = active
            self.zeroDataRetention = zeroDataRetention
            self.userId = userId
        }
    }
}

extension VercelContracts5.AiGateway.ByokCredentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("userId")
        public var userId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ownerId: String? = nil, userId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ownerId = ownerId
            self.userId = userId
            self.teamId = teamId
            self.slug = slug
        }
    }
}
