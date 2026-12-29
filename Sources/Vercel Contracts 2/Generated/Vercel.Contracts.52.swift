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

extension VercelContracts2.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutoRenew: AutoRenew.Interface, Sendable {
        public protocol Interface {
            func update(
                domain: String,
                _ query: VercelContracts2.V1.Registrar.Domains.AutoRenew.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Registrar.Domains.AutoRenew.Request.Update
            ) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.AutoRenew: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Domains.AutoRenew.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/registrar/domains"
        \.domain
        "auto-renew"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.AutoRenew.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Registrar.Domains.AutoRenew.Request.Update.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.AutoRenew {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Domains.AutoRenew.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.AutoRenew.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool

        public init(autoRenew: Bool) {
            self.autoRenew = autoRenew
        }
    }
}
