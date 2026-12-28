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
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts4.V1.BulkRedirects.Versions.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Versions.Reply.List
            func create(
                _ query: VercelContracts4.V1.BulkRedirects.Versions.Request.CreateQuery,
                _ request: VercelContracts4.V1.BulkRedirects.Versions.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.BulkRedirects.Versions.Reply.Create
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions: HTTP.Interface {}

extension VercelContracts4.V1.BulkRedirects.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/bulk-redirects/versions"
        HTTP.Query.form(VercelContracts4.V1.BulkRedirects.Versions.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/bulk-redirects/versions"
        HTTP.Query.form(VercelContracts4.V1.BulkRedirects.Versions.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.BulkRedirects.Versions.Request.Create.self)
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions {
    public enum Request {}
}

extension VercelContracts4.V1.BulkRedirects.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension VercelContracts4.V1.BulkRedirects.Versions.Request {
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

extension VercelContracts4.V1.BulkRedirects.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var action: VercelContracts4.V1.BulkRedirects.Versions.Request.Create.Action
        public var name: String?

        public init(id: String, action: VercelContracts4.V1.BulkRedirects.Versions.Request.Create.Action, name: String? = nil) {
            self.id = id
            self.action = action
            self.name = name
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions {
    public enum Reply {}
}

extension VercelContracts4.V1.BulkRedirects.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var versions: [VercelContracts4.V1.BulkRedirects.Versions.Reply.List.Versions]

        public init(versions: [VercelContracts4.V1.BulkRedirects.Versions.Reply.List.Versions]) {
            self.versions = versions
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var version: VercelContracts4.V1.BulkRedirects.Versions.Reply.Create.Version

        public init(version: VercelContracts4.V1.BulkRedirects.Versions.Reply.Create.Version) {
            self.version = version
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions.Reply.List.Versions {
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

extension VercelContracts4.V1.BulkRedirects.Versions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Versions.Reply.List.Versions.Creator?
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
            creator: VercelContracts4.V1.BulkRedirects.Versions.Reply.List.Versions.Creator? = nil,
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

extension VercelContracts4.V1.BulkRedirects.Versions.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "promote": .promote
            case "restore": .restore
            case "discard": .discard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promote: "promote"
        case .restore: "restore"
        case .discard: "discard"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promote
        case restore
        case discard
        case other(String)
    }
}

extension VercelContracts4.V1.BulkRedirects.Versions.Reply.Create.Version {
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

extension VercelContracts4.V1.BulkRedirects.Versions.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Version: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String
        public var id: String
        public var key: String
        @Named("lastModified")
        public var lastModified: Double
        public var alias: String?
        public var creator: VercelContracts4.V1.BulkRedirects.Versions.Reply.Create.Version.Creator?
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
            creator: VercelContracts4.V1.BulkRedirects.Versions.Reply.Create.Version.Creator? = nil,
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
