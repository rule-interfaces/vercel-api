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

extension VercelContracts6.V6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var config: VercelContracts6.V6.Domains.Config { get }
            func delete(domain: String, _ query: VercelContracts6.V6.Domains.Request.DeleteQuery) async throws(Vercel.Failure) -> VercelContracts6.V6.Domains.Reply.Delete
        }
    }
}

extension VercelContracts6.V6.Domains: HTTP.Interface {}

extension VercelContracts6.V6.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v6/domains"
        \.domain
        HTTP.Query.form(VercelContracts6.V6.Domains.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V6.Domains {
    public enum Request {}
}

extension VercelContracts6.V6.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V6.Domains {
    public enum Reply {}
}

extension VercelContracts6.V6.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var uid: String

        public init(uid: String) {
            self.uid = uid
        }
    }
}
