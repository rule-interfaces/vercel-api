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

extension VercelContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drains: Drains.Interface, Sendable {
        public protocol Interface {
            var test: VercelContracts5.V1.Drains.Test { get }
            func list(_ query: VercelContracts5.V1.Drains.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.List
            func create(
                _ query: VercelContracts5.V1.Drains.Request.CreateQuery,
                _ request: VercelContracts5.V1.Drains.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.Create
            func get(id: String, _ query: VercelContracts5.V1.Drains.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.Get
            func update(
                id: String,
                _ query: VercelContracts5.V1.Drains.Request.UpdateQuery,
                _ request: VercelContracts5.V1.Drains.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Drains.Reply.Update
            func delete(id: String, _ query: VercelContracts5.V1.Drains.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts5.V1.Drains: HTTP.Interface {}

extension VercelContracts5.V1.Drains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drains"
        HTTP.Query.form(VercelContracts5.V1.Drains.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.Drains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drains"
        HTTP.Query.form(VercelContracts5.V1.Drains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Drains.Request.Create.self)
    }
}

extension VercelContracts5.V1.Drains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drains"
        \.id
        HTTP.Query.form(VercelContracts5.V1.Drains.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Drains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/drains"
        \.id
        HTTP.Query.form(VercelContracts5.V1.Drains.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Drains.Request.Update.self)
    }
}

extension VercelContracts5.V1.Drains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/drains"
        \.id
        HTTP.Query.form(VercelContracts5.V1.Drains.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V1.Drains {
    public enum Request {}
}

extension VercelContracts5.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("includeMetadata")
        public var includeMetadata: Bool?
        @Named("includeDeliveryStats")
        public var includeDeliveryStats: Bool?
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, includeMetadata: Bool? = nil, includeDeliveryStats: Bool? = nil, includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.includeMetadata = includeMetadata
            self.includeDeliveryStats = includeDeliveryStats
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var projects: VercelContracts5.V1.Drains.Request.Create.Projects
        public var schemas: [String: VercelContracts5.V1.Drains.Request.Create.Schemas]
        @Named("projectIds")
        public var projectIds: [String]?
        public var filter: VercelContracts5.V1.Drains.Request.Create.Filter?
        public var delivery: VercelContracts5.V1.Drains.Request.Create.Delivery?
        public var sampling: [VercelContracts5.V1.Drains.Request.Create.Sampling]?
        public var transforms: [VercelContracts5.V1.Drains.Request.Create.Transforms]?
        public var source: VercelContracts5.V1.Drains.Request.Create.Source?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?

        public init(
            name: String,
            projects: VercelContracts5.V1.Drains.Request.Create.Projects,
            schemas: [String: VercelContracts5.V1.Drains.Request.Create.Schemas],
            projectIds: [String]? = nil,
            filter: VercelContracts5.V1.Drains.Request.Create.Filter? = nil,
            delivery: VercelContracts5.V1.Drains.Request.Create.Delivery? = nil,
            sampling: [VercelContracts5.V1.Drains.Request.Create.Sampling]? = nil,
            transforms: [VercelContracts5.V1.Drains.Request.Create.Transforms]? = nil,
            source: VercelContracts5.V1.Drains.Request.Create.Source? = nil,
            enableAutoPause: Bool? = nil
        ) {
            self.name = name
            self.projects = projects
            self.schemas = schemas
            self.projectIds = projectIds
            self.filter = filter
            self.delivery = delivery
            self.sampling = sampling
            self.transforms = transforms
            self.source = source
            self.enableAutoPause = enableAutoPause
        }
    }
}

extension VercelContracts5.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeMetadata")
        public var includeMetadata: Bool?
        @Named("includeDeliveryStats")
        public var includeDeliveryStats: Bool?
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeMetadata: Bool? = nil, includeDeliveryStats: Bool? = nil, includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeMetadata = includeMetadata
            self.includeDeliveryStats = includeDeliveryStats
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var projects: VercelContracts5.V1.Drains.Request.Update.Projects?
        @Named("projectIds")
        public var projectIds: [String]?
        public var filter: VercelContracts5.V1.Drains.Request.Update.Filter?
        public var schemas: [String: VercelContracts5.V1.Drains.Request.Update.Schemas]?
        public var delivery: VercelContracts5.V1.Drains.Request.Update.Delivery?
        public var sampling: [VercelContracts5.V1.Drains.Request.Update.Sampling]?
        public var transforms: [VercelContracts5.V1.Drains.Request.Update.Transforms]?
        public var status: VercelContracts5.V1.Drains.Request.Update.Status?
        public var source: VercelContracts5.V1.Drains.Request.Update.Source?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?

        public init(
            name: String? = nil,
            projects: VercelContracts5.V1.Drains.Request.Update.Projects? = nil,
            projectIds: [String]? = nil,
            filter: VercelContracts5.V1.Drains.Request.Update.Filter? = nil,
            schemas: [String: VercelContracts5.V1.Drains.Request.Update.Schemas]? = nil,
            delivery: VercelContracts5.V1.Drains.Request.Update.Delivery? = nil,
            sampling: [VercelContracts5.V1.Drains.Request.Update.Sampling]? = nil,
            transforms: [VercelContracts5.V1.Drains.Request.Update.Transforms]? = nil,
            status: VercelContracts5.V1.Drains.Request.Update.Status? = nil,
            source: VercelContracts5.V1.Drains.Request.Update.Source? = nil,
            enableAutoPause: Bool? = nil
        ) {
            self.name = name
            self.projects = projects
            self.projectIds = projectIds
            self.filter = filter
            self.schemas = schemas
            self.delivery = delivery
            self.sampling = sampling
            self.transforms = transforms
            self.status = status
            self.source = source
            self.enableAutoPause = enableAutoPause
        }
    }
}

extension VercelContracts5.V1.Drains.Request {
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

extension VercelContracts5.V1.Drains {
    public enum Reply {}
}

extension VercelContracts5.V1.Drains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var drains: VercelContracts5.V1.Drains.Reply.List.Drains

        public init(drains: VercelContracts5.V1.Drains.Reply.List.Drains) {
            self.drains = drains
        }
    }
}

extension VercelContracts5.V1.Drains.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Reply.Create.Object)
        indirect case integrationConfigurationUri(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: VercelContracts5.V1.Drains.Reply.Get.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: VercelContracts5.V1.Drains.Reply.Get.Schemas
        public var source: VercelContracts5.V1.Drains.Reply.Get.Source
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts5.V1.Drains.Reply.Get.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [VercelContracts5.V1.Drains.Reply.Get.Sampling]?
        public var status: VercelContracts5.V1.Drains.Reply.Get.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: VercelContracts5.V1.Drains.Reply.Get.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: VercelContracts5.V1.Drains.Reply.Get.FilterV2?

        public init(
            createdAt: Double,
            delivery: VercelContracts5.V1.Drains.Reply.Get.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: VercelContracts5.V1.Drains.Reply.Get.Schemas,
            source: VercelContracts5.V1.Drains.Reply.Get.Source,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts5.V1.Drains.Reply.Get.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [VercelContracts5.V1.Drains.Reply.Get.Sampling]? = nil,
            status: VercelContracts5.V1.Drains.Reply.Get.Status? = nil,
            teamId: String? = nil,
            deliveryStats: VercelContracts5.V1.Drains.Reply.Get.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: VercelContracts5.V1.Drains.Reply.Get.FilterV2? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
        }
    }
}

extension VercelContracts5.V1.Drains.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Reply.Update.Object)
        indirect case integrationConfigurationUri(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") {
                    return .s3(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") { return .otlphttp(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") {
                    return .clickhouse(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Clickhouse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.coder.json(value)
                case .`internal`(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth?
        public var compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Compression?
        public var secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth? = nil,
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Compression? = nil,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Auth?,
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Compression?,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Encoding
        public var endpoint: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth?
        public var secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth? = nil,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Auth?,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Compression
        public var encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ServerSideEncryption?

        public init(
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ObjectAcl?,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.Target
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(
            target: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.Target,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("self-served") {
                    return .selfServed(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(
            kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.Kind,
            defaultFor: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed.DefaultFor?
        ) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") { return .odata(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Odata.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kql") { return .kql(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") { return .basic(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.TypeValue
        public var deployment: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Deployment?
        public var log: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Log?
        public var project: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Project?

        public init(
            deployment: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Deployment? = nil,
            log: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Log? = nil,
            project: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Project? = nil
        ) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.TypeValue,
            deployment: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Deployment?,
            log: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Log?,
            project: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Basic)
        indirect case odata(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Odata)
        indirect case kql(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Http)
        indirect case otlphttp(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Otlphttp)
        indirect case clickhouse(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Clickhouse)
        indirect case s3(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.S3)
        indirect case `internal`(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery.Internal)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling.TypeValue
        public var env: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(
            rate: Double,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling.TypeValue,
            env: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling.Env?,
            requestPath: String?
        ) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.SelfServed)
        indirect case integration(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats.Window

        public init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter
        public let version: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Version

        public init(filter: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(filter: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Filter, version: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2.Version) {
            self.filter = filter
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") {
                    return .s3(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") { return .otlphttp(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") {
                    return .clickhouse(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Clickhouse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.coder.json(value)
                case .`internal`(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth?
        public var compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Compression?
        public var secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth? = nil,
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Compression? = nil,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Auth?,
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Compression?,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Encoding
        public var endpoint: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth?
        public var secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth? = nil,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Auth?,
            secret: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Compression
        public var encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ServerSideEncryption?

        public init(
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ObjectAcl?,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.Target
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(
            target: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.Target,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("self-served") {
                    return .selfServed(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(
            kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.Kind,
            defaultFor: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed.DefaultFor?
        ) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") { return .odata(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Odata.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kql") { return .kql(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") { return .basic(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.TypeValue
        public var deployment: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Deployment?
        public var log: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Log?
        public var project: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Project?

        public init(
            deployment: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Deployment? = nil,
            log: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Log? = nil,
            project: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Project? = nil
        ) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.TypeValue,
            deployment: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Deployment?,
            log: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Log?,
            project: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Basic)
        indirect case odata(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Odata)
        indirect case kql(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.Access {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.Access {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case some
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["access"] == .string("some") { return .some(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.coder.parse(json: json)) }
                if json.isObject && json["access"] == .string("all") { return .all(try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.coder.json(value)
                case .some(let value): try VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let access: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.Access
        @Named("managedBy")
        public var managedBy: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.ManagedBy

        public init(managedBy: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.ManagedBy) {
            self.managedBy = managedBy
            self.access = .all
        }

        private init(
            access: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.Access,
            managedBy: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All.ManagedBy
        ) {
            self.access = access
            self.managedBy = managedBy
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Some: Hashable, Sendable, JSON.Coded {
        public let access: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.Access
        @Named("projectIds")
        public var projectIds: [String]
        @Named("managedBy")
        public var managedBy: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.ManagedBy

        public init(projectIds: [String], managedBy: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.ManagedBy) {
            self.projectIds = projectIds
            self.managedBy = managedBy
            self.access = .some
        }

        private init(
            access: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.Access,
            projectIds: [String],
            managedBy: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some.ManagedBy
        ) {
            self.access = access
            self.projectIds = projectIds
            self.managedBy = managedBy
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Http)
        indirect case otlphttp(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Otlphttp)
        indirect case clickhouse(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Clickhouse)
        indirect case s3(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.S3)
        indirect case `internal`(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery.Internal)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling.TypeValue
        public var env: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(
            rate: Double,
            type: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling.TypeValue,
            env: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling.Env?,
            requestPath: String?
        ) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.SelfServed)
        indirect case integration(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats.Window

        public init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter
        public let version: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Version

        public init(filter: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(filter: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Filter, version: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2.Version) {
            self.filter = filter
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2 {
    public enum ProjectAccess: Hashable, Sendable, JSON.Coded {
        indirect case all(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.All)
        indirect case some(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess.Some)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList2(try JSON.Array(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.coder).json(value)
                case .objectList2(let value): try JSON.Array(VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Schemas
        public var source: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling]?
        public var status: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2?

        public init(
            createdAt: Double,
            delivery: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Schemas,
            source: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Source,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Sampling]? = nil,
            status: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.Status? = nil,
            teamId: String? = nil,
            deliveryStats: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList.FilterV2? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List.Drains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList2: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Schemas
        public var source: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling]?
        public var status: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2?
        @Named("integrationConfigurationUri")
        public var integrationConfigurationUri: String?
        @Named("integrationIcon")
        public var integrationIcon: String?
        @Named("integrationWebsite")
        public var integrationWebsite: String?
        @Named("projectAccess")
        public var projectAccess: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess?

        public init(
            createdAt: Double,
            delivery: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Schemas,
            source: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Source,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Sampling]? = nil,
            status: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.Status? = nil,
            teamId: String? = nil,
            deliveryStats: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.FilterV2? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectAccess: VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2.ProjectAccess? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
            self.integrationConfigurationUri = integrationConfigurationUri
            self.integrationIcon = integrationIcon
            self.integrationWebsite = integrationWebsite
            self.projectAccess = projectAccess
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.List {
    public enum Drains: Hashable, Sendable, JSON.Coded {
        indirect case objectList([VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList])
        indirect case objectList2([VercelContracts5.V1.Drains.Reply.List.Drains.ObjectList2])
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Projects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "some": .some
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .some: "some"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "lambda": .lambda
            case "static": .`static`
            case "external": .external
            case "firewall": .firewall
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .lambda: "lambda"
        case .`static`: "static"
        case .external: "external"
        case .firewall: "firewall"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case lambda
        case `static`
        case external
        case firewall
        case redirect
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var sources: [VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Log.Sources]?

        public init(sources: [VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Log.Sources]? = nil) {
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "text"]) { return .text(try VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Text.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type"]) { return .project(try VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .project(let value): try VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.coder.json(value)
                case .text(let value): try VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Text.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var project: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.ProjectValue?
        public var log: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Log?
        public var deployment: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Deployment?

        public init(
            type: String,
            project: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.ProjectValue? = nil,
            log: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Log? = nil,
            deployment: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project.Deployment? = nil
        ) {
            self.type = type
            self.project = project
            self.log = log
            self.deployment = deployment
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Filter {
    public enum FilterValue: Hashable, Sendable, JSON.Coded {
        indirect case project(VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Project)
        indirect case text(VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue.Text)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "mode", "tokenUrl"]) {
                    return .tokenUrl(try VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth.TokenUrl.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "mode"]) { return .object(try VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth.Object.coder.json(value)
                case .tokenUrl(let value): try VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth.TokenUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        public var audience: String?

        public init(type: String, mode: String, audience: String? = nil) {
            self.type = type
            self.mode = mode
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUrl: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var scope: String?
        public var resource: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?

        public init(
            type: String,
            mode: String,
            tokenUrl: String,
            audience: String? = nil,
            clientId: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            authorizationDetails: String? = nil
        ) {
            self.type = type
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.clientId = clientId
            self.scope = scope
            self.resource = resource
            self.authorizationDetails = authorizationDetails
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth.Object)
        indirect case tokenUrl(VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth.TokenUrl)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Endpoint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["traces"]) { return .traces(try String.coder.parse(json: json["traces"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .traces(let value): .object([("traces", try String.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "proto": .proto
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proto: "proto"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "mode", "tokenUrl"]) {
                    return .tokenUrl(try VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth.TokenUrl.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "mode"]) { return .object(try VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth.Object.coder.json(value)
                case .tokenUrl(let value): try VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth.TokenUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        public var audience: String?

        public init(type: String, mode: String, audience: String? = nil) {
            self.type = type
            self.mode = mode
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUrl: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var scope: String?
        public var resource: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?

        public init(
            type: String,
            mode: String,
            tokenUrl: String,
            audience: String? = nil,
            clientId: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            authorizationDetails: String? = nil
        ) {
            self.type = type
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.clientId = clientId
            self.scope = scope
            self.resource = resource
            self.authorizationDetails = authorizationDetails
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2 {
    public enum Endpoint: Hashable, Sendable, JSON.Coded {
        indirect case traces(String)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proto
        case json
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Object2 {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth.Object)
        indirect case tokenUrl(VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth.TokenUrl)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "bucket-owner-read": .bucketOwnerRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .bucketOwnerRead: "bucket-owner-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery.Hive {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case bucketOwnerRead
        case bucketOwnerFullControl
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") { return .hive(try VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts5.V1.Drains.Request.Create.Delivery.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) {
                    return .object2(try VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Request.Create.Delivery.Object.coder.json(value)
                case .object2(let value): try VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.coder.json(value)
                case .hive(let value): try VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Encoding
        public var headers: [String: String]
        public var compression: VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Compression?
        public var secret: String?
        public var auth: VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Encoding,
            headers: [String: String],
            compression: VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Compression? = nil,
            secret: String? = nil,
            auth: VercelContracts5.V1.Drains.Request.Create.Delivery.Object.Auth? = nil,
            staticIp: Bool? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.headers = headers
            self.compression = compression
            self.secret = secret
            self.auth = auth
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Endpoint
        public var encoding: VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Encoding
        public var headers: [String: String]
        public var secret: String?
        public var auth: VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Endpoint,
            encoding: VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Encoding,
            headers: [String: String],
            secret: String? = nil,
            auth: VercelContracts5.V1.Drains.Request.Create.Delivery.Object2.Auth? = nil,
            staticIp: Bool? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.headers = headers
            self.secret = secret
            self.auth = auth
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hive: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Encoding
        public var compression: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Compression
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.FileStructure
        @Named("roleArn")
        public var roleArn: String
        public var region: String
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ServerSideEncryption?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ObjectAcl?

        public init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Encoding,
            compression: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Compression,
            roleArn: String,
            region: String,
            serverSideEncryption: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ServerSideEncryption? = nil,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ObjectAcl? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.compression = compression
            self.roleArn = roleArn
            self.region = region
            self.serverSideEncryption = serverSideEncryption
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.fileStructure = .hive
        }

        private init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Encoding,
            compression: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.Compression,
            fileStructure: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.FileStructure,
            roleArn: String,
            region: String,
            serverSideEncryption: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ServerSideEncryption?,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Request.Create.Delivery.Hive.ObjectAcl?
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.compression = compression
            self.fileStructure = fileStructure
            self.roleArn = roleArn
            self.region = region
            self.serverSideEncryption = serverSideEncryption
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Source.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["externalResourceId"]) {
                    return .externalResourceId(try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.ExternalResourceId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["resourceId"]) { return .resourceId(try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.ResourceId.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["kind"]) { return .object(try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .externalResourceId(let value): try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.ExternalResourceId.coder.json(value)
                case .resourceId(let value): try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.ResourceId.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Source.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalResourceId: Hashable, Sendable, JSON.Coded {
        @Named("externalResourceId")
        public var externalResourceId: String
        public var kind: String?

        public init(externalResourceId: String, kind: String? = nil) {
            self.externalResourceId = externalResourceId
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Source.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceId: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String
        public var kind: String?

        public init(resourceId: String, kind: String? = nil) {
            self.resourceId = resourceId
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Source.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["kind"]) { return .object(try VercelContracts5.V1.Drains.Request.Create.Source.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts5.V1.Drains.Request.Create.Source.`Any`.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Drains.Request.Create.Source.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Source {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case externalResourceId(VercelContracts5.V1.Drains.Request.Create.Source.`Any`.ExternalResourceId)
        indirect case resourceId(VercelContracts5.V1.Drains.Request.Create.Source.`Any`.ResourceId)
        indirect case object(VercelContracts5.V1.Drains.Request.Create.Source.`Any`.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create {
    public enum Projects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case some
        case all
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var filter: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue

        public init(version: String, filter: VercelContracts5.V1.Drains.Request.Create.Filter.FilterValue) {
            self.version = version
            self.filter = filter
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Request.Create.Delivery.Object)
        indirect case object2(VercelContracts5.V1.Drains.Request.Create.Delivery.Object2)
        indirect case hive(VercelContracts5.V1.Drains.Request.Create.Delivery.Hive)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var rate: Double
        public var env: VercelContracts5.V1.Drains.Request.Create.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(type: String, rate: Double, env: VercelContracts5.V1.Drains.Request.Create.Sampling.Env? = nil, requestPath: String? = nil) {
            self.type = type
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts5.V1.Drains.Request.Create.Source.`Any`)
        indirect case object(VercelContracts5.V1.Drains.Request.Create.Source.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") {
                    return .s3(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") { return .otlphttp(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") { return .clickhouse(try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Clickhouse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.coder.json(value)
                case .`internal`(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth?
        public var compression: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Compression?
        public var secret: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth? = nil,
            compression: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Compression? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Auth?,
            compression: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Compression?,
            secret: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Encoding
        public var endpoint: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth?
        public var secret: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Auth?,
            secret: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Compression
        public var encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ServerSideEncryption?

        public init(
            compression: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ObjectAcl?,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.Target
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(target: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.Target, type: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try VercelContracts5.V1.Drains.Reply.Create.Object.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("self-served") { return .selfServed(try VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.Kind, defaultFor: VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed.DefaultFor?) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts5.V1.Drains.Reply.Create.Object.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts5.V1.Drains.Reply.Create.Object.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") { return .odata(try VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Odata.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kql") { return .kql(try VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") { return .basic(try VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.TypeValue
        public var deployment: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Deployment?
        public var log: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Log?
        public var project: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Project?

        public init(
            deployment: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Deployment? = nil,
            log: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Log? = nil,
            project: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Project? = nil
        ) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.TypeValue,
            deployment: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Deployment?,
            log: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Log?,
            project: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Basic)
        indirect case odata(VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Odata)
        indirect case kql(VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Http)
        indirect case otlphttp(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Otlphttp)
        indirect case clickhouse(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Clickhouse)
        indirect case s3(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.S3)
        indirect case `internal`(VercelContracts5.V1.Drains.Reply.Create.Object.Delivery.Internal)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: VercelContracts5.V1.Drains.Reply.Create.Object.Sampling.TypeValue
        public var env: VercelContracts5.V1.Drains.Reply.Create.Object.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: VercelContracts5.V1.Drains.Reply.Create.Object.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(rate: Double, type: VercelContracts5.V1.Drains.Reply.Create.Object.Sampling.TypeValue, env: VercelContracts5.V1.Drains.Reply.Create.Object.Sampling.Env?, requestPath: String?) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts5.V1.Drains.Reply.Create.Object.Source.SelfServed)
        indirect case integration(VercelContracts5.V1.Drains.Reply.Create.Object.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats.Window

        public init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter
        public let version: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Version

        public init(filter: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(filter: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Filter, version: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2.Version) {
            self.filter = filter
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") {
                    return .s3(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") {
                    return .otlphttp(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("clickhouse") {
                    return .clickhouse(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Clickhouse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.coder.json(value)
                case .`internal`(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth?
        public var compression: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Compression?
        public var secret: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth? = nil,
            compression: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Compression? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Auth?,
            compression: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Compression?,
            secret: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding
        public var endpoint: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth?
        public var secret: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Auth?,
            secret: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Compression
        public var encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption?

        public init(
            compression: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ObjectAcl?,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.Target
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(
            target: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.Target,
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("self-served") {
                    return .selfServed(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(
            kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.Kind,
            defaultFor: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed.DefaultFor?
        ) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") {
                    return .odata(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Odata.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kql") { return .kql(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") {
                    return .basic(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.TypeValue
        public var deployment: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment?
        public var log: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log?
        public var project: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Project?

        public init(
            deployment: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment? = nil,
            log: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log? = nil,
            project: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Project? = nil
        ) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.TypeValue,
            deployment: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment?,
            log: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log?,
            project: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Basic)
        indirect case odata(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Odata)
        indirect case kql(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.Access {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.Access {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case some
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["access"] == .string("some") {
                    return .some(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.coder.parse(json: json))
                }
                if json.isObject && json["access"] == .string("all") { return .all(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.coder.json(value)
                case .some(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let access: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.Access
        @Named("managedBy")
        public var managedBy: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy

        public init(managedBy: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy) {
            self.managedBy = managedBy
            self.access = .all
        }

        private init(
            access: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.Access,
            managedBy: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy
        ) {
            self.access = access
            self.managedBy = managedBy
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Some: Hashable, Sendable, JSON.Coded {
        public let access: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.Access
        @Named("projectIds")
        public var projectIds: [String]
        @Named("managedBy")
        public var managedBy: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy

        public init(projectIds: [String], managedBy: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy) {
            self.projectIds = projectIds
            self.managedBy = managedBy
            self.access = .some
        }

        private init(
            access: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.Access,
            projectIds: [String],
            managedBy: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy
        ) {
            self.access = access
            self.projectIds = projectIds
            self.managedBy = managedBy
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Http)
        indirect case otlphttp(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Otlphttp)
        indirect case clickhouse(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Clickhouse)
        indirect case s3(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.S3)
        indirect case `internal`(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery.Internal)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling.TypeValue
        public var env: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(
            rate: Double,
            type: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling.TypeValue,
            env: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling.Env?,
            requestPath: String?
        ) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.SelfServed)
        indirect case integration(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats.Window

        public init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter
        public let version: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Version

        public init(filter: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(
            filter: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Filter,
            version: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2.Version
        ) {
            self.filter = filter
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri {
    public enum ProjectAccess: Hashable, Sendable, JSON.Coded {
        indirect case all(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.All)
        indirect case some(VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess.Some)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["createdAt", "delivery", "id", "name", "ownerId", "schemas", "source", "updatedAt"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts5.V1.Drains.Reply.Create.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["createdAt", "delivery", "id", "name", "ownerId", "schemas", "source", "updatedAt"]) {
                    return .integrationConfigurationUri(try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Reply.Create.Object.coder.json(value)
                case .integrationConfigurationUri(let value): try VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: VercelContracts5.V1.Drains.Reply.Create.Object.Schemas
        public var source: VercelContracts5.V1.Drains.Reply.Create.Object.Source
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts5.V1.Drains.Reply.Create.Object.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [VercelContracts5.V1.Drains.Reply.Create.Object.Sampling]?
        public var status: VercelContracts5.V1.Drains.Reply.Create.Object.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2?

        public init(
            createdAt: Double,
            delivery: VercelContracts5.V1.Drains.Reply.Create.Object.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: VercelContracts5.V1.Drains.Reply.Create.Object.Schemas,
            source: VercelContracts5.V1.Drains.Reply.Create.Object.Source,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts5.V1.Drains.Reply.Create.Object.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [VercelContracts5.V1.Drains.Reply.Create.Object.Sampling]? = nil,
            status: VercelContracts5.V1.Drains.Reply.Create.Object.Status? = nil,
            teamId: String? = nil,
            deliveryStats: VercelContracts5.V1.Drains.Reply.Create.Object.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: VercelContracts5.V1.Drains.Reply.Create.Object.FilterV2? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationConfigurationUri: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Schemas
        public var source: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling]?
        public var status: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2?
        @Named("integrationConfigurationUri")
        public var integrationConfigurationUri: String?
        @Named("integrationIcon")
        public var integrationIcon: String?
        @Named("integrationWebsite")
        public var integrationWebsite: String?
        @Named("projectAccess")
        public var projectAccess: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess?

        public init(
            createdAt: Double,
            delivery: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Schemas,
            source: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Source,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Sampling]? = nil,
            status: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.Status? = nil,
            teamId: String? = nil,
            deliveryStats: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.FilterV2? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectAccess: VercelContracts5.V1.Drains.Reply.Create.IntegrationConfigurationUri.ProjectAccess? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
            self.integrationConfigurationUri = integrationConfigurationUri
            self.integrationIcon = integrationIcon
            self.integrationWebsite = integrationWebsite
            self.projectAccess = projectAccess
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") {
                    return .s3(try VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") { return .otlphttp(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") { return .clickhouse(try VercelContracts5.V1.Drains.Reply.Get.Delivery.Clickhouse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.coder.json(value)
                case .`internal`(let value): try VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth?
        public var compression: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Compression?
        public var secret: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth? = nil,
            compression: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Compression? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Auth?,
            compression: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Compression?,
            secret: VercelContracts5.V1.Drains.Reply.Get.Delivery.Http.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Encoding
        public var endpoint: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth?
        public var secret: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Auth?,
            secret: VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Compression
        public var encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ServerSideEncryption?

        public init(
            compression: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ObjectAcl?,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Get.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.Target
        public let type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(target: VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.Target, type: VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try VercelContracts5.V1.Drains.Reply.Get.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("self-served") { return .selfServed(try VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts5.V1.Drains.Reply.Get.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.Kind, defaultFor: VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed.DefaultFor?) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts5.V1.Drains.Reply.Get.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(integrationConfigurationId: String, integrationId: String, kind: VercelContracts5.V1.Drains.Reply.Get.Source.Integration.Kind, externalResourceId: String?, resourceId: String?) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") { return .odata(try VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Odata.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kql") { return .kql(try VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") { return .basic(try VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.TypeValue
        public var deployment: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Deployment?
        public var log: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Log?
        public var project: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Project?

        public init(
            deployment: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Deployment? = nil,
            log: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Log? = nil,
            project: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Project? = nil
        ) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.TypeValue,
            deployment: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Deployment?,
            log: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Log?,
            project: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Basic)
        indirect case odata(VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Odata)
        indirect case kql(VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(VercelContracts5.V1.Drains.Reply.Get.Delivery.Http)
        indirect case otlphttp(VercelContracts5.V1.Drains.Reply.Get.Delivery.Otlphttp)
        indirect case clickhouse(VercelContracts5.V1.Drains.Reply.Get.Delivery.Clickhouse)
        indirect case s3(VercelContracts5.V1.Drains.Reply.Get.Delivery.S3)
        indirect case `internal`(VercelContracts5.V1.Drains.Reply.Get.Delivery.Internal)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: VercelContracts5.V1.Drains.Reply.Get.Sampling.TypeValue
        public var env: VercelContracts5.V1.Drains.Reply.Get.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: VercelContracts5.V1.Drains.Reply.Get.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(rate: Double, type: VercelContracts5.V1.Drains.Reply.Get.Sampling.TypeValue, env: VercelContracts5.V1.Drains.Reply.Get.Sampling.Env?, requestPath: String?) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts5.V1.Drains.Reply.Get.Source.SelfServed)
        indirect case integration(VercelContracts5.V1.Drains.Reply.Get.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: VercelContracts5.V1.Drains.Reply.Get.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: VercelContracts5.V1.Drains.Reply.Get.DeliveryStats.Window

        public init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Get.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Get.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: VercelContracts5.V1.Drains.Reply.Get.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter
        public let version: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Version

        public init(filter: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(filter: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Filter, version: VercelContracts5.V1.Drains.Reply.Get.FilterV2.Version) {
            self.filter = filter
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Projects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "some": .some
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .some: "some"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "lambda": .lambda
            case "static": .`static`
            case "external": .external
            case "firewall": .firewall
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .lambda: "lambda"
        case .`static`: "static"
        case .external: "external"
        case .firewall: "firewall"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case lambda
        case `static`
        case external
        case firewall
        case redirect
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var sources: [VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Log.Sources]?

        public init(sources: [VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Log.Sources]? = nil) {
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "text"]) { return .text(try VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Text.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type"]) { return .project(try VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .project(let value): try VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.coder.json(value)
                case .text(let value): try VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Text.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var project: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.ProjectValue?
        public var log: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Log?
        public var deployment: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Deployment?

        public init(
            type: String,
            project: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.ProjectValue? = nil,
            log: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Log? = nil,
            deployment: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project.Deployment? = nil
        ) {
            self.type = type
            self.project = project
            self.log = log
            self.deployment = deployment
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter.Object {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case project(VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Project)
        indirect case text(VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter.Text)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["version", "filter"]) { return .object(try VercelContracts5.V1.Drains.Request.Update.Filter.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Drains.Request.Update.Filter.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var filter: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter

        public init(version: String, filter: VercelContracts5.V1.Drains.Request.Update.Filter.Object.Filter) {
            self.version = version
            self.filter = filter
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "mode", "tokenUrl"]) {
                    return .tokenUrl(try VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth.TokenUrl.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "mode"]) { return .object(try VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth.Object.coder.json(value)
                case .tokenUrl(let value): try VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth.TokenUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        public var audience: String?

        public init(type: String, mode: String, audience: String? = nil) {
            self.type = type
            self.mode = mode
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUrl: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var scope: String?
        public var resource: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?

        public init(
            type: String,
            mode: String,
            tokenUrl: String,
            audience: String? = nil,
            clientId: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            authorizationDetails: String? = nil
        ) {
            self.type = type
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.clientId = clientId
            self.scope = scope
            self.resource = resource
            self.authorizationDetails = authorizationDetails
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth.Object)
        indirect case tokenUrl(VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth.TokenUrl)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Endpoint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Vercel.has(json, ["traces"]) { return .traces(try String.coder.parse(json: json["traces"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .traces(let value): .object([("traces", try String.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "proto": .proto
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proto: "proto"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["type", "mode", "tokenUrl"]) {
                    return .tokenUrl(try VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth.TokenUrl.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["type", "mode"]) { return .object(try VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth.Object.coder.json(value)
                case .tokenUrl(let value): try VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth.TokenUrl.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        public var audience: String?

        public init(type: String, mode: String, audience: String? = nil) {
            self.type = type
            self.mode = mode
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUrl: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var audience: String?
        @Named("clientId")
        public var clientId: String?
        public var scope: String?
        public var resource: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?

        public init(
            type: String,
            mode: String,
            tokenUrl: String,
            audience: String? = nil,
            clientId: String? = nil,
            scope: String? = nil,
            resource: String? = nil,
            authorizationDetails: String? = nil
        ) {
            self.type = type
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.clientId = clientId
            self.scope = scope
            self.resource = resource
            self.authorizationDetails = authorizationDetails
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2 {
    public enum Endpoint: Hashable, Sendable, JSON.Coded {
        indirect case traces(String)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proto
        case json
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Object2 {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth.Object)
        indirect case tokenUrl(VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth.TokenUrl)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "bucket-owner-read": .bucketOwnerRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .bucketOwnerRead: "bucket-owner-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery.Hive {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case bucketOwnerRead
        case bucketOwnerFullControl
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") { return .hive(try VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts5.V1.Drains.Request.Update.Delivery.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["type", "endpoint", "encoding", "headers"]) {
                    return .object2(try VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Request.Update.Delivery.Object.coder.json(value)
                case .object2(let value): try VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.coder.json(value)
                case .hive(let value): try VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Encoding
        public var headers: [String: String]
        public var compression: VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Compression?
        public var secret: String?
        public var auth: VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Encoding,
            headers: [String: String],
            compression: VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Compression? = nil,
            secret: String? = nil,
            auth: VercelContracts5.V1.Drains.Request.Update.Delivery.Object.Auth? = nil,
            staticIp: Bool? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.headers = headers
            self.compression = compression
            self.secret = secret
            self.auth = auth
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Endpoint
        public var encoding: VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Encoding
        public var headers: [String: String]
        public var secret: String?
        public var auth: VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            type: String,
            endpoint: VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Endpoint,
            encoding: VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Encoding,
            headers: [String: String],
            secret: String? = nil,
            auth: VercelContracts5.V1.Drains.Request.Update.Delivery.Object2.Auth? = nil,
            staticIp: Bool? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.headers = headers
            self.secret = secret
            self.auth = auth
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hive: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpoint: String
        public var encoding: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Encoding
        public var compression: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Compression
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.FileStructure
        @Named("roleArn")
        public var roleArn: String
        public var region: String
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ServerSideEncryption?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ObjectAcl?

        public init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Encoding,
            compression: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Compression,
            roleArn: String,
            region: String,
            serverSideEncryption: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ServerSideEncryption? = nil,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ObjectAcl? = nil
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.compression = compression
            self.roleArn = roleArn
            self.region = region
            self.serverSideEncryption = serverSideEncryption
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.fileStructure = .hive
        }

        private init(
            type: String,
            endpoint: String,
            encoding: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Encoding,
            compression: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.Compression,
            fileStructure: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.FileStructure,
            roleArn: String,
            region: String,
            serverSideEncryption: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ServerSideEncryption?,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Request.Update.Delivery.Hive.ObjectAcl?
        ) {
            self.type = type
            self.endpoint = endpoint
            self.encoding = encoding
            self.compression = compression
            self.fileStructure = fileStructure
            self.roleArn = roleArn
            self.region = region
            self.serverSideEncryption = serverSideEncryption
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Source.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["externalResourceId"]) {
                    return .externalResourceId(try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.ExternalResourceId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["resourceId"]) { return .resourceId(try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.ResourceId.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["kind"]) { return .object(try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .externalResourceId(let value): try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.ExternalResourceId.coder.json(value)
                case .resourceId(let value): try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.ResourceId.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Source.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalResourceId: Hashable, Sendable, JSON.Coded {
        @Named("externalResourceId")
        public var externalResourceId: String
        public var kind: String?

        public init(externalResourceId: String, kind: String? = nil) {
            self.externalResourceId = externalResourceId
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Source.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceId: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String
        public var kind: String?

        public init(resourceId: String, kind: String? = nil) {
            self.resourceId = resourceId
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Source.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["kind"]) { return .object(try VercelContracts5.V1.Drains.Request.Update.Source.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts5.V1.Drains.Request.Update.Source.`Any`.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Drains.Request.Update.Source.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Source {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case externalResourceId(VercelContracts5.V1.Drains.Request.Update.Source.`Any`.ExternalResourceId)
        indirect case resourceId(VercelContracts5.V1.Drains.Request.Update.Source.`Any`.ResourceId)
        indirect case object(VercelContracts5.V1.Drains.Request.Update.Source.`Any`.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Update.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    public enum Projects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case some
        case all
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts5.V1.Drains.Request.Update.Filter.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var version: String

        public init(version: String) {
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts5.V1.Drains.Request.Update.Delivery.Object)
        indirect case object2(VercelContracts5.V1.Drains.Request.Update.Delivery.Object2)
        indirect case hive(VercelContracts5.V1.Drains.Request.Update.Delivery.Hive)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var rate: Double
        public var env: VercelContracts5.V1.Drains.Request.Update.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(type: String, rate: Double, env: VercelContracts5.V1.Drains.Request.Update.Sampling.Env? = nil, requestPath: String? = nil) {
            self.type = type
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Request.Update {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts5.V1.Drains.Request.Update.Source.`Any`)
        indirect case object(VercelContracts5.V1.Drains.Request.Update.Source.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") {
                    return .s3(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") { return .otlphttp(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") { return .clickhouse(try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Clickhouse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.coder.json(value)
                case .`internal`(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth?
        public var compression: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Compression?
        public var secret: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth? = nil,
            compression: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Compression? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Auth?,
            compression: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Compression?,
            secret: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Encoding
        public var endpoint: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth?
        public var secret: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Auth?,
            secret: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Compression
        public var encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ServerSideEncryption?

        public init(
            compression: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ObjectAcl?,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.Target
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(target: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.Target, type: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try VercelContracts5.V1.Drains.Reply.Update.Object.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("self-served") { return .selfServed(try VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.Kind, defaultFor: VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed.DefaultFor?) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts5.V1.Drains.Reply.Update.Object.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts5.V1.Drains.Reply.Update.Object.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") { return .odata(try VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Odata.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("kql") { return .kql(try VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") { return .basic(try VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.TypeValue
        public var deployment: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Deployment?
        public var log: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Log?
        public var project: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Project?

        public init(
            deployment: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Deployment? = nil,
            log: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Log? = nil,
            project: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Project? = nil
        ) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.TypeValue,
            deployment: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Deployment?,
            log: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Log?,
            project: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Basic)
        indirect case odata(VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Odata)
        indirect case kql(VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Http)
        indirect case otlphttp(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Otlphttp)
        indirect case clickhouse(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Clickhouse)
        indirect case s3(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.S3)
        indirect case `internal`(VercelContracts5.V1.Drains.Reply.Update.Object.Delivery.Internal)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: VercelContracts5.V1.Drains.Reply.Update.Object.Sampling.TypeValue
        public var env: VercelContracts5.V1.Drains.Reply.Update.Object.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: VercelContracts5.V1.Drains.Reply.Update.Object.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(rate: Double, type: VercelContracts5.V1.Drains.Reply.Update.Object.Sampling.TypeValue, env: VercelContracts5.V1.Drains.Reply.Update.Object.Sampling.Env?, requestPath: String?) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts5.V1.Drains.Reply.Update.Object.Source.SelfServed)
        indirect case integration(VercelContracts5.V1.Drains.Reply.Update.Object.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats.Window

        public init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter
        public let version: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Version

        public init(filter: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(filter: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Filter, version: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2.Version) {
            self.filter = filter
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtBearer = "jwt_bearer"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.Mode {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokenExchange = "token_exchange"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("token_exchange") && json["type"] == .string("oidc") {
                    return .tokenExchange(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("jwt_bearer") && json["type"] == .string("oidc") {
                    return .jwtBearer(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwtBearer(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.coder.json(value)
                case .tokenExchange(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtBearer: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.Mode
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.TypeValue
        public var audience: String?

        public init(audience: String? = nil) {
            self.audience = audience
            self.mode = .jwtBearer
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.Mode,
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer.TypeValue,
            audience: String?
        ) {
            self.mode = mode
            self.type = type
            self.audience = audience
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchange: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.Mode
        @Named("tokenUrl")
        public var tokenUrl: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.TypeValue
        public var audience: String?
        @Named("authorizationDetails")
        public var authorizationDetails: String?
        @Named("clientId")
        public var clientId: String?
        public var resource: String?
        public var scope: String?

        public init(tokenUrl: String, audience: String? = nil, authorizationDetails: String? = nil, clientId: String? = nil, resource: String? = nil, scope: String? = nil) {
            self.tokenUrl = tokenUrl
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
            self.mode = .tokenExchange
            self.type = .oidc
        }

        private init(
            mode: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.Mode,
            tokenUrl: String,
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange.TypeValue,
            audience: String?,
            authorizationDetails: String?,
            clientId: String?,
            resource: String?,
            scope: String?
        ) {
            self.mode = mode
            self.tokenUrl = tokenUrl
            self.type = type
            self.audience = audience
            self.authorizationDetails = authorizationDetails
            self.clientId = clientId
            self.resource = resource
            self.scope = scope
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationSecret = "INTEGRATION_SECRET"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("INTEGRATION_SECRET") {
                    return .integrationSecret(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integrationSecret(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationSecret: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.Kind

        public init() {
            self.kind = .integrationSecret
        }

        private init(kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret.Kind) {
            self.kind = kind
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum Auth: Hashable, Sendable, JSON.Coded {
        indirect case jwtBearer(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.JwtBearer)
        indirect case tokenExchange(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth.TokenExchange)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var traces: String

        public init(traces: String) {
            self.traces = traces
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum Secret: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integrationSecret(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret.IntegrationSecret)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otlphttp
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.FileStructure {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ObjectAcl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authenticated-read": .authenticatedRead
            case "aws-exec-read": .awsExecRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            case "bucket-owner-read": .bucketOwnerRead
            case "private": .`private`
            case "public-read": .publicRead
            case "public-read-write": .publicReadWrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authenticatedRead: "authenticated-read"
        case .awsExecRead: "aws-exec-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .bucketOwnerRead: "bucket-owner-read"
        case .`private`: "private"
        case .publicRead: "public-read"
        case .publicReadWrite: "public-read-write"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AES256": .aes256
            case "aws:kms": .awsKms
            case "aws:kms:dsse": .awsKmsDsse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aes256: "AES256"
        case .awsKms: "aws:kms"
        case .awsKmsDsse: "aws:kms:dsse"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3 {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3 {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3 {
    public enum FileStructure: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hive
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3 {
    public enum ObjectAcl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authenticatedRead
        case awsExecRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case publicRead
        case publicReadWrite
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3 {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aes256
        case awsKms
        case awsKmsDsse
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.Target {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal {
    public enum Target: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelOtelTracesDb = "vercel-otel-traces-db"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `internal`
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["fileStructure"] == .string("hive") && json["type"] == .string("s3") {
                    return .s3(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.coder.parse(json: json))
                }
                if json.isObject && json["target"] == .string("vercel-otel-traces-db") && json["type"] == .string("internal") {
                    return .`internal`(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("http") { return .http(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otlphttp") {
                    return .otlphttp(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("clickhouse") {
                    return .clickhouse(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Clickhouse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.coder.json(value)
                case .otlphttp(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.coder.json(value)
                case .clickhouse(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Clickhouse.coder.json(value)
                case .s3(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.coder.json(value)
                case .`internal`(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Encoding
        public var endpoint: String
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth?
        public var compression: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Compression?
        public var secret: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth? = nil,
            compression: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Compression? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
            self.type = .http
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Encoding,
            endpoint: String,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Auth?,
            compression: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Compression?,
            secret: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.compression = compression
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Otlphttp: Hashable, Sendable, JSON.Coded {
        public var encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding
        public var endpoint: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Endpoint
        public var headers: [String: String]
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.TypeValue
        public var auth: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth?
        public var secret: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret?
        @Named("staticIp")
        public var staticIp: Bool?

        public init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            auth: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth? = nil,
            secret: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret? = nil,
            staticIp: Bool? = nil
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
            self.type = .otlphttp
        }

        private init(
            encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Encoding,
            endpoint: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Endpoint,
            headers: [String: String],
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.TypeValue,
            auth: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Auth?,
            secret: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp.Secret?,
            staticIp: Bool?
        ) {
            self.encoding = encoding
            self.endpoint = endpoint
            self.headers = headers
            self.type = type
            self.auth = auth
            self.secret = secret
            self.staticIp = staticIp
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public var table: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Clickhouse.TypeValue

        public init(endpoint: String, table: String) {
            self.endpoint = endpoint
            self.table = table
            self.type = .clickhouse
        }

        private init(endpoint: String, table: String, type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Clickhouse.TypeValue) {
            self.endpoint = endpoint
            self.table = table
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3: Hashable, Sendable, JSON.Coded {
        public var compression: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Compression
        public var encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Encoding
        public var endpoint: String
        @Named("fileStructure")
        public let fileStructure: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.FileStructure
        public var region: String
        @Named("roleArn")
        public var roleArn: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.TypeValue
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("objectAcl")
        public var objectAcl: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ObjectAcl?
        @Named("serverSideEncryption")
        public var serverSideEncryption: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption?

        public init(
            compression: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Encoding,
            endpoint: String,
            region: String,
            roleArn: String,
            kmsKeyId: String? = nil,
            objectAcl: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ObjectAcl? = nil,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption? = nil
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.region = region
            self.roleArn = roleArn
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
            self.fileStructure = .hive
            self.type = .s3
        }

        private init(
            compression: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Compression,
            encoding: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.Encoding,
            endpoint: String,
            fileStructure: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.FileStructure,
            region: String,
            roleArn: String,
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.TypeValue,
            kmsKeyId: String?,
            objectAcl: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ObjectAcl?,
            serverSideEncryption: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3.ServerSideEncryption?
        ) {
            self.compression = compression
            self.encoding = encoding
            self.endpoint = endpoint
            self.fileStructure = fileStructure
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.kmsKeyId = kmsKeyId
            self.objectAcl = objectAcl
            self.serverSideEncryption = serverSideEncryption
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Internal: Hashable, Sendable, JSON.Coded {
        public let target: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.Target
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.TypeValue

        public init() {
            self.target = .vercelOtelTracesDb
            self.type = .`internal`
        }

        private init(
            target: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.Target,
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case headSampling = "head_sampling"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("self-served") {
                    return .selfServed(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(
            kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.Kind,
            defaultFor: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed.DefaultFor?
        ) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failing": .failing
            case "healthy": .healthy
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failing: "failing"
        case .healthy: "healthy"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats.Window {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failing
        case healthy
        case unknown
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        public var environments: [VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment.Environments]?

        public init(environments: [VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment.Environments]? = nil) {
            self.environments = environments
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        @Named("legacy_excludeCachedStaticAssetLogs")
        public var legacyExcludeCachedStaticAssetLogs: Bool?
        public var sources: [VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log.Sources]?

        public init(legacyExcludeCachedStaticAssetLogs: Bool? = nil, sources: [VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log.Sources]? = nil) {
            self.legacyExcludeCachedStaticAssetLogs = legacyExcludeCachedStaticAssetLogs
            self.sources = sources
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Odata.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Odata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case odata
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Kql.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Kql {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kql
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("odata") {
                    return .odata(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Odata.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("kql") { return .kql(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Kql.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("basic") {
                    return .basic(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .basic(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.coder.json(value)
                case .odata(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Odata.coder.json(value)
                case .kql(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Kql.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Basic: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.TypeValue
        public var deployment: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment?
        public var log: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log?
        public var project: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Project?

        public init(
            deployment: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment? = nil,
            log: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log? = nil,
            project: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Project? = nil
        ) {
            self.deployment = deployment
            self.log = log
            self.project = project
            self.type = .basic
        }

        private init(
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.TypeValue,
            deployment: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Deployment?,
            log: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Log?,
            project: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic.Project?
        ) {
            self.type = type
            self.deployment = deployment
            self.log = log
            self.project = project
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Odata: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Odata.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .odata
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Odata.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Kql: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Kql.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .kql
        }

        private init(text: String, type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Kql.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Version {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2 {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case basic(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Basic)
        indirect case odata(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Odata)
        indirect case kql(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter.Kql)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2 {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.Access {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.Access {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "drain": .drain
            case "integration": .integration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drain: "drain"
        case .integration: "integration"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some {
    public enum Access: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case some
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drain
        case integration
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["access"] == .string("some") {
                    return .some(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.coder.parse(json: json))
                }
                if json.isObject && json["access"] == .string("all") { return .all(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .all(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.coder.json(value)
                case .some(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct All: Hashable, Sendable, JSON.Coded {
        public let access: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.Access
        @Named("managedBy")
        public var managedBy: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy

        public init(managedBy: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy) {
            self.managedBy = managedBy
            self.access = .all
        }

        private init(
            access: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.Access,
            managedBy: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All.ManagedBy
        ) {
            self.access = access
            self.managedBy = managedBy
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Some: Hashable, Sendable, JSON.Coded {
        public let access: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.Access
        @Named("projectIds")
        public var projectIds: [String]
        @Named("managedBy")
        public var managedBy: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy

        public init(projectIds: [String], managedBy: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy) {
            self.projectIds = projectIds
            self.managedBy = managedBy
            self.access = .some
        }

        private init(
            access: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.Access,
            projectIds: [String],
            managedBy: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some.ManagedBy
        ) {
            self.access = access
            self.projectIds = projectIds
            self.managedBy = managedBy
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    public enum Delivery: Hashable, Sendable, JSON.Coded {
        indirect case http(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Http)
        indirect case otlphttp(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Otlphttp)
        indirect case clickhouse(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Clickhouse)
        indirect case s3(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.S3)
        indirect case `internal`(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery.Internal)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public let type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling.TypeValue
        public var env: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(rate: Double, env: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling.Env? = nil, requestPath: String? = nil) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.type = .headSampling
        }

        private init(
            rate: Double,
            type: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling.TypeValue,
            env: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling.Env?,
            requestPath: String?
        ) {
            self.rate = rate
            self.type = type
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schemas: Hashable, Sendable, JSON.Coded {
        public var aiGateway: JSON?
        public var analytics: JSON?
        public var auditLog: JSON?
        public var cdnRequest: JSON?
        public var connect: JSON?
        public var log: JSON?
        public var speedInsights: JSON?
        public var trace: JSON?

        public init(
            aiGateway: JSON? = nil,
            analytics: JSON? = nil,
            auditLog: JSON? = nil,
            cdnRequest: JSON? = nil,
            connect: JSON? = nil,
            log: JSON? = nil,
            speedInsights: JSON? = nil,
            trace: JSON? = nil
        ) {
            self.aiGateway = aiGateway
            self.analytics = analytics
            self.auditLog = auditLog
            self.cdnRequest = cdnRequest
            self.connect = connect
            self.log = log
            self.speedInsights = speedInsights
            self.trace = trace
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.SelfServed)
        indirect case integration(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryStats: Hashable, Sendable, JSON.Coded {
        public var attempts: Double
        public var failures: Double
        public var state: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats.State
        @Named("totalFailedDeliveries")
        public var totalFailedDeliveries: Double
        @Named("totalRetriedDeliveries")
        public var totalRetriedDeliveries: Double
        @Named("totalSuccessfulDeliveries")
        public var totalSuccessfulDeliveries: Double
        public let window: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats.Window

        public init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = ._24H
        }

        private init(
            attempts: Double,
            failures: Double,
            state: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats.State,
            totalFailedDeliveries: Double,
            totalRetriedDeliveries: Double,
            totalSuccessfulDeliveries: Double,
            window: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats.Window
        ) {
            self.attempts = attempts
            self.failures = failures
            self.state = state
            self.totalFailedDeliveries = totalFailedDeliveries
            self.totalRetriedDeliveries = totalRetriedDeliveries
            self.totalSuccessfulDeliveries = totalSuccessfulDeliveries
            self.window = window
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterV2: Hashable, Sendable, JSON.Coded {
        public var filter: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter
        public let version: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Version

        public init(filter: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter) {
            self.filter = filter
            self.version = .v2
        }

        private init(
            filter: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Filter,
            version: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2.Version
        ) {
            self.filter = filter
            self.version = version
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri {
    public enum ProjectAccess: Hashable, Sendable, JSON.Coded {
        indirect case all(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.All)
        indirect case some(VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess.Some)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Drains.Reply.Update {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["createdAt", "delivery", "id", "name", "ownerId", "schemas", "source", "updatedAt"]) {
                    do throws(JSON.Error) {
                        return .object(try VercelContracts5.V1.Drains.Reply.Update.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["createdAt", "delivery", "id", "name", "ownerId", "schemas", "source", "updatedAt"]) {
                    return .integrationConfigurationUri(try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts5.V1.Drains.Reply.Update.Object.coder.json(value)
                case .integrationConfigurationUri(let value): try VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Drains.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: VercelContracts5.V1.Drains.Reply.Update.Object.Schemas
        public var source: VercelContracts5.V1.Drains.Reply.Update.Object.Source
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts5.V1.Drains.Reply.Update.Object.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [VercelContracts5.V1.Drains.Reply.Update.Object.Sampling]?
        public var status: VercelContracts5.V1.Drains.Reply.Update.Object.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2?

        public init(
            createdAt: Double,
            delivery: VercelContracts5.V1.Drains.Reply.Update.Object.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: VercelContracts5.V1.Drains.Reply.Update.Object.Schemas,
            source: VercelContracts5.V1.Drains.Reply.Update.Object.Source,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts5.V1.Drains.Reply.Update.Object.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [VercelContracts5.V1.Drains.Reply.Update.Object.Sampling]? = nil,
            status: VercelContracts5.V1.Drains.Reply.Update.Object.Status? = nil,
            teamId: String? = nil,
            deliveryStats: VercelContracts5.V1.Drains.Reply.Update.Object.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: VercelContracts5.V1.Drains.Reply.Update.Object.FilterV2? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
        }
    }
}

extension VercelContracts5.V1.Drains.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationConfigurationUri: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Schemas
        public var source: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling]?
        public var status: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2?
        @Named("integrationConfigurationUri")
        public var integrationConfigurationUri: String?
        @Named("integrationIcon")
        public var integrationIcon: String?
        @Named("integrationWebsite")
        public var integrationWebsite: String?
        @Named("projectAccess")
        public var projectAccess: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess?

        public init(
            createdAt: Double,
            delivery: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Schemas,
            source: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Source,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Sampling]? = nil,
            status: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.Status? = nil,
            teamId: String? = nil,
            deliveryStats: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.FilterV2? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectAccess: VercelContracts5.V1.Drains.Reply.Update.IntegrationConfigurationUri.ProjectAccess? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
            self.integrationConfigurationUri = integrationConfigurationUri
            self.integrationIcon = integrationIcon
            self.integrationWebsite = integrationWebsite
            self.projectAccess = projectAccess
        }
    }
}
