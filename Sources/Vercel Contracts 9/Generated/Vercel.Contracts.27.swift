import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_1

extension VercelContracts9.V2.Sandboxes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Drives: Drives.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.List
            func get(name: String, _ query: VercelContracts9.V2.Sandboxes.Drives.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.Get
            func update(
                name: String,
                _ query: VercelContracts9.V2.Sandboxes.Drives.Request.UpdateQuery,
                _ request: VercelContracts9.V2.Sandboxes.Drives.Request.Update
            ) async throws(Vercel.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, VercelContracts9.V2.Sandboxes.Drives.Reply.Update>
            func delete(name: String, _ query: VercelContracts9.V2.Sandboxes.Drives.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.Delete
            func fork(
                name: String,
                _ query: VercelContracts9.V2.Sandboxes.Drives.Request.ForkQuery,
                _ request: VercelContracts9.V2.Sandboxes.Drives.Request.Fork
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Sandboxes.Drives.Reply.Fork
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives: HTTP.Interface {}

extension VercelContracts9.V2.Sandboxes.Drives.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/drives"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/sandboxes/drives"
        \.name
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Drives.Request.GetQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/drives"
        \.name
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Drives.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Drives.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<VercelContracts9.V2.Sandboxes.Drives.Reply.Update.Codec>>, Vercel.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(VercelContracts9.V2.Sandboxes.Drives.Reply.Update.coder)), or: Vercel.Failure.refusal)
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/sandboxes/drives"
        \.name
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Drives.Request.DeleteQuery.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Fork: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/sandboxes/drives"
        \.name
        "fork"
        HTTP.Query.form(VercelContracts9.V2.Sandboxes.Drives.Request.ForkQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Sandboxes.Drives.Request.Fork.self)
    }
}

extension VercelContracts9.V2.Sandboxes.Drives {
    public enum Request {}
}

extension VercelContracts9.V2.Sandboxes.Drives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        public var limit: Double?
        public var cursor: String?
        @Named("sortBy")
        public var sortBy: VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortBy?
        @Named("namePrefix")
        public var namePrefix: String?
        @Named("sortOrder")
        public var sortOrder: VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String? = nil,
            limit: Double? = nil,
            cursor: String? = nil,
            sortBy: VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortBy? = nil,
            namePrefix: String? = nil,
            sortOrder: VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortOrder? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.projectId = projectId
            self.limit = limit
            self.cursor = cursor
            self.sortBy = sortBy
            self.namePrefix = namePrefix
            self.sortOrder = sortOrder
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Request {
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

extension VercelContracts9.V2.Sandboxes.Drives.Request {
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

extension VercelContracts9.V2.Sandboxes.Drives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("maxSizeBytes")
        public var maxSizeBytes: Int64?
        public var region: VercelContracts9.V2.Sandboxes.Drives.Request.Update.Region?

        public init(projectId: String? = nil, maxSizeBytes: Int64? = nil, region: VercelContracts9.V2.Sandboxes.Drives.Request.Update.Region? = nil) {
            self.projectId = projectId
            self.maxSizeBytes = maxSizeBytes
            self.region = region
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Request {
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

extension VercelContracts9.V2.Sandboxes.Drives.Request {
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

extension VercelContracts9.V2.Sandboxes.Drives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives {
    public enum Reply {}
}

extension VercelContracts9.V2.Sandboxes.Drives.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var drives: [Vercel.Drive]
        public var pagination: VercelContracts9.V2.Sandboxes.Drives.Reply.List.Pagination

        public init(drives: [Vercel.Drive], pagination: VercelContracts9.V2.Sandboxes.Drives.Reply.List.Pagination) {
            self.drives = drives
            self.pagination = pagination
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var drive: Vercel.Drive

        public init(drive: Vercel.Drive) {
            self.drive = drive
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var drive: Vercel.Drive

        public init(drive: Vercel.Drive) {
            self.drive = drive
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var drive: Vercel.Drive

        public init(drive: Vercel.Drive) {
            self.drive = drive
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fork: Hashable, Sendable, JSON.Coded {
        public var drive: Vercel.Drive

        public init(drive: Vercel.Drive) {
            self.drive = drive
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt
        case updatedAt
        case name
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Reply.List {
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

extension VercelContracts9.V2.Sandboxes.Drives.Request.Update.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Sandboxes.Drives.Request.Update {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}
