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
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContactInfo: ContactInfo.Interface, Sendable {
        public protocol Interface {
            var schema: VercelContracts5.V1.Registrar.Domains.ContactInfo.Schema { get }
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.ContactInfo: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthCode: AuthCode.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: VercelContracts5.V1.Registrar.Domains.AuthCode.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.AuthCode.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.AuthCode: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Domains.AuthCode.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/domains"
        \.domain
        "auth-code"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.AuthCode.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.AuthCode {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Domains.AuthCode.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.AuthCode {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Domains.AuthCode.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("authCode")
        public var authCode: String

        public init(authCode: String) {
            self.authCode = authCode
        }
    }
}
