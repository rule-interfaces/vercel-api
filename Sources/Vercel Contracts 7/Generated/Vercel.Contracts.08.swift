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

extension VercelContracts7.V1.Kms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuers: Issuers.Interface, Sendable {
        public protocol Interface {
            var sign: VercelContracts7.V1.Kms.Issuers.Sign { get }
            var keys: VercelContracts7.V1.Kms.Issuers.Keys { get }
            var policies: VercelContracts7.V1.Kms.Issuers.Policies { get }
            func list(_ query: VercelContracts7.V1.Kms.Issuers.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.List
            func create(
                _ query: VercelContracts7.V1.Kms.Issuers.Request.CreateQuery,
                _ request: VercelContracts7.V1.Kms.Issuers.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.Create
            func get(issuerId: String, _ query: VercelContracts7.V1.Kms.Issuers.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.Get
            func update(
                issuerId: String,
                _ query: VercelContracts7.V1.Kms.Issuers.Request.UpdateQuery,
                _ request: VercelContracts7.V1.Kms.Issuers.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Kms.Issuers.Reply.Update
            func delete(issuerId: String, _ query: VercelContracts7.V1.Kms.Issuers.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers: HTTP.Interface {}

extension VercelContracts7.V1.Kms.Issuers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/kms/issuers"
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Request.ListQuery.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/kms/issuers"
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Request.Create.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/kms/issuers"
        \.issuerId
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Request.GetQuery.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/kms/issuers"
        \.issuerId
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts7.V1.Kms.Issuers.Request.Update.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/kms/issuers"
        \.issuerId
        HTTP.Query.form(VercelContracts7.V1.Kms.Issuers.Request.DeleteQuery.self)
    }
}

extension VercelContracts7.V1.Kms.Issuers {
    public enum Request {}
}

extension VercelContracts7.V1.Kms.Issuers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var next: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.next = next
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request {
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

extension VercelContracts7.V1.Kms.Issuers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var algorithm: VercelContracts7.V1.Kms.Issuers.Request.Create.Algorithm?
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        public var policy: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy?
        @Named("importKey")
        public var importKey: String?
        @Named("importKeyId")
        public var importKeyId: String?

        public init(
            name: String,
            algorithm: VercelContracts7.V1.Kms.Issuers.Request.Create.Algorithm? = nil,
            claimsSchema: JSON? = nil,
            policy: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy? = nil,
            importKey: String? = nil,
            importKeyId: String? = nil
        ) {
            self.name = name
            self.algorithm = algorithm
            self.claimsSchema = claimsSchema
            self.policy = policy
            self.importKey = importKey
            self.importKeyId = importKeyId
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request {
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

extension VercelContracts7.V1.Kms.Issuers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("claimsSchema")
        public var claimsSchema: JSON?

        public init(name: String? = nil, claimsSchema: JSON? = nil) {
            self.name = name
            self.claimsSchema = claimsSchema
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers {
    public enum Reply {}
}

extension VercelContracts7.V1.Kms.Issuers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var issuers: [VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers]
        public var pagination: VercelContracts7.V1.Kms.Issuers.Reply.List.Pagination

        public init(issuers: [VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers], pagination: VercelContracts7.V1.Kms.Issuers.Reply.List.Pagination) {
            self.issuers = issuers
            self.pagination = pagination
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var algorithm: VercelContracts7.V1.Kms.Issuers.Reply.Create.Algorithm
        @Named("createdAt")
        public var createdAt: String
        @Named("discoveryLayout")
        public var discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.Create.DiscoveryLayout
        public var id: String
        public var name: String
        public var origin: VercelContracts7.V1.Kms.Issuers.Reply.Create.Origin
        @Named("ownerId")
        public var ownerId: String
        public var policies: [VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies]
        @Named("signingKeys")
        public var signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys]
        @Named("updatedAt")
        public var updatedAt: String
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        @Named("managedBy")
        public var managedBy: String?
        @Named("rotationPolicy")
        public var rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.Create.RotationPolicy?

        public init(
            algorithm: VercelContracts7.V1.Kms.Issuers.Reply.Create.Algorithm,
            createdAt: String,
            discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.Create.DiscoveryLayout,
            id: String,
            name: String,
            origin: VercelContracts7.V1.Kms.Issuers.Reply.Create.Origin,
            ownerId: String,
            policies: [VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies],
            signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys],
            updatedAt: String,
            claimsSchema: JSON? = nil,
            managedBy: String? = nil,
            rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.Create.RotationPolicy? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.discoveryLayout = discoveryLayout
            self.id = id
            self.name = name
            self.origin = origin
            self.ownerId = ownerId
            self.policies = policies
            self.signingKeys = signingKeys
            self.updatedAt = updatedAt
            self.claimsSchema = claimsSchema
            self.managedBy = managedBy
            self.rotationPolicy = rotationPolicy
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var algorithm: VercelContracts7.V1.Kms.Issuers.Reply.Get.Algorithm
        @Named("createdAt")
        public var createdAt: String
        @Named("discoveryLayout")
        public var discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.Get.DiscoveryLayout
        public var id: String
        public var name: String
        public var origin: VercelContracts7.V1.Kms.Issuers.Reply.Get.Origin
        @Named("ownerId")
        public var ownerId: String
        public var policies: [VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies]
        @Named("signingKeys")
        public var signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys]
        @Named("updatedAt")
        public var updatedAt: String
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        @Named("managedBy")
        public var managedBy: String?
        @Named("rotationPolicy")
        public var rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.Get.RotationPolicy?

        public init(
            algorithm: VercelContracts7.V1.Kms.Issuers.Reply.Get.Algorithm,
            createdAt: String,
            discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.Get.DiscoveryLayout,
            id: String,
            name: String,
            origin: VercelContracts7.V1.Kms.Issuers.Reply.Get.Origin,
            ownerId: String,
            policies: [VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies],
            signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys],
            updatedAt: String,
            claimsSchema: JSON? = nil,
            managedBy: String? = nil,
            rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.Get.RotationPolicy? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.discoveryLayout = discoveryLayout
            self.id = id
            self.name = name
            self.origin = origin
            self.ownerId = ownerId
            self.policies = policies
            self.signingKeys = signingKeys
            self.updatedAt = updatedAt
            self.claimsSchema = claimsSchema
            self.managedBy = managedBy
            self.rotationPolicy = rotationPolicy
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var algorithm: VercelContracts7.V1.Kms.Issuers.Reply.Update.Algorithm
        @Named("createdAt")
        public var createdAt: String
        @Named("discoveryLayout")
        public var discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.Update.DiscoveryLayout
        public var id: String
        public var name: String
        public var origin: VercelContracts7.V1.Kms.Issuers.Reply.Update.Origin
        @Named("ownerId")
        public var ownerId: String
        public var policies: [VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies]
        @Named("signingKeys")
        public var signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys]
        @Named("updatedAt")
        public var updatedAt: String
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        @Named("managedBy")
        public var managedBy: String?
        @Named("rotationPolicy")
        public var rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.Update.RotationPolicy?

        public init(
            algorithm: VercelContracts7.V1.Kms.Issuers.Reply.Update.Algorithm,
            createdAt: String,
            discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.Update.DiscoveryLayout,
            id: String,
            name: String,
            origin: VercelContracts7.V1.Kms.Issuers.Reply.Update.Origin,
            ownerId: String,
            policies: [VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies],
            signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys],
            updatedAt: String,
            claimsSchema: JSON? = nil,
            managedBy: String? = nil,
            rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.Update.RotationPolicy? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.discoveryLayout = discoveryLayout
            self.id = id
            self.name = name
            self.origin = origin
            self.ownerId = ownerId
            self.policies = policies
            self.signingKeys = signingKeys
            self.updatedAt = updatedAt
            self.claimsSchema = claimsSchema
            self.managedBy = managedBy
            self.rotationPolicy = rotationPolicy
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.DiscoveryLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "integrations": .integrations
            case "kms": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .integrations: "integrations"
        case .kms: "kms"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") {
                    return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ProjectGrant.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("connex-grant") {
                    return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ConnexGrant.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ProjectGrant.Kind
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, environments: [String], projectId: String, teamId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.environments = environments
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(
            createdAt: String,
            environments: [String],
            kind: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ProjectGrant.Kind,
            projectId: String,
            teamId: String,
            updatedAt: String,
            tokenClaims: JSON?
        ) {
            self.createdAt = createdAt
            self.environments = environments
            self.kind = kind
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ConnexGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(clientId: String, createdAt: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .connexGrant
        }

        private init(clientId: String, createdAt: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.IntegrationTokensGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, integrationId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .integrationTokensGrant
        }

        private init(createdAt: String, integrationId: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers {
    public enum DiscoveryLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case integrations
        case kms
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case vercel
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("activationDelayHours")
        public var activationDelayHours: Double
        @Named("intervalHours")
        public var intervalHours: Double
        @Named("nextRotationAt")
        public var nextRotationAt: String
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double

        public init(activationDelayHours: Double, intervalHours: Double, nextRotationAt: String, revokePreviousAfterHours: Double) {
            self.activationDelayHours = activationDelayHours
            self.intervalHours = intervalHours
            self.nextRotationAt = nextRotationAt
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKeys: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issuers: Hashable, Sendable, JSON.Coded {
        public var algorithm: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Algorithm
        @Named("createdAt")
        public var createdAt: String
        @Named("discoveryLayout")
        public var discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.DiscoveryLayout
        public var id: String
        public var name: String
        public var origin: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Origin
        @Named("ownerId")
        public var ownerId: String
        public var policies: [VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies]
        @Named("signingKeys")
        public var signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys]
        @Named("updatedAt")
        public var updatedAt: String
        @Named("claimsSchema")
        public var claimsSchema: JSON?
        @Named("managedBy")
        public var managedBy: String?
        @Named("rotationPolicy")
        public var rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.RotationPolicy?

        public init(
            algorithm: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Algorithm,
            createdAt: String,
            discoveryLayout: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.DiscoveryLayout,
            id: String,
            name: String,
            origin: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Origin,
            ownerId: String,
            policies: [VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.Policies],
            signingKeys: [VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.SigningKeys],
            updatedAt: String,
            claimsSchema: JSON? = nil,
            managedBy: String? = nil,
            rotationPolicy: VercelContracts7.V1.Kms.Issuers.Reply.List.Issuers.RotationPolicy? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.discoveryLayout = discoveryLayout
            self.id = id
            self.name = name
            self.origin = origin
            self.ownerId = ownerId
            self.policies = policies
            self.signingKeys = signingKeys
            self.updatedAt = updatedAt
            self.claimsSchema = claimsSchema
            self.managedBy = managedBy
            self.rotationPolicy = rotationPolicy
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.List {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.Kind
        @Named("teamId")
        public var teamId: String
        @Named("projectId")
        public var projectId: String
        public var environments: [String]
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(teamId: String, projectId: String, environments: [String], tokenClaims: JSON? = nil) {
            self.teamId = teamId
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(kind: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant.Kind, teamId: String, projectId: String, environments: [String], tokenClaims: JSON?) {
            self.kind = kind
            self.teamId = teamId
            self.projectId = projectId
            self.environments = environments
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.Kind
        @Named("clientId")
        public var clientId: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(clientId: String, tokenClaims: JSON? = nil) {
            self.clientId = clientId
            self.tokenClaims = tokenClaims
            self.kind = .connexGrant
        }

        private init(kind: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant.Kind, clientId: String, tokenClaims: JSON?) {
            self.kind = kind
            self.clientId = clientId
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.Kind
        @Named("integrationId")
        public var integrationId: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(integrationId: String, tokenClaims: JSON? = nil) {
            self.integrationId = integrationId
            self.tokenClaims = tokenClaims
            self.kind = .integrationTokensGrant
        }

        private init(kind: VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant.Kind, integrationId: String, tokenClaims: JSON?) {
            self.kind = kind
            self.integrationId = integrationId
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case rs384
        case rs512
        case ps256
        case ps384
        case ps512
        case es256
        case es384
        case es512
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Request.Create {
    public enum Policy: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Request.Create.Policy.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.DiscoveryLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "integrations": .integrations
            case "kms": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .integrations: "integrations"
        case .kms: "kms"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ProjectGrant.Kind
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, environments: [String], projectId: String, teamId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.environments = environments
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(
            createdAt: String,
            environments: [String],
            kind: VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ProjectGrant.Kind,
            projectId: String,
            teamId: String,
            updatedAt: String,
            tokenClaims: JSON?
        ) {
            self.createdAt = createdAt
            self.environments = environments
            self.kind = kind
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ConnexGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(clientId: String, createdAt: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .connexGrant
        }

        private init(clientId: String, createdAt: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.IntegrationTokensGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, integrationId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .integrationTokensGrant
        }

        private init(createdAt: String, integrationId: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create {
    public enum DiscoveryLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case integrations
        case kms
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case vercel
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Reply.Create.Policies.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("activationDelayHours")
        public var activationDelayHours: Double
        @Named("intervalHours")
        public var intervalHours: Double
        @Named("nextRotationAt")
        public var nextRotationAt: String
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double

        public init(activationDelayHours: Double, intervalHours: Double, nextRotationAt: String, revokePreviousAfterHours: Double) {
            self.activationDelayHours = activationDelayHours
            self.intervalHours = intervalHours
            self.nextRotationAt = nextRotationAt
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKeys: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: VercelContracts7.V1.Kms.Issuers.Reply.Create.SigningKeys.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.DiscoveryLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "integrations": .integrations
            case "kms": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .integrations: "integrations"
        case .kms: "kms"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ProjectGrant.Kind
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, environments: [String], projectId: String, teamId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.environments = environments
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(
            createdAt: String,
            environments: [String],
            kind: VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ProjectGrant.Kind,
            projectId: String,
            teamId: String,
            updatedAt: String,
            tokenClaims: JSON?
        ) {
            self.createdAt = createdAt
            self.environments = environments
            self.kind = kind
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ConnexGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(clientId: String, createdAt: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .connexGrant
        }

        private init(clientId: String, createdAt: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.IntegrationTokensGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, integrationId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .integrationTokensGrant
        }

        private init(createdAt: String, integrationId: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get {
    public enum DiscoveryLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case integrations
        case kms
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case vercel
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Reply.Get.Policies.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("activationDelayHours")
        public var activationDelayHours: Double
        @Named("intervalHours")
        public var intervalHours: Double
        @Named("nextRotationAt")
        public var nextRotationAt: String
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double

        public init(activationDelayHours: Double, intervalHours: Double, nextRotationAt: String, revokePreviousAfterHours: Double) {
            self.activationDelayHours = activationDelayHours
            self.intervalHours = intervalHours
            self.nextRotationAt = nextRotationAt
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKeys: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: VercelContracts7.V1.Kms.Issuers.Reply.Get.SigningKeys.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.DiscoveryLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "integrations": .integrations
            case "kms": .kms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .integrations: "integrations"
        case .kms: "kms"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "vercel": .vercel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .vercel: "vercel"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ProjectGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ProjectGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGrant = "project-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ConnexGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ConnexGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connexGrant = "connex-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.IntegrationTokensGrant.Kind {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.IntegrationTokensGrant {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTokensGrant = "integration-tokens-grant"
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("project-grant") { return .projectGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ProjectGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("connex-grant") { return .connexGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ConnexGrant.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("integration-tokens-grant") {
                    return .integrationTokensGrant(try VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.IntegrationTokensGrant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ProjectGrant.coder.json(value)
                case .connexGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ConnexGrant.coder.json(value)
                case .integrationTokensGrant(let value): try VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.IntegrationTokensGrant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        public var environments: [String]
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ProjectGrant.Kind
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, environments: [String], projectId: String, teamId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.environments = environments
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .projectGrant
        }

        private init(
            createdAt: String,
            environments: [String],
            kind: VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ProjectGrant.Kind,
            projectId: String,
            teamId: String,
            updatedAt: String,
            tokenClaims: JSON?
        ) {
            self.createdAt = createdAt
            self.environments = environments
            self.kind = kind
            self.projectId = projectId
            self.teamId = teamId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnexGrant: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("createdAt")
        public var createdAt: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ConnexGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(clientId: String, createdAt: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .connexGrant
        }

        private init(clientId: String, createdAt: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ConnexGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationTokensGrant: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.IntegrationTokensGrant.Kind
        @Named("updatedAt")
        public var updatedAt: String
        @Named("tokenClaims")
        public var tokenClaims: JSON?

        public init(createdAt: String, integrationId: String, updatedAt: String, tokenClaims: JSON? = nil) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
            self.kind = .integrationTokensGrant
        }

        private init(createdAt: String, integrationId: String, kind: VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.IntegrationTokensGrant.Kind, updatedAt: String, tokenClaims: JSON?) {
            self.createdAt = createdAt
            self.integrationId = integrationId
            self.kind = kind
            self.updatedAt = updatedAt
            self.tokenClaims = tokenClaims
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "revoking": .revoking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .revoking: "revoking"
        case .other(let value): value
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicKey: Hashable, Sendable, JSON.Coded {
        public var alg: String?
        public var keyOps: [String]?
        public var kid: String?
        public var kty: String?
        public var use: String?
        public var x5c: [String]?
        @Named("x5t#S256")
        public var x5tS256: String?

        public init(alg: String? = nil, keyOps: [String]? = nil, kid: String? = nil, kty: String? = nil, use: String? = nil, x5c: [String]? = nil, x5tS256: String? = nil) {
            self.alg = alg
            self.keyOps = keyOps
            self.kid = kid
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.x5tS256 = x5tS256
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case revoking
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update {
    public enum DiscoveryLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case integrations
        case kms
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case vercel
        case other(String)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update {
    public enum Policies: Hashable, Sendable, JSON.Coded {
        indirect case projectGrant(VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ProjectGrant)
        indirect case connexGrant(VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.ConnexGrant)
        indirect case integrationTokensGrant(VercelContracts7.V1.Kms.Issuers.Reply.Update.Policies.IntegrationTokensGrant)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("activationDelayHours")
        public var activationDelayHours: Double
        @Named("intervalHours")
        public var intervalHours: Double
        @Named("nextRotationAt")
        public var nextRotationAt: String
        @Named("revokePreviousAfterHours")
        public var revokePreviousAfterHours: Double

        public init(activationDelayHours: Double, intervalHours: Double, nextRotationAt: String, revokePreviousAfterHours: Double) {
            self.activationDelayHours = activationDelayHours
            self.intervalHours = intervalHours
            self.nextRotationAt = nextRotationAt
            self.revokePreviousAfterHours = revokePreviousAfterHours
        }
    }
}

extension VercelContracts7.V1.Kms.Issuers.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKeys: Hashable, Sendable, JSON.Coded {
        public var algorithm: String
        @Named("createdAt")
        public var createdAt: String
        @Named("issuerId")
        public var issuerId: String
        @Named("keyId")
        public var keyId: String
        @Named("publicKeyFingerprint")
        public var publicKeyFingerprint: String
        public var status: VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("activateAt")
        public var activateAt: String?
        @Named("activatedAt")
        public var activatedAt: String?
        @Named("certificatePem")
        public var certificatePem: String?
        @Named("importKeyId")
        public var importKeyId: String?
        @Named("publicKey")
        public var publicKey: VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys.PublicKey?
        @Named("publicKeyPem")
        public var publicKeyPem: String?
        @Named("revokeAt")
        public var revokeAt: String?

        public init(
            algorithm: String,
            createdAt: String,
            issuerId: String,
            keyId: String,
            publicKeyFingerprint: String,
            status: VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys.Status,
            updatedAt: String,
            activateAt: String? = nil,
            activatedAt: String? = nil,
            certificatePem: String? = nil,
            importKeyId: String? = nil,
            publicKey: VercelContracts7.V1.Kms.Issuers.Reply.Update.SigningKeys.PublicKey? = nil,
            publicKeyPem: String? = nil,
            revokeAt: String? = nil
        ) {
            self.algorithm = algorithm
            self.createdAt = createdAt
            self.issuerId = issuerId
            self.keyId = keyId
            self.publicKeyFingerprint = publicKeyFingerprint
            self.status = status
            self.updatedAt = updatedAt
            self.activateAt = activateAt
            self.activatedAt = activatedAt
            self.certificatePem = certificatePem
            self.importKeyId = importKeyId
            self.publicKey = publicKey
            self.publicKeyPem = publicKeyPem
            self.revokeAt = revokeAt
        }
    }
}
