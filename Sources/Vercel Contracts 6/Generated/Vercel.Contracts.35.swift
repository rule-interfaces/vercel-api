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
public import Vercel_Types_4

extension VercelContracts6.V7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts6.V7.Domains.Request.CreateQuery,
                _ request: VercelContracts6.V7.Domains.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.ClaimDomainOwnershipReply
        }
    }
}

extension VercelContracts6.V7.Domains: HTTP.Interface {}

extension VercelContracts6.V7.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v7/domains"
        HTTP.Query.form(VercelContracts6.V7.Domains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts6.V7.Domains.Request.Create.self)
    }
}

extension VercelContracts6.V7.Domains {
    public enum Request {}
}

extension VercelContracts6.V7.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V7.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var method: String?
        @Named("cdnEnabled")
        public var cdnEnabled: Bool?
        public var zone: Bool?
        public var token: String?

        public init(name: String, method: String? = nil, cdnEnabled: Bool? = nil, zone: Bool? = nil, token: String? = nil) {
            self.name = name
            self.method = method
            self.cdnEnabled = cdnEnabled
            self.zone = zone
            self.token = token
        }
    }
}
