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

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            func get(idOrName: String, id: String, _ query: VercelContracts1.V1.Projects.Env.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Env.Reply.Get
            func delete(
                idOrName: String,
                _ query: VercelContracts1.V1.Projects.Env.Request.DeleteQuery,
                _ request: VercelContracts1.V1.Projects.Env.Request.Delete
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Env.Reply.Delete
        }
    }
}

extension VercelContracts1.V1.Projects.Env: HTTP.Interface {}

extension VercelContracts1.V1.Projects.Env.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "env"
        \.id
        HTTP.Query.form(VercelContracts1.V1.Projects.Env.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Projects.Env.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.idOrName
        "env"
        HTTP.Query.form(VercelContracts1.V1.Projects.Env.Request.DeleteQuery.self)
        HTTP.Body.json(VercelContracts1.V1.Projects.Env.Request.Delete.self)
    }
}

extension VercelContracts1.V1.Projects.Env {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.Env.Request {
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

extension VercelContracts1.V1.Projects.Env.Request {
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

extension VercelContracts1.V1.Projects.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension VercelContracts1.V1.Projects.Env {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.Env.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts1.V1.Projects.Env.Reply.Get.Object)
        indirect case object2(VercelContracts1.V1.Projects.Env.Reply.Get.Object2)
        indirect case internalContentHint(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var deleted: Double
        public var ids: [String]

        public init(deleted: Double, ids: [String]) {
            self.deleted = deleted
            self.ids = ids
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationStoreSecret: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        @Named("integrationProductId")
        public var integrationProductId: String
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.IntegrationStoreSecret.TypeValue

        public init(integrationConfigurationId: String, integrationId: String, integrationProductId: String, storeId: String) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = .integrationStoreSecret
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            integrationProductId: String,
            storeId: String,
            type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "secret": .secret
            case "sensitive": .sensitive
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .secret: "secret"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "config": .config
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .config: "config"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.List])
        indirect case choice(VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationStoreSecret: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        @Named("integrationProductId")
        public var integrationProductId: String
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.IntegrationStoreSecret.TypeValue

        public init(integrationConfigurationId: String, integrationId: String, integrationProductId: String, storeId: String) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = .integrationStoreSecret
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            integrationProductId: String,
            storeId: String,
            type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "secret": .secret
            case "sensitive": .sensitive
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .secret: "secret"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "config": .config
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .config: "config"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2 {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2 {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.List])
        indirect case choice(VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.Object2 {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") {
                    return .redisUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationStoreSecret: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        @Named("integrationProductId")
        public var integrationProductId: String
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.IntegrationStoreSecret.TypeValue

        public init(integrationConfigurationId: String, integrationId: String, integrationProductId: String, storeId: String) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = .integrationStoreSecret
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            integrationProductId: String,
            storeId: String,
            type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.InternalContentHintValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.InternalContentHintValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "secret": .secret
            case "sensitive": .sensitive
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .secret: "secret"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "config": .config
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .config: "config"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHintValue: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.InternalContentHintValue.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.InternalContentHintValue.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.List])
        indirect case choice(VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["decrypted", "key", "type", "value"]) { return .object2(try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["decrypted", "key", "type"]) { return .object(try VercelContracts1.V1.Projects.Env.Reply.Get.Object.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type", "value"]) {
                    return .internalContentHint(try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object.coder.json(value)
                case .object2(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.Object2.coder.json(value)
                case .internalContentHint(let value): try VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var decrypted: Bool
        public var key: String
        public var type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.TypeValue
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts1.V1.Projects.Env.Reply.Get.Object.Visibility?

        public init(
            decrypted: Bool,
            key: String,
            type: VercelContracts1.V1.Projects.Env.Reply.Get.Object.TypeValue,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts1.V1.Projects.Env.Reply.Get.Object.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts1.V1.Projects.Env.Reply.Get.Object.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts1.V1.Projects.Env.Reply.Get.Object.Visibility? = nil
        ) {
            self.decrypted = decrypted
            self.key = key
            self.type = type
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var decrypted: Bool
        public var key: String
        public var type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Visibility?

        public init(
            decrypted: Bool,
            key: String,
            type: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts1.V1.Projects.Env.Reply.Get.Object2.Visibility? = nil
        ) {
            self.decrypted = decrypted
            self.key = key
            self.type = type
            self.value = value
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension VercelContracts1.V1.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("internalContentHint")
        public var internalContentHint: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.InternalContentHintValue?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Visibility?

        public init(
            key: String,
            type: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.InternalContentHintValue? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts1.V1.Projects.Env.Reply.Get.InternalContentHint.Visibility? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.internalContentHint = internalContentHint
            self.legacyValue = legacyValue
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}
