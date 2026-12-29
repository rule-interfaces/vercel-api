import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Vercel_Types
public import Vercel_Types_4

extension VercelContracts5.V2.Projects.Checks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func list(idOrName: String, checkId: String, _ query: VercelContracts5.V2.Projects.Checks.Runs.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ListDeploymentCheckRunsReply
        }
    }
}

extension VercelContracts5.V2.Projects.Checks.Runs: HTTP.Interface {}

extension VercelContracts5.V2.Projects.Checks.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "checks"
        \.checkId
        "runs"
        HTTP.Query.form(VercelContracts5.V2.Projects.Checks.Runs.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Projects.Checks.Runs {
    public enum Request {}
}

extension VercelContracts5.V2.Projects.Checks.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
