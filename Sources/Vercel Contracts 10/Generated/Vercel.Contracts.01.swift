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

extension VercelContracts10.AiGateway.ByokCredentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List: HTTP.Interface {}

extension VercelContracts10.AiGateway.ByokCredentials.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ai-gateway/byok-credentials/list"
        HTTP.Query.form(VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.self)
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List {
    public enum Request {}
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("providerSlug")
        public var providerSlug: String?
        @Named("includeDeleted")
        public var includeDeleted: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeDeleted?
        public var decrypt: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.Decrypt?
        @Named("includeModelMappings")
        public var includeModelMappings: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeModelMappings?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            ownerId: String? = nil,
            providerSlug: String? = nil,
            includeDeleted: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeDeleted? = nil,
            decrypt: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.Decrypt? = nil,
            includeModelMappings: VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeModelMappings? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.ownerId = ownerId
            self.providerSlug = providerSlug
            self.includeDeleted = includeDeleted
            self.decrypt = decrypt
            self.includeModelMappings = includeModelMappings
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List {
    public enum Reply {}
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var credentials: [VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get.Credentials]

        public init(credentials: [VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get.Credentials]) {
            self.credentials = credentials
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeDeleted {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.Decrypt {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery.IncludeModelMappings {
    public var description: String { rawValue }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery {
    public enum IncludeDeleted: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery {
    public enum Decrypt: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Request.GetQuery {
    public enum IncludeModelMappings: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get.Credentials {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelMappings: Hashable, Sendable, JSON.Coded {
        @Named("customModelId")
        public var customModelId: String
        @Named("gatewayModelSlug")
        public var gatewayModelSlug: String

        public init(customModelId: String, gatewayModelSlug: String) {
            self.customModelId = customModelId
            self.gatewayModelSlug = gatewayModelSlug
        }
    }
}

extension VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get {
    @Coded(keys: .snake)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Double
        @Named("credentialId")
        public var credentialId: String
        public var deleted: Bool
        @Named("lastFourChars")
        public var lastFourChars: String
        @Named("modelMappings")
        public var modelMappings: [VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get.Credentials.ModelMappings]
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("providerSlug")
        public var providerSlug: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("zeroDataRetention")
        public var zeroDataRetention: Bool
        public var credential: String?
        @Named("rotatedAt")
        public var rotatedAt: Double?

        public init(
            active: Bool,
            createdAt: Double,
            credentialId: String,
            deleted: Bool,
            lastFourChars: String,
            modelMappings: [VercelContracts10.AiGateway.ByokCredentials.List.Reply.Get.Credentials.ModelMappings],
            name: String,
            ownerId: String,
            providerSlug: String,
            updatedAt: Double,
            zeroDataRetention: Bool,
            credential: String? = nil,
            rotatedAt: Double? = nil
        ) {
            self.active = active
            self.createdAt = createdAt
            self.credentialId = credentialId
            self.deleted = deleted
            self.lastFourChars = lastFourChars
            self.modelMappings = modelMappings
            self.name = name
            self.ownerId = ownerId
            self.providerSlug = providerSlug
            self.updatedAt = updatedAt
            self.zeroDataRetention = zeroDataRetention
            self.credential = credential
            self.rotatedAt = rotatedAt
        }
    }
}
