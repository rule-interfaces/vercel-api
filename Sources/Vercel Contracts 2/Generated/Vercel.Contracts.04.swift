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

extension VercelContracts2.V1.Projects.Traces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts2.V1.Projects.Traces.Session.Request.CreateQuery,
                _ request: VercelContracts2.V1.Projects.Traces.Session.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.GetProjectTokenReply
        }
    }
}

extension VercelContracts2.V1.Projects.Traces.Session: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Traces.Session.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects/traces/session"
        HTTP.Query.form(VercelContracts2.V1.Projects.Traces.Session.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Traces.Session.Request.Create.self)
    }
}

extension VercelContracts2.V1.Projects.Traces.Session {
    public enum Request {}
}

extension VercelContracts2.V1.Projects.Traces.Session.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts2.V1.Projects.Traces.Session.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public var hostname: String

        public init(projectId: String, hostname: String) {
            self.projectId = projectId
            self.hostname = hostname
        }
    }
}
