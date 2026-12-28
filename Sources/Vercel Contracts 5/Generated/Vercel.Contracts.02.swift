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
    public struct Availability: Availability.Interface, Sendable {
        public protocol Interface {
            func get(
                domain: String,
                _ query: VercelContracts5.V1.Registrar.Domains.Availability.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Availability.Reply.Get
            func create(
                _ query: VercelContracts5.V1.Registrar.Domains.Availability.Request.CreateQuery,
                _ request: VercelContracts5.V1.Registrar.Domains.Availability.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Availability.Reply.Create
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Domains.Availability.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/domains"
        \.domain
        "availability"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Availability.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains/availability"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Availability.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Registrar.Domains.Availability.Request.Create.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Domains.Availability.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]

        public init(domains: [String]) {
            self.domains = domains
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Domains.Availability.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var available: Bool

        public init(available: Bool) {
            self.available = available
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [VercelContracts5.V1.Registrar.Domains.Availability.Reply.Create.Results]

        public init(results: [VercelContracts5.V1.Registrar.Domains.Availability.Reply.Create.Results]) {
            self.results = results
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Availability.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var available: Bool

        public init(domain: String, available: Bool) {
            self.domain = domain
            self.available = available
        }
    }
}
