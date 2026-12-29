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

extension VercelContracts2.V1.Registrar.Domains.ContactInfo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema.Request.GetQuery) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/domains"
        \.domain
        "contact-info/schema"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Domains.ContactInfo.Schema.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}
