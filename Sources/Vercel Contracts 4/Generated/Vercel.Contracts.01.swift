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

extension VercelContracts4.V1.Perimeters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(perimeterId: String, _ query: VercelContracts4.V1.Perimeters.Versions.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Perimeters.Versions.Reply.List
            func get(perimeterId: String, number: Int64, _ query: VercelContracts4.V1.Perimeters.Versions.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Perimeter
        }
    }
}

extension VercelContracts4.V1.Perimeters.Versions: HTTP.Interface {}

extension VercelContracts4.V1.Perimeters.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        \.perimeterId
        "versions"
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Versions.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Perimeters.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/perimeters"
        \.perimeterId
        "versions"
        \.number
        HTTP.Query.form(VercelContracts4.V1.Perimeters.Versions.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Perimeters.Versions {
    public enum Request {}
}

extension VercelContracts4.V1.Perimeters.Versions.Request {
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

extension VercelContracts4.V1.Perimeters.Versions.Request {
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

extension VercelContracts4.V1.Perimeters.Versions {
    public enum Reply {}
}

extension VercelContracts4.V1.Perimeters.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: VercelContracts4.V1.Perimeters.Versions.Reply.List.Pagination
        public var versions: [Vercel.PerimeterVersion]

        public init(pagination: VercelContracts4.V1.Perimeters.Versions.Reply.List.Pagination, versions: [Vercel.PerimeterVersion]) {
            self.pagination = pagination
            self.versions = versions
        }
    }
}

extension VercelContracts4.V1.Perimeters.Versions.Reply.List {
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
