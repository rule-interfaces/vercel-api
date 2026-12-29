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
public import Vercel_Types_2
public import Vercel_Types_3

extension VercelContracts3.V1.Drives {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func fork(
                name: String,
                snapshotName: String,
                _ query: VercelContracts3.V1.Drives.Snapshots.Request.ForkQuery,
                _ request: VercelContracts3.V1.Drives.Snapshots.Request.Fork
            ) async throws(Vercel.Failure) -> Vercel.GetDriveV1Reply
            func list(name: String, _ query: VercelContracts3.V1.Drives.Snapshots.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts3.V1.Drives.Snapshots.Reply.List
            func create(
                name: String,
                _ query: VercelContracts3.V1.Drives.Snapshots.Request.CreateQuery,
                _ request: VercelContracts3.V1.Drives.Snapshots.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.CreateDriveSnapshotReply
            func get(name: String, snapshotName: String, _ query: VercelContracts3.V1.Drives.Snapshots.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.CreateDriveSnapshotReply
            func delete(name: String, snapshotName: String, _ query: VercelContracts3.V1.Drives.Snapshots.Request.DeleteQuery) async throws(Vercel.Failure) -> Vercel.CreateDriveSnapshotReply
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots: HTTP.Interface {}

extension VercelContracts3.V1.Drives.Snapshots.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drives"
        \.name
        "snapshots"
        \.snapshotName
        "fork"
        HTTP.Query.form(VercelContracts3.V1.Drives.Snapshots.Request.ForkQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Drives.Snapshots.Request.Fork.self)
    }
}

extension VercelContracts3.V1.Drives.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drives"
        \.name
        "snapshots"
        HTTP.Query.form(VercelContracts3.V1.Drives.Snapshots.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/drives"
        \.name
        "snapshots"
        HTTP.Query.form(VercelContracts3.V1.Drives.Snapshots.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts3.V1.Drives.Snapshots.Request.Create.self)
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drives"
        \.name
        "snapshots"
        \.snapshotName
        HTTP.Query.form(VercelContracts3.V1.Drives.Snapshots.Request.GetQuery.self)
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/drives"
        \.name
        "snapshots"
        \.snapshotName
        HTTP.Query.form(VercelContracts3.V1.Drives.Snapshots.Request.DeleteQuery.self)
    }
}

extension VercelContracts3.V1.Drives.Snapshots {
    public enum Request {}
}

extension VercelContracts3.V1.Drives.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ForkQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var limit: Int64?
        public var cursor: String?
        @Named("sortBy")
        public var sortBy: VercelContracts3.V1.Drives.Snapshots.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: VercelContracts3.V1.Drives.Snapshots.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String? = nil,
            limit: Int64? = nil,
            cursor: String? = nil,
            sortBy: VercelContracts3.V1.Drives.Snapshots.Request.ListQuery.SortBy? = nil,
            sortOrder: VercelContracts3.V1.Drives.Snapshots.Request.ListQuery.SortOrder? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.limit = limit
            self.cursor = cursor
            self.sortBy = sortBy
            self.sortOrder = sortOrder
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("projectId")
        public var projectId: String?

        public init(name: String, projectId: String? = nil) {
            self.name = name
            self.projectId = projectId
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots {
    public enum Reply {}
}

extension VercelContracts3.V1.Drives.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination2
        public var snapshots: [Vercel.DriveSnapshot]

        public init(pagination: Vercel.Pagination2, snapshots: [Vercel.DriveSnapshot]) {
            self.pagination = pagination
            self.snapshots = snapshots
        }
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Drives.Snapshots.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Drives.Snapshots.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt
    }
}

extension VercelContracts3.V1.Drives.Snapshots.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
