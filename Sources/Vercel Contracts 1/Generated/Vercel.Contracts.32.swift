import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts1.V1.Connect.Connectors.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            func delete(
                connector: String,
                projectId: String,
                environment: String,
                _ query: VercelContracts1.V1.Connect.Connectors.Projects.Environments.Request.DeleteQuery
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Environments: HTTP.Interface {}

extension VercelContracts1.V1.Connect.Connectors.Projects.Environments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/connect/connectors"
        \.connector
        "projects"
        \.projectId
        "environments"
        \.environment
        HTTP.Query.form(VercelContracts1.V1.Connect.Connectors.Projects.Environments.Request.DeleteQuery.self)
    }
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Environments {
    public enum Request {}
}

extension VercelContracts1.V1.Connect.Connectors.Projects.Environments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?
        @Named("teamId")
        public var teamId: String?

        public init(slug: String? = nil, teamId: String? = nil) {
            self.slug = slug
            self.teamId = teamId
        }
    }
}
