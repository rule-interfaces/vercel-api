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

extension VercelContracts9.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts9.V2.Sandboxes.Snapshots.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Snapshots.Reply.List
            func get(snapshotId: String, _ query: VercelContracts9.V2.Sandboxes.Snapshots.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Snapshots.Reply.Get
            func delete(snapshotId: String, _ query: VercelContracts9.V2.Sandboxes.Snapshots.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Snapshots.Reply.Delete
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/snapshots"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Snapshots.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/snapshots"
        \.snapshotId
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Snapshots.Request.GetQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/sandboxes/snapshots"
        \.snapshotId
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Snapshots.Request.DeleteQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var project: String?
        public var name: String?
        public var limit: Double?
        public var cursor: String?
        @Named("sortOrder")
        public var sortOrder: VercelContracts9.V2.Sandboxes.Snapshots.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            project: String? = nil,
            name: String? = nil,
            limit: Double? = nil,
            cursor: String? = nil,
            sortOrder: VercelContracts9.V2.Sandboxes.Snapshots.Request.ListQuery.SortOrder? = nil,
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

extension VercelContracts9.V2.Sandboxes.Snapshots.Request {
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

extension VercelContracts9.V2.Sandboxes.Snapshots.Request {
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

extension VercelContracts9.V2.Sandboxes.Snapshots {
    public enum Reply {}
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case pagination(VercelContracts9.V2.Sandboxes.Snapshots.Reply.List.Pagination)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var snapshot: Vercel.Snapshot

        public init(snapshot: Vercel.Snapshot) {
            self.snapshot = snapshot
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var snapshot: Vercel.Snapshot

        public init(snapshot: Vercel.Snapshot) {
            self.snapshot = snapshot
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Reply.List.Pagination {
    @Coded(keys: .snake)
    public struct PaginationValue: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["pagination", "snapshots"]) { return .pagination(try VercelContracts9.V2.Sandboxes.Snapshots.Reply.List.Pagination.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .pagination(let value): try VercelContracts9.V2.Sandboxes.Snapshots.Reply.List.Pagination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Sandboxes.Snapshots.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts9.V2.Sandboxes.Snapshots.Reply.List.Pagination.PaginationValue
        public var snapshots: [Vercel.Snapshot]

        public init(pagination: VercelContracts9.V2.Sandboxes.Snapshots.Reply.List.Pagination.PaginationValue, snapshots: [Vercel.Snapshot]) {
            self.pagination = pagination
            self.snapshots = snapshots
        }
    }
}
