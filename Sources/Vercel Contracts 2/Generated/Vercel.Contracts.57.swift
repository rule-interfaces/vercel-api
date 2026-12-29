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
public import Vercel_Types_1

extension VercelContracts2.V1.Registrar.Tlds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Price: Price.Interface, Sendable {
        public protocol Interface {
            func get(tld: String, _ query: VercelContracts2.V1.Registrar.Tlds.Price.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetTldPriceReply
        }
    }
}

extension VercelContracts2.V1.Registrar.Tlds.Price: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Tlds.Price.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/tlds"
        \.tld
        "price"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Tlds.Price.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Registrar.Tlds.Price {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Tlds.Price.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var years: String?
        @Named("teamId")
        public var teamId: String?

        public init(years: String? = nil, teamId: String? = nil) {
            self.years = years
            self.teamId = teamId
        }
    }
}
