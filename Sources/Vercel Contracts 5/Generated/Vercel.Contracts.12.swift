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
public import Vercel_Types

extension VercelContracts5.V1.Registrar.Tlds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Supported: Supported.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts5.V1.Registrar.Tlds.Supported.Request.ListQuery) async throws(Vercel.Failure) -> [String]
        }
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Supported: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Tlds.Supported.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/tlds/supported"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Tlds.Supported.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.Registrar.Tlds.Supported {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Tlds.Supported.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}
