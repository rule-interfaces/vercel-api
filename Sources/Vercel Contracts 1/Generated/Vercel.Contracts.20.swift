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

extension VercelContracts1.V1.BulkRedirects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts1.V1.BulkRedirects.Versions.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Versions.Reply.List
            func create(
                _ query: VercelContracts1.V1.BulkRedirects.Versions.Request.CreateQuery,
                _ request: VercelContracts1.V1.BulkRedirects.Versions.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts1.V1.BulkRedirects.Versions.Reply.Create
        }
    }
}

extension VercelContracts1.V1.BulkRedirects.Versions: HTTP.Interface {}

extension VercelContracts1.V1.BulkRedirects.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/bulk-redirects/versions"
        HTTP.Query.form(VercelContracts1.V1.BulkRedirects.Versions.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.BulkRedirects.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/bulk-redirects/versions"
        HTTP.Query.form(VercelContracts1.V1.BulkRedirects.Versions.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts1.V1.BulkRedirects.Versions.Request.Create.self)
    }
}

extension VercelContracts1.V1.BulkRedirects.Versions {
    public enum Request {}
}

extension VercelContracts1.V1.BulkRedirects.Versions.Request {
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

extension VercelContracts1.V1.BulkRedirects.Versions.Request {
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

extension VercelContracts1.V1.BulkRedirects.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var action: VercelContracts1.V1.BulkRedirects.Versions.Request.Create.Action
        public var name: String?

        public init(id: String, action: VercelContracts1.V1.BulkRedirects.Versions.Request.Create.Action, name: String? = nil) {
            self.id = id
            self.action = action
            self.name = name
        }
    }
}

extension VercelContracts1.V1.BulkRedirects.Versions {
    public enum Reply {}
}

extension VercelContracts1.V1.BulkRedirects.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var versions: [Vercel.Version]

        public init(versions: [Vercel.Version]) {
            self.versions = versions
        }
    }
}

extension VercelContracts1.V1.BulkRedirects.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var version: Vercel.Version

        public init(version: Vercel.Version) {
            self.version = version
        }
    }
}

extension VercelContracts1.V1.BulkRedirects.Versions.Request.Create.Action {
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

extension VercelContracts1.V1.BulkRedirects.Versions.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promote
        case restore
        case discard
        case other(String)
    }
}
