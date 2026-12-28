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
public import Vercel_Types_2

extension VercelContracts9.V2.Connect.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: VercelContracts9.V2.Connect.Projects.Connectors.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ConnectProjectConnectorConnectionList
        }
    }
}

extension VercelContracts9.V2.Connect.Projects.Connectors: HTTP.Interface {}

extension VercelContracts9.V2.Connect.Projects.Connectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/connect/projects"
        \.projectId
        "connectors"
        HTTP.Query.form(VercelContracts9.V2.Connect.Projects.Connectors.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Connect.Projects.Connectors {
    public enum Request {}
}

extension VercelContracts9.V2.Connect.Projects.Connectors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(limit: Int64? = nil, cursor: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.limit = limit
            self.cursor = cursor
            self.teamId = teamId
            self.slug = slug
        }
    }
}
