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

extension VercelContracts5.V2.Connect.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(connector: String, _ query: VercelContracts5.V2.Connect.Connectors.Projects.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.ConnectConnectorProjectConnectionList
        }
    }
}

extension VercelContracts5.V2.Connect.Connectors.Projects: HTTP.Interface {}

extension VercelContracts5.V2.Connect.Connectors.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/connect/connectors"
        \.connector
        "projects"
        HTTP.Query.form(VercelContracts5.V2.Connect.Connectors.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Connect.Connectors.Projects {
    public enum Request {}
}

extension VercelContracts5.V2.Connect.Connectors.Projects.Request {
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
