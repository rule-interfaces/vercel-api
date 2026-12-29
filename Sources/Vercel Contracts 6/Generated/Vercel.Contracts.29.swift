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

extension VercelContracts6.V9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var verification: VercelContracts6.V9.Domains.Verification { get }
            func claim(domain: String, _ query: VercelContracts6.V9.Domains.Request.ClaimQuery) async throws(Vercel.Failure) -> Vercel.ClaimDomainOwnershipReply
        }
    }
}

extension VercelContracts6.V9.Domains: HTTP.Interface {}

extension VercelContracts6.V9.Domains.Claim: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v9/domains"
        \.domain
        "claim"
        HTTP.Query.form(VercelContracts6.V9.Domains.Request.ClaimQuery.self)
    }
}

extension VercelContracts6.V9.Domains {
    public enum Request {}
}

extension VercelContracts6.V9.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ClaimQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}
