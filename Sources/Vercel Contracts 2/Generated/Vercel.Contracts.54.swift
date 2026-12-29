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
public import Vercel_Types_1

extension VercelContracts2.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContactVerification: ContactVerification.Interface, Sendable {
        public protocol Interface {
            func get(
                domain: String,
                _ query: VercelContracts2.V1.Registrar.Domains.ContactVerification.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.ContactVerification.Reply.Get
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.ContactVerification: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Domains.ContactVerification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/domains"
        \.domain
        "contact-verification"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.ContactVerification.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.ContactVerification {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Domains.ContactVerification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.ContactVerification {
    public enum Reply {}
}

extension VercelContracts2.V1.Registrar.Domains.ContactVerification.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case contactVerified(Vercel.ContactVerified)
        indirect case contactPendingVerification(Vercel.ContactPendingVerification)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Registrar.Domains.ContactVerification.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["verified"] == .bool(false) { return .contactPendingVerification(try Vercel.ContactPendingVerification.coder.parse(json: json)) }
                if json.isObject && json["verified"] == .bool(true) { return .contactVerified(try Vercel.ContactVerified.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contactVerified(let value): try Vercel.ContactVerified.coder.json(value)
                case .contactPendingVerification(let value): try Vercel.ContactPendingVerification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
