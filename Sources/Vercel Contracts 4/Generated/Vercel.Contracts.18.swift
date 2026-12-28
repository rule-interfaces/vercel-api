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

extension VercelContracts4.V1.BulkRedirects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts4.V1.BulkRedirects.Restore.Request.CreateQuery,
                _ request: VercelContracts4.V1.BulkRedirects.Restore.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Restore.Reply.Create
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Restore: HTTP.Interface {}

extension VercelContracts4.V1.BulkRedirects.Restore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/bulk-redirects/restore"
        HTTP.Query.form(VercelContracts4.V1.BulkRedirects.Restore.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.BulkRedirects.Restore.Request.Create.self)
    }
}

extension VercelContracts4.V1.BulkRedirects.Restore {
    public enum Request {}
}

extension VercelContracts4.V1.BulkRedirects.Restore.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Restore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var redirects: [String]
        public var name: String?

        public init(redirects: [String], name: String? = nil) {
            self.redirects = redirects
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Restore {
    public enum Reply {}
}

extension VercelContracts4.V1.BulkRedirects.Restore.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("failedToRestore")
        public var failedToRestore: [String]
        public var restored: [String]
        public var version: VercelContracts4.V1.BulkRedirects.Restore.Reply.Create.Version

        public init(failedToRestore: [String], restored: [String], version: VercelContracts4.V1.BulkRedirects.Restore.Reply.Create.Version) {
            self.failedToRestore = failedToRestore
            self.restored = restored
            self.version = version
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Restore.Reply.Create.Version {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?

        public init(id: String, type: String, name: String? = nil) {
            self.id = id
            self.type = type
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Restore.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Restore.Reply.Create.Version.Creator?
        @Named("isLive")
        public var isLive: Bool?
        @Named("isStaging")
        public var isStaging: Bool?
        public var name: String?
        @Named("redirectCount")
        public var redirectCount: Double?

        public init(
            createdBy: String,
            id: String,
            key: String,
            lastModified: Double,
            alias: String? = nil,
            creator: VercelContracts4.V1.BulkRedirects.Restore.Reply.Create.Version.Creator? = nil,
            isLive: Bool? = nil,
            isStaging: Bool? = nil,
            name: String? = nil,
            redirectCount: Double? = nil
        ) {
            self.createdBy = createdBy
            self.id = id
            self.key = key
            self.lastModified = lastModified
            self.alias = alias
            self.creator = creator
            self.isLive = isLive
            self.isStaging = isStaging
            self.name = name
            self.redirectCount = redirectCount
        }
    }
}
