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
public import Vercel_Types_2

extension VercelContracts10.V10.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            func get(idOrName: String, _ query: VercelContracts10.V10.Projects.Env.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts10.V10.Projects.Env.Reply.Get
            func create(
                idOrName: String,
                _ query: VercelContracts10.V10.Projects.Env.Request.CreateQuery,
                _ request: VercelContracts10.V10.Projects.Env.Request.CreateBody
            ) async throws(Vercel.Failure) -> VercelContracts10.V10.Projects.Env.Reply.Create
        }
    }
}

extension VercelContracts10.V10.Projects.Env: HTTP.Interface {}

extension VercelContracts10.V10.Projects.Env.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v10/projects"
        \.idOrName
        "env"
        HTTP.Query.form(VercelContracts10.V10.Projects.Env.Request.GetQuery.self)
    }
}

extension VercelContracts10.V10.Projects.Env.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v10/projects"
        \.idOrName
        "env"
        HTTP.Query.form(VercelContracts10.V10.Projects.Env.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts10.V10.Projects.Env.Request.CreateBody.self)
    }
}

extension VercelContracts10.V10.Projects.Env {
    public enum Request {}
}

extension VercelContracts10.V10.Projects.Env.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("gitBranch")
        public var gitBranch: String?
        public var decrypt: VercelContracts10.V10.Projects.Env.Request.GetQuery.Decrypt?
        public var source: String?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("customEnvironmentSlug")
        public var customEnvironmentSlug: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            gitBranch: String? = nil,
            decrypt: VercelContracts10.V10.Projects.Env.Request.GetQuery.Decrypt? = nil,
            source: String? = nil,
            customEnvironmentId: String? = nil,
            customEnvironmentSlug: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.gitBranch = gitBranch
            self.decrypt = decrypt
            self.source = source
            self.customEnvironmentId = customEnvironmentId
            self.customEnvironmentSlug = customEnvironmentSlug
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var upsert: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(upsert: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.upsert = upsert
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts10.V10.Projects.Env.Request.CreateBody.Object)
        indirect case list([VercelContracts10.V10.Projects.Env.Request.CreateBody.List])
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env {
    public enum Reply {}
}

extension VercelContracts10.V10.Projects.Env.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Get.List])
        indirect case pagination(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination)
        indirect case hiddenProductionEnvCount(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var failed: [VercelContracts10.V10.Projects.Env.Reply.Create.Failed]
        public var created: VercelContracts10.V10.Projects.Env.Reply.Create.Created?

        public init(failed: [VercelContracts10.V10.Projects.Env.Reply.Create.Failed], created: VercelContracts10.V10.Projects.Env.Reply.Create.Created? = nil) {
            self.failed = failed
            self.created = created
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request.GetQuery.Decrypt {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Request.GetQuery {
    public enum Decrypt: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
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
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.SecurityIssues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flags-secret-needs-split": .flagsSecretNeedsSplit
            case "readable-secret": .readableSecret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flagsSecretNeedsSplit: "flags-secret-needs-split"
        case .readableSecret: "readable-secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.List {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.Choice {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.TypeValue {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.List.Visibility {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.List {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List {
    public enum SecurityIssues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flagsSecretNeedsSplit
        case readableSecret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.List])
        indirect case choice(VercelContracts10.V10.Projects.Env.Reply.Get.List.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.List {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") {
                    return .redisUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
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
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.SecurityIssues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flags-secret-needs-split": .flagsSecretNeedsSplit
            case "readable-secret": .readableSecret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flagsSecretNeedsSplit: "flags-secret-needs-split"
        case .readableSecret: "readable-secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.List {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.Choice {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.TypeValue {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Visibility {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs {
    public enum SecurityIssues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flagsSecretNeedsSplit
        case readableSecret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.List])
        indirect case choice(VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.Pagination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Envs: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("securityIssues")
        public var securityIssues: [VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.SecurityIssues]
        public var type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint?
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
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var system: Bool?
        public var target: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Visibility?

        public init(
            key: String,
            securityIssues: [VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.SecurityIssues],
            type: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            sunsetSecretId: String? = nil,
            system: Bool? = nil,
            target: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs.Visibility? = nil
        ) {
            self.key = key
            self.securityIssues = securityIssues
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
            self.sunsetSecretId = sunsetSecretId
            self.system = system
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") {
                    return .redisUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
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
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.SecurityIssues {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flags-secret-needs-split": .flagsSecretNeedsSplit
            case "readable-secret": .readableSecret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flagsSecretNeedsSplit: "flags-secret-needs-split"
        case .readableSecret: "readable-secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.List {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.Choice {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.TypeValue {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Visibility {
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

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs {
    public enum SecurityIssues: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flagsSecretNeedsSplit
        case readableSecret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.List])
        indirect case choice(VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Envs: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("securityIssues")
        public var securityIssues: [VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.SecurityIssues]
        public var type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint?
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
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var system: Bool?
        public var target: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Visibility?

        public init(
            key: String,
            securityIssues: [VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.SecurityIssues],
            type: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            sunsetSecretId: String? = nil,
            system: Bool? = nil,
            target: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs.Visibility? = nil
        ) {
            self.key = key
            self.securityIssues = securityIssues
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
            self.sunsetSecretId = sunsetSecretId
            self.system = system
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["envs", "pagination"]) { return .pagination(try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["envs", "hiddenProductionEnvCount"]) {
                    return .hiddenProductionEnvCount(try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Get.List.coder).json(value)
                case .pagination(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.coder.json(value)
                case .hiddenProductionEnvCount(let value): try VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("securityIssues")
        public var securityIssues: [VercelContracts10.V10.Projects.Env.Reply.Get.List.SecurityIssues]
        public var type: VercelContracts10.V10.Projects.Env.Reply.Get.List.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint?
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
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var system: Bool?
        public var target: VercelContracts10.V10.Projects.Env.Reply.Get.List.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V10.Projects.Env.Reply.Get.List.Visibility?

        public init(
            key: String,
            securityIssues: [VercelContracts10.V10.Projects.Env.Reply.Get.List.SecurityIssues],
            type: VercelContracts10.V10.Projects.Env.Reply.Get.List.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V10.Projects.Env.Reply.Get.List.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            sunsetSecretId: String? = nil,
            system: Bool? = nil,
            target: VercelContracts10.V10.Projects.Env.Reply.Get.List.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V10.Projects.Env.Reply.Get.List.Visibility? = nil
        ) {
            self.key = key
            self.securityIssues = securityIssues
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
            self.sunsetSecretId = sunsetSecretId
            self.system = system
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var envs: [VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs]
        public var pagination: Vercel.Pagination

        public init(envs: [VercelContracts10.V10.Projects.Env.Reply.Get.Pagination.Envs], pagination: Vercel.Pagination) {
            self.envs = envs
            self.pagination = pagination
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HiddenProductionEnvCount: Hashable, Sendable, JSON.Coded {
        public var envs: [VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs]
        @Named("hiddenProductionEnvCount")
        public var hiddenProductionEnvCount: Double

        public init(envs: [VercelContracts10.V10.Projects.Env.Reply.Get.HiddenProductionEnvCount.Envs], hiddenProductionEnvCount: Double) {
            self.envs = envs
            self.hiddenProductionEnvCount = hiddenProductionEnvCount
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "encrypted": .encrypted
            case "plain": .plain
            case "sensitive": .sensitive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .sensitive: "sensitive"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.Object {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.List.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "encrypted": .encrypted
            case "plain": .plain
            case "sensitive": .sensitive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .sensitive: "sensitive"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.List.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody.List {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["key", "value", "type"]) { return .object(try VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Request.CreateBody.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Request.CreateBody.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        public var type: VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.TypeValue
        public var target: [VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.Target]?
        @Named("gitBranch")
        public var gitBranch: String?
        public var comment: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?

        public init(
            key: String,
            value: String,
            type: VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.TypeValue,
            target: [VercelContracts10.V10.Projects.Env.Request.CreateBody.Object.Target]? = nil,
            gitBranch: String? = nil,
            comment: String? = nil,
            customEnvironmentIds: [String]? = nil
        ) {
            self.key = key
            self.value = value
            self.type = type
            self.target = target
            self.gitBranch = gitBranch
            self.comment = comment
            self.customEnvironmentIds = customEnvironmentIds
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        public var type: VercelContracts10.V10.Projects.Env.Request.CreateBody.List.TypeValue
        public var target: [VercelContracts10.V10.Projects.Env.Request.CreateBody.List.Target]?
        @Named("gitBranch")
        public var gitBranch: String?
        public var comment: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?

        public init(
            key: String,
            value: String,
            type: VercelContracts10.V10.Projects.Env.Request.CreateBody.List.TypeValue,
            target: [VercelContracts10.V10.Projects.Env.Request.CreateBody.List.Target]? = nil,
            gitBranch: String? = nil,
            comment: String? = nil,
            customEnvironmentIds: [String]? = nil
        ) {
            self.key = key
            self.value = value
            self.type = type
            self.target = target
            self.gitBranch = gitBranch
            self.comment = comment
            self.customEnvironmentIds = customEnvironmentIds
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") {
                    return .redisUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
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
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.List {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.TypeValue {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Visibility {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.List])
        indirect case choice(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") {
                    return .redisUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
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
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.List {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.Choice {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.TypeValue {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Visibility {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.List])
        indirect case choice(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created.List {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["key", "type", "value"]) { return .object(try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint?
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
        public var internalContentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Visibility?
        @Named("vsmValue")
        public var vsmValue: String?
        public var system: Bool?

        public init(
            key: String,
            type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object.Visibility? = nil,
            vsmValue: String? = nil,
            system: Bool? = nil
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
            self.vsmValue = vsmValue
            self.system = system
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Created {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint?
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
        public var internalContentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Visibility?
        @Named("vsmValue")
        public var vsmValue: String?
        public var system: Bool?

        public init(
            key: String,
            type: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V10.Projects.Env.Reply.Create.Created.List.Visibility? = nil,
            vsmValue: String? = nil,
            system: Bool? = nil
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
            self.vsmValue = vsmValue
            self.system = system
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.List {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.Choice {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value.List {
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

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.List])
        indirect case choice(VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value.List])
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create.Failed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var action: String?
        @Named("envVarId")
        public var envVarId: String?
        @Named("envVarKey")
        public var envVarKey: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var key: String?
        public var link: String?
        public var project: String?
        public var target: VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target?
        public var value: VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value?

        public init(
            code: String,
            message: String,
            action: String? = nil,
            envVarId: String? = nil,
            envVarKey: String? = nil,
            gitBranch: String? = nil,
            key: String? = nil,
            link: String? = nil,
            project: String? = nil,
            target: VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Target? = nil,
            value: VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error.Value? = nil
        ) {
            self.code = code
            self.message = message
            self.action = action
            self.envVarId = envVarId
            self.envVarKey = envVarKey
            self.gitBranch = gitBranch
            self.key = key
            self.link = link
            self.project = project
            self.target = target
            self.value = value
        }
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create {
    public enum Created: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts10.V10.Projects.Env.Reply.Create.Created.Object)
        indirect case list([VercelContracts10.V10.Projects.Env.Reply.Create.Created.List])
        case other(JSON)
    }
}

extension VercelContracts10.V10.Projects.Env.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Failed: Hashable, Sendable, JSON.Coded {
        public var error: VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error

        public init(error: VercelContracts10.V10.Projects.Env.Reply.Create.Failed.Error) {
            self.error = error
        }
    }
}
