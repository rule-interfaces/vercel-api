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

extension VercelContracts2.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts2.V1.Registrar.Domains.Search.Request.CreateQuery,
                _ request: VercelContracts2.V1.Registrar.Domains.Search.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.Search.Reply.Create
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Domains.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains/search"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.Search.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Registrar.Domains.Search.Request.Create.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Domains.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]

        public init(domains: [String]) {
            self.domains = domains
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search {
    public enum Reply {}
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results]

        public init(results: [VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results]) {
            self.results = results
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Object.Available {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Object {
    public enum Available: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Years.Available {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Years {
    public enum Available: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["available"] == .bool(true) { return .years(try VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Years.coder.parse(json: json)) }
                if json.isObject && json["available"] == .bool(false) { return .object(try VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Object.coder.json(value)
                case .years(let value): try VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Years.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let available: VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Object.Available

        public init(domain: String) {
            self.domain = domain
            self.available = .`false`
        }

        private init(domain: String, available: VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Object.Available) {
            self.domain = domain
            self.available = available
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Years: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public let available: VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Years.Available
        public var years: Double
        public var price: Double
        @Named("renewalPrice")
        public var renewalPrice: Double
        public var premium: Bool

        public init(domain: String, years: Double, price: Double, renewalPrice: Double, premium: Bool) {
            self.domain = domain
            self.years = years
            self.price = price
            self.renewalPrice = renewalPrice
            self.premium = premium
            self.available = .`true`
        }

        private init(domain: String, available: VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Years.Available, years: Double, price: Double, renewalPrice: Double, premium: Bool) {
            self.domain = domain
            self.available = available
            self.years = years
            self.price = price
            self.renewalPrice = renewalPrice
            self.premium = premium
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Search.Reply.Create {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Object)
        indirect case years(VercelContracts2.V1.Registrar.Domains.Search.Reply.Create.Results.Years)
        case other(JSON)
    }
}
