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

extension VercelContracts5.V1.Drives.Fs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: VercelContracts5.V1.Drives.Fs.List.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Drives.Fs.List.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.List: HTTP.Interface {}

extension VercelContracts5.V1.Drives.Fs.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/drives"
        \.name
        "fs/list"
        HTTP.Query.form(VercelContracts5.V1.Drives.Fs.List.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Drives.Fs.List {
    public enum Request {}
}

extension VercelContracts5.V1.Drives.Fs.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var ref: String?
        public var path: String?
        public var recursive: Bool?
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, ref: String? = nil, path: String? = nil, recursive: Bool? = nil, limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.ref = ref
            self.path = path
            self.recursive = recursive
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.List {
    public enum Reply {}
}

extension VercelContracts5.V1.Drives.Fs.List.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var entries: [Vercel.DriveFsStat]
        public var pagination: VercelContracts5.V1.Drives.Fs.List.Reply.Get.Pagination

        public init(entries: [Vercel.DriveFsStat], pagination: VercelContracts5.V1.Drives.Fs.List.Reply.Get.Pagination) {
            self.entries = entries
            self.pagination = pagination
        }
    }
}

extension VercelContracts5.V1.Drives.Fs.List.Reply.Get {
    @Coded(keys: .snake)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}
