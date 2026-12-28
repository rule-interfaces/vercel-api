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

extension VercelContracts4.V1.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectDomains: ProjectDomains.Interface, Sendable {
        public protocol Interface {
            func list(domain: String, _ query: VercelContracts4.V1.Domains.ProjectDomains.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts4.V1.Domains.ProjectDomains.Reply.List
        }
    }
}

extension VercelContracts4.V1.Domains.ProjectDomains: HTTP.Interface {}

extension VercelContracts4.V1.Domains.ProjectDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/domains"
        \.domain
        "project-domains"
        HTTP.Query.form(VercelContracts4.V1.Domains.ProjectDomains.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Domains.ProjectDomains {
    public enum Request {}
}

extension VercelContracts4.V1.Domains.ProjectDomains.Request {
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

extension VercelContracts4.V1.Domains.ProjectDomains {
    public enum Reply {}
}

extension VercelContracts4.V1.Domains.ProjectDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var pagination: Vercel.Pagination
        @Named("projectDomains")
        public var projectDomains: [VercelContracts4.V1.Domains.ProjectDomains.Reply.List.ProjectDomains]

        public init(pagination: Vercel.Pagination, projectDomains: [VercelContracts4.V1.Domains.ProjectDomains.Reply.List.ProjectDomains]) {
            self.pagination = pagination
            self.projectDomains = projectDomains
        }
    }
}

extension VercelContracts4.V1.Domains.ProjectDomains.Reply.List.ProjectDomains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var reason: String
        public var type: String
        public var value: String

        public init(domain: String, reason: String, type: String, value: String) {
            self.domain = domain
            self.reason = reason
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts4.V1.Domains.ProjectDomains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDomains: Hashable, Sendable, JSON.Coded {
        @Named("apexName")
        public var apexName: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var verified: Bool
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?
        public var verification: [VercelContracts4.V1.Domains.ProjectDomains.Reply.List.ProjectDomains.Verification]?

        public init(
            apexName: String,
            name: String,
            projectId: String,
            verified: Bool,
            createdAt: Double? = nil,
            customEnvironmentId: String? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil,
            verification: [VercelContracts4.V1.Domains.ProjectDomains.Reply.List.ProjectDomains.Verification]? = nil
        ) {
            self.apexName = apexName
            self.name = name
            self.projectId = projectId
            self.verified = verified
            self.createdAt = createdAt
            self.customEnvironmentId = customEnvironmentId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
            self.verification = verification
        }
    }
}
