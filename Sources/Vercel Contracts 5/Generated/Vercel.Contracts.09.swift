import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nameservers: Nameservers.Interface, Sendable {
        public protocol Interface {
            func update(
                domain: String,
                _ query: VercelContracts5.V1.Registrar.Domains.Nameservers.Request.UpdateQuery,
                _ request: VercelContracts5.V1.Registrar.Domains.Nameservers.Request.Update
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Nameservers: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Domains.Nameservers.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/registrar/domains"
        \.domain
        "nameservers"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Nameservers.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Registrar.Domains.Nameservers.Request.Update.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Nameservers {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Domains.Nameservers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Nameservers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var nameservers: [String]

        public init(nameservers: [String]) {
            self.nameservers = nameservers
        }
    }
}
