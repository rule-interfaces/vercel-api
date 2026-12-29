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

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func move(
                idOrName: String,
                domain: String,
                _ query: VercelContracts2.V1.Projects.Domains.Request.MoveQuery,
                _ request: VercelContracts2.V1.Projects.Domains.Request.Move
            ) async throws(Vercel.Failure) -> Vercel.Domains
        }
    }
}

extension VercelContracts2.V1.Projects.Domains: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Domains.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.idOrName
        "domains"
        \.domain
        "move"
        HTTP.Query.form(VercelContracts2.V1.Projects.Domains.Request.MoveQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Domains.Request.Move.self)
    }
}

extension VercelContracts2.V1.Projects.Domains {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MoveQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Int64?

        public init(projectId: String, gitBranch: String? = nil, redirect: String? = nil, redirectStatusCode: Int64? = nil) {
            self.projectId = projectId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}
