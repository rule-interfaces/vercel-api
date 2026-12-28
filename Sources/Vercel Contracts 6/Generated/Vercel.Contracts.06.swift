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

extension VercelContracts6.V1.GlobalConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backups: Backups.Interface, Sendable {
        public protocol Interface {
            func get(
                edgeConfigId: String,
                edgeConfigBackupVersionId: String,
                _ query: VercelContracts6.V1.GlobalConfig.Backups.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Backups.Reply.Get
            func restore(
                edgeConfigId: String,
                edgeConfigBackupVersionId: String,
                _ query: VercelContracts6.V1.GlobalConfig.Backups.Request.RestoreQuery
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Backups.Reply.Restore
            func list(edgeConfigId: String, _ query: VercelContracts6.V1.GlobalConfig.Backups.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.GlobalConfig.Backups.Reply.List
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups: HTTP.Interface {}

extension VercelContracts6.V1.GlobalConfig.Backups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "backups"
        \.edgeConfigBackupVersionId
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Backups.Request.GetQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/global-config"
        \.edgeConfigId
        "backups"
        \.edgeConfigBackupVersionId
        "restore"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Backups.Request.RestoreQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "backups"
        HTTP.Query.form(VercelContracts6.V1.GlobalConfig.Backups.Request.ListQuery.self)
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups {
    public enum Request {}
}

extension VercelContracts6.V1.GlobalConfig.Backups.Request {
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

extension VercelContracts6.V1.GlobalConfig.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var next: String?
        public var limit: Double?
        public var metadata: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(next: String? = nil, limit: Double? = nil, metadata: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.next = next
            self.limit = limit
            self.metadata = metadata
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups {
    public enum Reply {}
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object)
        indirect case object2(VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2)
        case other(JSON)
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var digest: String
        @Named("previousDigest")
        public var previousDigest: String
        @Named("restoredFrom")
        public var restoredFrom: String
        public let status: VercelContracts6.V1.GlobalConfig.Backups.Reply.Restore.Status

        public init(digest: String, previousDigest: String, restoredFrom: String) {
            self.digest = digest
            self.previousDigest = previousDigest
            self.restoredFrom = restoredFrom
            self.status = .ok
        }

        private init(digest: String, previousDigest: String, restoredFrom: String, status: VercelContracts6.V1.GlobalConfig.Backups.Reply.Restore.Status) {
            self.digest = digest
            self.previousDigest = previousDigest
            self.restoredFrom = restoredFrom
            self.status = status
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var backups: [VercelContracts6.V1.GlobalConfig.Backups.Reply.List.Backups]
        public var pagination: VercelContracts6.V1.GlobalConfig.Backups.Reply.List.Pagination

        public init(backups: [VercelContracts6.V1.GlobalConfig.Backups.Reply.List.Backups], pagination: VercelContracts6.V1.GlobalConfig.Backups.Reply.List.Pagination) {
            self.backups = backups
            self.pagination = pagination
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.Backup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var description: String?
        public var value: Vercel.GlobalConfigItemValue?

        public init(createdAt: Double, updatedAt: Double, description: String? = nil, value: Vercel.GlobalConfigItemValue? = nil) {
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.value = value
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backup: Hashable, Sendable, JSON.Coded {
        public var digest: String
        public var items: [String: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.Backup.Items]
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double

        public init(digest: String, items: [String: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.Backup.Items], slug: String, updatedAt: Double) {
            self.digest = digest
            self.items = items
            self.slug = slug
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("itemsBytes")
        public var itemsBytes: Double?
        @Named("itemsCount")
        public var itemsCount: Double?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("updatedBy")
        public var updatedBy: String?

        public init(itemsBytes: Double? = nil, itemsCount: Double? = nil, updatedAt: String? = nil, updatedBy: String? = nil) {
            self.itemsBytes = itemsBytes
            self.itemsCount = itemsCount
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(email: String, id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.email = email
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.Backup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        public var description: String?
        public var value: Vercel.GlobalConfigItemValue?

        public init(createdAt: Double, updatedAt: Double, description: String? = nil, value: Vercel.GlobalConfigItemValue? = nil) {
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.value = value
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backup: Hashable, Sendable, JSON.Coded {
        public var digest: String
        public var items: [String: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.Backup.Items]
        public var slug: String
        @Named("updatedAt")
        public var updatedAt: Double

        public init(digest: String, items: [String: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.Backup.Items], slug: String, updatedAt: Double) {
            self.digest = digest
            self.items = items
            self.slug = slug
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("itemsBytes")
        public var itemsBytes: Double?
        @Named("itemsCount")
        public var itemsCount: Double?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("updatedBy")
        public var updatedBy: String?

        public init(itemsBytes: Double? = nil, itemsCount: Double? = nil, updatedAt: String? = nil, updatedBy: String? = nil) {
            self.itemsBytes = itemsBytes
            self.itemsCount = itemsCount
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var username: String
        public var avatar: String?
        public var name: String?

        public init(email: String, id: String, username: String, avatar: String? = nil, name: String? = nil) {
            self.email = email
            self.id = id
            self.username = username
            self.avatar = avatar
            self.name = name
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["backup", "id", "lastModified", "metadata", "user"]) {
                    return .object2(try VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["backup", "id", "lastModified", "metadata"]) {
                    return .object(try VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.coder.json(value)
                case .object2(let value): try VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var backup: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.Backup
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        public var metadata: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.Metadata
        public var user: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.User?

        public init(
            backup: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.Backup,
            id: String,
            lastModified: Double,
            metadata: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.Metadata,
            user: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object.User? = nil
        ) {
            self.backup = backup
            self.id = id
            self.lastModified = lastModified
            self.metadata = metadata
            self.user = user
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var backup: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.Backup
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        public var metadata: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.Metadata
        public var user: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.User

        public init(
            backup: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.Backup,
            id: String,
            lastModified: Double,
            metadata: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.Metadata,
            user: VercelContracts6.V1.GlobalConfig.Backups.Reply.Get.Object2.User
        ) {
            self.backup = backup
            self.id = id
            self.lastModified = lastModified
            self.metadata = metadata
            self.user = user
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Restore.Status {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.Restore {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.List.Backups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        @Named("itemsBytes")
        public var itemsBytes: Double?
        @Named("itemsCount")
        public var itemsCount: Double?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("updatedBy")
        public var updatedBy: String?

        public init(itemsBytes: Double? = nil, itemsCount: Double? = nil, updatedAt: String? = nil, updatedBy: String? = nil) {
            self.itemsBytes = itemsBytes
            self.itemsCount = itemsCount
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backups: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        public var metadata: VercelContracts6.V1.GlobalConfig.Backups.Reply.List.Backups.Metadata?

        public init(id: String, lastModified: Double, metadata: VercelContracts6.V1.GlobalConfig.Backups.Reply.List.Backups.Metadata? = nil) {
            self.id = id
            self.lastModified = lastModified
            self.metadata = metadata
        }
    }
}

extension VercelContracts6.V1.GlobalConfig.Backups.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("hasNext")
        public var hasNext: Bool
        public var next: String?

        public init(hasNext: Bool, next: String? = nil) {
            self.hasNext = hasNext
            self.next = next
        }
    }
}
