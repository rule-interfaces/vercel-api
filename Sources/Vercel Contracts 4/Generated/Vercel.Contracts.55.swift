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
public import Vercel_Types_3

extension VercelContracts4.V1.Vcr.Repository {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, _ query: VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Vcr.Repository.Tags.Reply.List
            func get(idOrName: String, tag: String, _ query: VercelContracts4.V1.Vcr.Repository.Tags.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Vcr.Repository.Tags.Reply.Get
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags: HTTP.Interface {}

extension VercelContracts4.V1.Vcr.Repository.Tags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vcr/repository"
        \.idOrName
        "tags"
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vcr/repository"
        \.idOrName
        "tags"
        \.tag
        HTTP.Query.form(VercelContracts4.V1.Vcr.Repository.Tags.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags {
    public enum Request {}
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String
        public var limit: Int64?
        public var cursor: String?
        @Named("sortBy")
        public var sortBy: VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortBy?
        @Named("sortOrder")
        public var sortOrder: VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortOrder?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            projectId: String,
            limit: Int64? = nil,
            cursor: String? = nil,
            sortBy: VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortBy? = nil,
            sortOrder: VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortOrder? = nil,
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

extension VercelContracts4.V1.Vcr.Repository.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension VercelContracts4.V1.Vcr.Repository.Tags {
    public enum Reply {}
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tags: [VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags]
        @Named("nextCursor")
        public var nextCursor: String?

        public init(tags: [VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags], nextCursor: String? = nil) {
            self.tags = tags
            self.nextCursor = nextCursor
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var tag: Vercel.VcrTag

        public init(tag: Vercel.VcrTag) {
            self.tag = tag
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case updatedAt
        case tag
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attestation": .attestation
            case "index": .index
            case "manifest": .manifest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attestation: "attestation"
        case .index: "index"
        case .manifest: "manifest"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "errored": .errored
            case "preparing": .preparing
            case "ready": .ready
            case "unoptimized": .unoptimized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errored: "errored"
        case .preparing: "preparing"
        case .ready: "ready"
        case .unoptimized: "unoptimized"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attestation
        case index
        case manifest
        case other(String)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errored
        case preparing
        case ready
        case unoptimized
        case other(String)
    }
}

extension VercelContracts4.V1.Vcr.Repository.Tags.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("imageId")
        public var imageId: String
        public var kind: VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags.Kind
        @Named("manifestDigest")
        public var manifestDigest: String
        @Named("sizeInBytes")
        public var sizeInBytes: Double
        public var tag: String
        @Named("updatedAt")
        public var updatedAt: String
        public var arch: String?
        public var platform: String?
        @Named("pushedBy")
        public var pushedBy: String?
        public var status: VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags.Status?

        public init(
            createdAt: String,
            imageId: String,
            kind: VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags.Kind,
            manifestDigest: String,
            sizeInBytes: Double,
            tag: String,
            updatedAt: String,
            arch: String? = nil,
            platform: String? = nil,
            pushedBy: String? = nil,
            status: VercelContracts4.V1.Vcr.Repository.Tags.Reply.List.Tags.Status? = nil
        ) {
            self.createdAt = createdAt
            self.imageId = imageId
            self.kind = kind
            self.manifestDigest = manifestDigest
            self.sizeInBytes = sizeInBytes
            self.tag = tag
            self.updatedAt = updatedAt
            self.arch = arch
            self.platform = platform
            self.pushedBy = pushedBy
            self.status = status
        }
    }
}
