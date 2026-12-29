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

extension VercelContracts2.V1.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectDomains: ProjectDomains.Interface, Sendable {
        public protocol Interface {
            func list(domain: String, _ query: VercelContracts2.V1.Domains.ProjectDomains.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.Domains.ProjectDomains.Reply.List
        }
    }
}

extension VercelContracts2.V1.Domains.ProjectDomains: HTTP.Interface {}

extension VercelContracts2.V1.Domains.ProjectDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/domains"
        \.domain
        "project-domains"
        HTTP.Query.form(VercelContracts2.V1.Domains.ProjectDomains.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.Domains.ProjectDomains {
    public enum Request {}
}

extension VercelContracts2.V1.Domains.ProjectDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        public var since: Double?
        public var until: Double?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Double? = nil, since: Double? = nil, until: Double? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.since = since
            self.until = until
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Domains.ProjectDomains {
    public enum Reply {}
}

extension VercelContracts2.V1.Domains.ProjectDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination
        @Named("projectDomains")
        public var projectDomains: [Vercel.Domains]

        public init(pagination: Vercel.Pagination, projectDomains: [Vercel.Domains]) {
            self.pagination = pagination
            self.projectDomains = projectDomains
        }
    }
}
