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

extension VercelContracts10.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByokCredentials: ByokCredentials.Interface, Sendable {
        public protocol Interface {
            var list: VercelContracts10.AiGateway.ByokCredentials.List { get }
            func create(
                _ query: VercelContracts10.AiGateway.ByokCredentials.Request.CreateQuery,
                _ request: VercelContracts10.AiGateway.ByokCredentials.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.Reply.Create
            func get(credentialId: String, _ query: VercelContracts10.AiGateway.ByokCredentials.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.Reply.Get
            func update(
                credentialId: String,
                _ query: VercelContracts10.AiGateway.ByokCredentials.Request.UpdateQuery,
                _ request: VercelContracts10.AiGateway.ByokCredentials.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.Reply.Update
            func delete(credentialId: String, _ query: VercelContracts10.AiGateway.ByokCredentials.Request.DeleteQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials: HTTP.Interface {}

extension VercelContracts10.AiGateway.ByokCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ai-gateway/byok-credentials"
        HTTP.Query.form(VercelContracts10.AiGateway.ByokCredentials.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.ByokCredentials.Request.Create.self)
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("ai-gateway/byok-credentials/list")
        "ai-gateway/byok-credentials"
        \.credentialId
        HTTP.Query.form(VercelContracts10.AiGateway.ByokCredentials.Request.GetQuery.self)
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ai-gateway/byok-credentials"
        \.credentialId
        HTTP.Query.form(VercelContracts10.AiGateway.ByokCredentials.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts10.AiGateway.ByokCredentials.Request.Update.self)
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ai-gateway/byok-credentials"
        \.credentialId
        HTTP.Query.form(VercelContracts10.AiGateway.ByokCredentials.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.AiGateway.ByokCredentials {
    public enum Request {}
}

extension VercelContracts10.AiGateway.ByokCredentials.Request {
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

extension VercelContracts10.AiGateway.ByokCredentials.Request {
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
        public var mappings: [VercelContracts10.AiGateway.ByokCredentials.Request.Create.Mappings]?

        public init(
            providerSlug: String,
            name: String,
            ownerId: String? = nil,
            active: Bool? = nil,
            zeroDataRetention: Bool? = nil,
            userId: String? = nil,
            mappings: [VercelContracts10.AiGateway.ByokCredentials.Request.Create.Mappings]? = nil
        ) {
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

extension VercelContracts10.AiGateway.ByokCredentials.Request {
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

extension VercelContracts10.AiGateway.ByokCredentials.Request {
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

extension VercelContracts10.AiGateway.ByokCredentials.Request {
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

extension VercelContracts10.AiGateway.ByokCredentials.Request {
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

extension VercelContracts10.AiGateway.ByokCredentials {
    public enum Reply {}
}

extension VercelContracts10.AiGateway.ByokCredentials.Reply {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("credentialId")
        public var credentialId: String
        @Named("lastFourChars")
        public var lastFourChars: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("providerSlug")
        public var providerSlug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool
        @Named("rotatedAt")
        public var rotatedAt: Double?

        public init(
            active: Bool,
            createdAt: Double,
            credentialId: String,
            lastFourChars: String,
            name: String,
            ownerId: String,
            providerSlug: String,
            updatedAt: Double,
            zeroDataRetention: Bool,
            rotatedAt: Double? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.credentialId = credentialId
            self.lastFourChars = lastFourChars
            self.name = name
            self.ownerId = ownerId
            self.providerSlug = providerSlug
            self.updatedAt = updatedAt
            self.zeroDataRetention = zeroDataRetention
            self.rotatedAt = rotatedAt
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("credentialId")
        public var credentialId: String
        @Named("lastFourChars")
        public var lastFourChars: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("providerSlug")
        public var providerSlug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool
        @Named("rotatedAt")
        public var rotatedAt: Double?

        public init(
            active: Bool,
            createdAt: Double,
            credentialId: String,
            lastFourChars: String,
            name: String,
            ownerId: String,
            providerSlug: String,
            updatedAt: Double,
            zeroDataRetention: Bool,
            rotatedAt: Double? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.credentialId = credentialId
            self.lastFourChars = lastFourChars
            self.name = name
            self.ownerId = ownerId
            self.providerSlug = providerSlug
            self.updatedAt = updatedAt
            self.zeroDataRetention = zeroDataRetention
            self.rotatedAt = rotatedAt
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.Reply {
    @Coded(keys: .snake)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("credentialId")
        public var credentialId: String
        @Named("lastFourChars")
        public var lastFourChars: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("providerSlug")
        public var providerSlug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool
        @Named("rotatedAt")
        public var rotatedAt: Double?

        public init(
            active: Bool,
            createdAt: Double,
            credentialId: String,
            lastFourChars: String,
            name: String,
            ownerId: String,
            providerSlug: String,
            updatedAt: Double,
            zeroDataRetention: Bool,
            rotatedAt: Double? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.credentialId = credentialId
            self.lastFourChars = lastFourChars
            self.name = name
            self.ownerId = ownerId
            self.providerSlug = providerSlug
            self.updatedAt = updatedAt
            self.zeroDataRetention = zeroDataRetention
            self.rotatedAt = rotatedAt
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mappings: Hashable, Sendable, JSON.Coded {
        @Named("gatewayModelSlug")
        public var gatewayModelSlug: String
        @Named("customModelId")
        public var customModelId: String

        public init(gatewayModelSlug: String, customModelId: String) {
            self.gatewayModelSlug = gatewayModelSlug
            self.customModelId = customModelId
        }
    }
}
