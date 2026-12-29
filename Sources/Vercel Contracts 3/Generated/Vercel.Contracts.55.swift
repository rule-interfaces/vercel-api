import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Vercel_Types

extension VercelContracts3.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogDrains: LogDrains.Interface, Sendable {
        public protocol Interface {
            func delete(id: String, _ query: VercelContracts3.V1.Integrations.LogDrains.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Integrations.LogDrains: HTTP.Interface {}

extension VercelContracts3.V1.Integrations.LogDrains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/integrations/log-drains"
        \.id
        HTTP.Query.form(VercelContracts3.V1.Integrations.LogDrains.Request.DeleteQuery.self)
    }
}

extension VercelContracts3.V1.Integrations.LogDrains {
    public enum Request {}
}

extension VercelContracts3.V1.Integrations.LogDrains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
