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
public import Vercel_Types_1

extension VercelContracts2.V1.Registrar.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Price: Price.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: VercelContracts2.V1.Registrar.Domains.Price.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.GetTldPriceReply
            func create(
                _ query: VercelContracts2.V1.Registrar.Domains.Price.Request.CreateQuery,
                _ request: VercelContracts2.V1.Registrar.Domains.Price.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Domains.Price.Reply.Create
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Domains.Price.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/domains"
        \.domain
        "price"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.Price.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains/price"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.Price.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Registrar.Domains.Price.Request.Create.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Domains.Price.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var years: String?
        @Named("teamId")
        public var teamId: String?

        public init(years: String? = nil, teamId: String? = nil) {
            self.years = years
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]
        public var years: Double?

        public init(domains: [String], years: Double? = nil) {
            self.domains = domains
            self.years = years
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price {
    public enum Reply {}
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results]

        public init(results: [VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results]) {
            self.results = results
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.PurchasePrice {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.RenewalPrice {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.TransferPrice {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results {
    public enum PurchasePrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results {
    public enum RenewalPrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results {
    public enum TransferPrice: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Price.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var years: Double
        @Named("purchasePrice")
        public var purchasePrice: VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.PurchasePrice
        @Named("renewalPrice")
        public var renewalPrice: VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.RenewalPrice
        @Named("transferPrice")
        public var transferPrice: VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.TransferPrice

        public init(
            domain: String,
            years: Double,
            purchasePrice: VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.PurchasePrice,
            renewalPrice: VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.RenewalPrice,
            transferPrice: VercelContracts2.V1.Registrar.Domains.Price.Reply.Create.Results.TransferPrice
        ) {
            self.domain = domain
            self.years = years
            self.purchasePrice = purchasePrice
            self.renewalPrice = renewalPrice
            self.transferPrice = transferPrice
        }
    }
}
