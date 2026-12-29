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

extension VercelContracts1.V1.AiGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routers: Routers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts1.V1.AiGateway.Routers.Request.ListQuery) async throws(Vercel.Failure) -> Vercel.AiGatewayRouterList
        }
    }
}

extension VercelContracts1.V1.AiGateway.Routers: HTTP.Interface {}

extension VercelContracts1.V1.AiGateway.Routers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ai-gateway/routers"
        HTTP.Query.form(VercelContracts1.V1.AiGateway.Routers.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.AiGateway.Routers {
    public enum Request {}
}

extension VercelContracts1.V1.AiGateway.Routers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ownerId")
        public var ownerId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(ownerId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.ownerId = ownerId
            self.teamId = teamId
            self.slug = slug
        }
    }
}
