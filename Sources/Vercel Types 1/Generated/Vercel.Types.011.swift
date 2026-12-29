import Coder_Macros
public import JSON
public import JSON_Macros

extension Vercel {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(Vercel.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(Vercel.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(Vercel.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(Vercel.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(Vercel.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(Vercel.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(Vercel.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(Vercel.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(Vercel.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(Vercel.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(Vercel.ContentHint.PostgresUser)
        indirect case postgresHost(Vercel.ContentHint.PostgresHost)
        indirect case postgresPassword(Vercel.ContentHint.PostgresPassword)
        indirect case postgresDatabase(Vercel.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(Vercel.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(Vercel.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(Vercel.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension Vercel.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension Vercel.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension Vercel.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension Vercel.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension Vercel.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension Vercel.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension Vercel.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension Vercel.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension Vercel.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension Vercel.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension Vercel.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension Vercel.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension Vercel.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension Vercel.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension Vercel.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension Vercel.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension Vercel.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension Vercel.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") { return .integrationStoreSecret(try Vercel.ContentHint.IntegrationStoreSecret.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try Vercel.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") { return .redisRestApiUrl(try Vercel.ContentHint.RedisRestApiUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-token") { return .redisRestApiToken(try Vercel.ContentHint.RedisRestApiToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try Vercel.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") { return .blobReadWriteToken(try Vercel.ContentHint.BlobReadWriteToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("blob-store-id") { return .blobStoreId(try Vercel.ContentHint.BlobStoreId.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") { return .blobWebhookPublicKey(try Vercel.ContentHint.BlobWebhookPublicKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-url") { return .postgresUrl(try Vercel.ContentHint.PostgresUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") { return .postgresUrlNonPooling(try Vercel.ContentHint.PostgresUrlNonPooling.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-prisma-url") { return .postgresPrismaUrl(try Vercel.ContentHint.PostgresPrismaUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-user") { return .postgresUser(try Vercel.ContentHint.PostgresUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-host") { return .postgresHost(try Vercel.ContentHint.PostgresHost.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-password") { return .postgresPassword(try Vercel.ContentHint.PostgresPassword.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-database") { return .postgresDatabase(try Vercel.ContentHint.PostgresDatabase.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") { return .postgresUrlNoSsl(try Vercel.ContentHint.PostgresUrlNoSsl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("flags-connection-string") { return .flagsConnectionString(try Vercel.ContentHint.FlagsConnectionString.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try Vercel.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try Vercel.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try Vercel.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try Vercel.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try Vercel.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try Vercel.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try Vercel.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try Vercel.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try Vercel.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try Vercel.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try Vercel.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try Vercel.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try Vercel.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try Vercel.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try Vercel.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try Vercel.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try Vercel.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: Vercel.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: Vercel.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: Vercel.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: Vercel.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: Vercel.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: Vercel.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: Vercel.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: Vercel.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: Vercel.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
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
        public let type: Vercel.ContentHint.IntegrationStoreSecret.TypeValue

        public init(integrationConfigurationId: String, integrationId: String, integrationProductId: String, storeId: String) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = .integrationStoreSecret
        }

        private init(integrationConfigurationId: String, integrationId: String, integrationProductId: String, storeId: String, type: Vercel.ContentHint.IntegrationStoreSecret.TypeValue) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension Vercel.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: Vercel.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: Vercel.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}
