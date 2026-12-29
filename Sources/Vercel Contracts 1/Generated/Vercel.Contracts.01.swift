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

extension VercelContracts1.V1.Perimeters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(perimeterId: String, _ query: VercelContracts1.V1.Perimeters.Versions.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Perimeters.Versions.Reply.List
            func get(perimeterId: String, number: Int64, _ query: VercelContracts1.V1.Perimeters.Versions.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Perimeter
        }
    }
}

extension VercelContracts1.V1.Perimeters.Versions: HTTP.Interface {}

extension VercelContracts1.V1.Perimeters.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        \.perimeterId
        "versions"
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Versions.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Perimeters.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        \.perimeterId
        "versions"
        \.number
        HTTP.Query.form(VercelContracts1.V1.Perimeters.Versions.Request.GetQuery.self)
    }
}

extension VercelContracts1.V1.Perimeters.Versions {
    public enum Request {}
}

extension VercelContracts1.V1.Perimeters.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var next: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, next: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.next = next
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Perimeters.Versions.Request {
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

extension VercelContracts1.V1.Perimeters.Versions {
    public enum Reply {}
}

extension VercelContracts1.V1.Perimeters.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination2
        public var versions: [Vercel.PerimeterVersion]

        public init(pagination: Vercel.Pagination2, versions: [Vercel.PerimeterVersion]) {
            self.pagination = pagination
            self.versions = versions
        }
    }
}
