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
public import Vercel_Types_3

extension VercelContracts3.V1.GlobalConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backups: Backups.Interface, Sendable {
        public protocol Interface {
            func get(
                edgeConfigId: String,
                edgeConfigBackupVersionId: String,
                _ query: VercelContracts3.V1.GlobalConfig.Backups.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.GlobalConfig.Backups.Reply.Get
            func restore(
                edgeConfigId: String,
                edgeConfigBackupVersionId: String,
                _ query: VercelContracts3.V1.GlobalConfig.Backups.Request.RestoreQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.GlobalConfig.Backups.Reply.Restore
            func list(edgeConfigId: String, _ query: VercelContracts3.V1.GlobalConfig.Backups.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts3.V1.GlobalConfig.Backups.Reply.List
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups: HTTP.Interface {}

extension VercelContracts3.V1.GlobalConfig.Backups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "backups"
        \.edgeConfigBackupVersionId
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Backups.Request.GetQuery.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/global-config"
        \.edgeConfigId
        "backups"
        \.edgeConfigBackupVersionId
        "restore"
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Backups.Request.RestoreQuery.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/global-config"
        \.edgeConfigId
        "backups"
        HTTP.Query.form(VercelContracts3.V1.GlobalConfig.Backups.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups {
    public enum Request {}
}

extension VercelContracts3.V1.GlobalConfig.Backups.Request {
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

extension VercelContracts3.V1.GlobalConfig.Backups.Request {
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

extension VercelContracts3.V1.GlobalConfig.Backups.Request {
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

extension VercelContracts3.V1.GlobalConfig.Backups {
    public enum Reply {}
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts3.V1.GlobalConfig.Backups.Reply.Get.Object)
        indirect case object2(VercelContracts3.V1.GlobalConfig.Backups.Reply.Get.Object2)
        case other(JSON)
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restore: Hashable, Sendable, JSON.Coded {
        public var digest: String
        @Named("previousDigest")
        public var previousDigest: String
        @Named("restoredFrom")
        public var restoredFrom: String
        public let status: VercelContracts3.V1.GlobalConfig.Backups.Reply.Restore.Status

        public init(digest: String, previousDigest: String, restoredFrom: String) {
            self.digest = digest
            self.previousDigest = previousDigest
            self.restoredFrom = restoredFrom
            self.status = .ok
        }

        private init(digest: String, previousDigest: String, restoredFrom: String, status: VercelContracts3.V1.GlobalConfig.Backups.Reply.Restore.Status) {
            self.digest = digest
            self.previousDigest = previousDigest
            self.restoredFrom = restoredFrom
            self.status = status
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var backups: [VercelContracts3.V1.GlobalConfig.Backups.Reply.List.Backups]
        public var pagination: VercelContracts3.V1.GlobalConfig.Backups.Reply.List.Pagination

        public init(backups: [VercelContracts3.V1.GlobalConfig.Backups.Reply.List.Backups], pagination: VercelContracts3.V1.GlobalConfig.Backups.Reply.List.Pagination) {
            self.backups = backups
            self.pagination = pagination
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["backup", "id", "lastModified", "metadata", "user"]) {
                    return .object2(try VercelContracts3.V1.GlobalConfig.Backups.Reply.Get.Object2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["backup", "id", "lastModified", "metadata"]) {
                    return .object(try VercelContracts3.V1.GlobalConfig.Backups.Reply.Get.Object.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts3.V1.GlobalConfig.Backups.Reply.Get.Object.coder.json(value)
                case .object2(let value): try VercelContracts3.V1.GlobalConfig.Backups.Reply.Get.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var backup: Vercel.Backup
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        public var metadata: Vercel.Metadata2
        public var user: Vercel.User2?

        public init(backup: Vercel.Backup, id: String, lastModified: Double, metadata: Vercel.Metadata2, user: Vercel.User2? = nil) {
            self.backup = backup
            self.id = id
            self.lastModified = lastModified
            self.metadata = metadata
            self.user = user
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var backup: Vercel.Backup
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        public var metadata: Vercel.Metadata2
        public var user: Vercel.User2

        public init(backup: Vercel.Backup, id: String, lastModified: Double, metadata: Vercel.Metadata2, user: Vercel.User2) {
            self.backup = backup
            self.id = id
            self.lastModified = lastModified
            self.metadata = metadata
            self.user = user
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply.Restore.Status {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply.Restore {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backups: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("lastModified")
        public var lastModified: Double
        public var metadata: Vercel.Metadata2?

        public init(id: String, lastModified: Double, metadata: Vercel.Metadata2? = nil) {
            self.id = id
            self.lastModified = lastModified
            self.metadata = metadata
        }
    }
}

extension VercelContracts3.V1.GlobalConfig.Backups.Reply.List {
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
