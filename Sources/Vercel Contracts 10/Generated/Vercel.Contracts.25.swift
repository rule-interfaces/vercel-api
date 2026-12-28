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

extension VercelContracts10.V9.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verification: Verification.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: VercelContracts10.V9.Domains.Verification.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts10.V9.Domains.Verification.Reply.Get
        }
    }
}

extension VercelContracts10.V9.Domains.Verification: HTTP.Interface {}

extension VercelContracts10.V9.Domains.Verification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/domains"
        \.domain
        "verification"
        HTTP.Query.form(VercelContracts10.V9.Domains.Verification.Request.GetQuery.self)
    }
}

extension VercelContracts10.V9.Domains.Verification {
    public enum Request {}
}

extension VercelContracts10.V9.Domains.Verification.Request {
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

extension VercelContracts10.V9.Domains.Verification {
    public enum Reply {}
}

extension VercelContracts10.V9.Domains.Verification.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Double
        @Named("txtRecord")
        public var txtRecord: String
        @Named("verificationDomain")
        public var verificationDomain: String

        public init(expiresAt: Double, txtRecord: String, verificationDomain: String) {
            self.expiresAt = expiresAt
            self.txtRecord = txtRecord
            self.verificationDomain = verificationDomain
        }
    }
}
