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
public import Vercel_Types_3

extension VercelContracts4.V1.Microfrontends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(deploymentId: String, _ query: VercelContracts4.V1.Microfrontends.Config.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetMicrofrontendsConfigReply
        }
    }
}

extension VercelContracts4.V1.Microfrontends.Config: HTTP.Interface {}

extension VercelContracts4.V1.Microfrontends.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/microfrontends"
        \.deploymentId
        "config"
        HTTP.Query.form(VercelContracts4.V1.Microfrontends.Config.Request.GetQuery.self)
    }
}

extension VercelContracts4.V1.Microfrontends.Config {
    public enum Request {}
}

extension VercelContracts4.V1.Microfrontends.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
