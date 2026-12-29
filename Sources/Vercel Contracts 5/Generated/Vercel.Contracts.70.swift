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

extension VercelContracts5.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts5.V2.Sandboxes.Snapshots.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Sandboxes.Snapshots.Reply.List
            func get(snapshotId: String, _ query: VercelContracts5.V2.Sandboxes.Snapshots.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetSessionSnapshotReply
            func delete(snapshotId: String, _ query: VercelContracts5.V2.Sandboxes.Snapshots.Request.DeleteQuery) async throws(Vercel.Failure) -> Vercel.GetSessionSnapshotReply
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots: HTTP.Interface {}

extension VercelContracts5.V2.Sandboxes.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/snapshots"
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Snapshots.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/snapshots"
        \.snapshotId
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Snapshots.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/sandboxes/snapshots"
        \.snapshotId
        HTTP.Query.form(VercelContracts5.V2.Sandboxes.Snapshots.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots {
    public enum Request {}
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var project: String?
        public var name: String?
        public var limit: Double?
        public var cursor: String?
        @Named("sortOrder")
        public var sortOrder: VercelContracts5.V2.Sandboxes.Snapshots.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            project: String? = nil,
            name: String? = nil,
            limit: Double? = nil,
            cursor: String? = nil,
            sortOrder: VercelContracts5.V2.Sandboxes.Snapshots.Request.ListQuery.SortOrder? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.project = project
            self.name = name
            self.limit = limit
            self.cursor = cursor
            self.sortOrder = sortOrder
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Request {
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

extension VercelContracts5.V2.Sandboxes.Snapshots.Request {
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

extension VercelContracts5.V2.Sandboxes.Snapshots {
    public enum Reply {}
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case pagination(VercelContracts5.V2.Sandboxes.Snapshots.Reply.List.Pagination)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "snapshots"]) { return .pagination(try VercelContracts5.V2.Sandboxes.Snapshots.Reply.List.Pagination.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .pagination(let value): try VercelContracts5.V2.Sandboxes.Snapshots.Reply.List.Pagination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Sandboxes.Snapshots.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination2
        public var snapshots: [Vercel.Snapshot]

        public init(pagination: Vercel.Pagination2, snapshots: [Vercel.Snapshot]) {
            self.pagination = pagination
            self.snapshots = snapshots
        }
    }
}
