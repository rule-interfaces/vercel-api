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

extension VercelContracts10.V9.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                id: String,
                _ query: VercelContracts10.V9.Projects.Env.Request.UpdateQuery,
                _ request: VercelContracts10.V9.Projects.Env.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Env.Reply.Update?
            func delete(idOrName: String, id: String, _ query: VercelContracts10.V9.Projects.Env.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts10.V9.Projects.Env.Reply.Delete
        }
    }
}

extension VercelContracts10.V9.Projects.Env: HTTP.Interface {}

extension VercelContracts10.V9.Projects.Env.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v9/projects"
        \.idOrName
        "env"
        \.id
        HTTP.Query.form(VercelContracts10.V9.Projects.Env.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts10.V9.Projects.Env.Request.Update.self)
    }
}

extension VercelContracts10.V9.Projects.Env.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v9/projects"
        \.idOrName
        "env"
        \.id
        HTTP.Query.form(VercelContracts10.V9.Projects.Env.Request.DeleteQuery.self)
    }
}

extension VercelContracts10.V9.Projects.Env {
    public enum Request {}
}

extension VercelContracts10.V9.Projects.Env.Request {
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

extension VercelContracts10.V9.Projects.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var target: [VercelContracts10.V9.Projects.Env.Request.Update.Target]?
        @Named("gitBranch")
        public var gitBranch: String?
        public var type: VercelContracts10.V9.Projects.Env.Request.Update.TypeValue?
        public var value: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var comment: String?

        public init(
            key: String? = nil,
            target: [VercelContracts10.V9.Projects.Env.Request.Update.Target]? = nil,
            gitBranch: String? = nil,
            type: VercelContracts10.V9.Projects.Env.Request.Update.TypeValue? = nil,
            value: String? = nil,
            customEnvironmentIds: [String]? = nil,
            comment: String? = nil
        ) {
            self.key = key
            self.target = target
            self.gitBranch = gitBranch
            self.type = type
            self.value = value
            self.customEnvironmentIds = customEnvironmentIds
            self.comment = comment
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(customEnvironmentId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.customEnvironmentId = customEnvironmentId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts10.V9.Projects.Env {
    public enum Reply {}
}

extension VercelContracts10.V9.Projects.Env.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts10.V9.Projects.Env.Reply.Update.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint?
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
        public var internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Update.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts10.V9.Projects.Env.Reply.Update.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V9.Projects.Env.Reply.Update.Visibility?

        public init(
            key: String,
            type: VercelContracts10.V9.Projects.Env.Reply.Update.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Update.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts10.V9.Projects.Env.Reply.Update.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V9.Projects.Env.Reply.Update.Visibility? = nil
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

extension VercelContracts10.V9.Projects.Env.Reply {
    public enum Delete: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V9.Projects.Env.Reply.Delete.List])
        indirect case system(VercelContracts10.V9.Projects.Env.Reply.Delete.System)
        indirect case object(VercelContracts10.V9.Projects.Env.Reply.Delete.Object)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Request.Update.Target {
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

extension VercelContracts10.V9.Projects.Env.Request.Update.TypeValue {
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

extension VercelContracts10.V9.Projects.Env.Request.Update {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case development
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case encrypted
        case plain
        case sensitive
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") { return .postgresUrl(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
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
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.Target.List {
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

extension VercelContracts10.V9.Projects.Env.Reply.Update.Target.Choice {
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

extension VercelContracts10.V9.Projects.Env.Reply.Update.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V9.Projects.Env.Reply.Update.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Update.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Update.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V9.Projects.Env.Reply.Update.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update.TypeValue {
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

extension VercelContracts10.V9.Projects.Env.Reply.Update.Visibility {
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

extension VercelContracts10.V9.Projects.Env.Reply.Update {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V9.Projects.Env.Reply.Update.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Update.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts10.V9.Projects.Env.Reply.Update.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V9.Projects.Env.Reply.Update.Target.List])
        indirect case choice(VercelContracts10.V9.Projects.Env.Reply.Update.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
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
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.List {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.Choice {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.TypeValue {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List.Visibility {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.List])
        indirect case choice(VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.List {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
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
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.List {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.Choice {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.TypeValue {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System.Visibility {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.List])
        indirect case choice(VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.System {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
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
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.List {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.Choice {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.TypeValue {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Visibility {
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.List])
        indirect case choice(VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete.Object {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["key", "system", "type", "value"]) { return .system(try VercelContracts10.V9.Projects.Env.Reply.Delete.System.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["key", "type", "value"]) { return .object(try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V9.Projects.Env.Reply.Delete.List.coder).json(value)
                case .system(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.System.coder.json(value)
                case .object(let value): try VercelContracts10.V9.Projects.Env.Reply.Delete.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Env.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint?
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
        public var internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.List.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V9.Projects.Env.Reply.Delete.List.Visibility?

        public init(
            key: String,
            type: VercelContracts10.V9.Projects.Env.Reply.Delete.List.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.List.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.List.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts10.V9.Projects.Env.Reply.Delete.List.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V9.Projects.Env.Reply.Delete.List.Visibility? = nil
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var system: Bool
        public var type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint?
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
        public var internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.System.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V9.Projects.Env.Reply.Delete.System.Visibility?

        public init(
            key: String,
            system: Bool,
            type: VercelContracts10.V9.Projects.Env.Reply.Delete.System.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.System.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.System.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts10.V9.Projects.Env.Reply.Delete.System.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V9.Projects.Env.Reply.Delete.System.Visibility? = nil
        ) {
            self.key = key
            self.system = system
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

extension VercelContracts10.V9.Projects.Env.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint?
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
        public var internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Visibility?

        public init(
            key: String,
            type: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts10.V9.Projects.Env.Reply.Delete.Object.Visibility? = nil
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
