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

extension VercelContracts4.V1.Connect.Connectors.Managed {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eject: Eject.Interface, Sendable {
        public protocol Interface {
            func create(connector: String, _ query: VercelContracts4.V1.Connect.Connectors.Managed.Eject.Request.CreateQuery) async throws(Vercel.Failure) -> Vercel.ConnectConnector
        }
    }
}

extension VercelContracts4.V1.Connect.Connectors.Managed.Eject: HTTP.Interface {}

extension VercelContracts4.V1.Connect.Connectors.Managed.Eject.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connect/connectors"
        \.connector
        "managed/eject"
        HTTP.Query.form(VercelContracts4.V1.Connect.Connectors.Managed.Eject.Request.CreateQuery.self)
    }
}

extension VercelContracts4.V1.Connect.Connectors.Managed.Eject {
    public enum Request {}
}

extension VercelContracts4.V1.Connect.Connectors.Managed.Eject.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var slug: String?

        public init(slug: String? = nil) {
            self.slug = slug
        }
    }
}
