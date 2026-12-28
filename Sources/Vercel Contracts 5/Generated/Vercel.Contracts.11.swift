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

extension VercelContracts5.V1.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var search: VercelContracts5.V1.Registrar.Domains.Search { get }
            var availability: VercelContracts5.V1.Registrar.Domains.Availability { get }
            var price: VercelContracts5.V1.Registrar.Domains.Price { get }
            var contactInfo: VercelContracts5.V1.Registrar.Domains.ContactInfo { get }
            var authCode: VercelContracts5.V1.Registrar.Domains.AuthCode { get }
            var buy: VercelContracts5.V1.Registrar.Domains.Buy { get }
            var transfer: VercelContracts5.V1.Registrar.Domains.Transfer { get }
            var autoRenew: VercelContracts5.V1.Registrar.Domains.AutoRenew { get }
            var nameservers: VercelContracts5.V1.Registrar.Domains.Nameservers { get }
            var contactVerification: VercelContracts5.V1.Registrar.Domains.ContactVerification { get }
            func buyDomain(
                domain: String,
                _ query: VercelContracts5.V1.Registrar.Domains.Request.BuyDomainQuery,
                _ request: VercelContracts5.V1.Registrar.Domains.Request.BuyDomain
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain
            func renew(
                domain: String,
                _ query: VercelContracts5.V1.Registrar.Domains.Request.RenewQuery,
                _ request: VercelContracts5.V1.Registrar.Domains.Request.Renew
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Reply.Renew
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Domains.BuyDomain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains"
        \.domain
        "buy"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Request.BuyDomainQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Registrar.Domains.Request.BuyDomain.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Renew: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains"
        \.domain
        "renew"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Request.RenewQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Registrar.Domains.Request.Renew.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BuyDomainQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyDomain: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("expectedPrice")
        public var expectedPrice: Double
        @Named("contactInformation")
        public var contactInformation: VercelContracts5.V1.Registrar.Domains.Request.BuyDomain.ContactInformation
        @Named("languageCode")
        public var languageCode: String?

        public init(
            autoRenew: Bool,
            years: Double,
            expectedPrice: Double,
            contactInformation: VercelContracts5.V1.Registrar.Domains.Request.BuyDomain.ContactInformation,
            languageCode: String? = nil
        ) {
            self.autoRenew = autoRenew
            self.years = years
            self.expectedPrice = expectedPrice
            self.contactInformation = contactInformation
            self.languageCode = languageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenewQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Renew: Hashable, Sendable, JSON.Coded {
        public var years: Double
        @Named("expectedPrice")
        public var expectedPrice: Double
        @Named("contactInformation")
        public var contactInformation: VercelContracts5.V1.Registrar.Domains.Request.Renew.ContactInformation?

        public init(years: Double, expectedPrice: Double, contactInformation: VercelContracts5.V1.Registrar.Domains.Request.Renew.ContactInformation? = nil) {
            self.years = years
            self.expectedPrice = expectedPrice
            self.contactInformation = contactInformation
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyDomain: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("_links")
        public var links: [String: VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain.Links]

        public init(orderId: String, links: [String: VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain.Links]) {
            self.orderId = orderId
            self.links = links
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Renew: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("_links")
        public var links: [String: VercelContracts5.V1.Registrar.Domains.Reply.Renew.Links]

        public init(orderId: String, links: [String: VercelContracts5.V1.Registrar.Domains.Reply.Renew.Links]) {
            self.orderId = orderId
            self.links = links
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Request.BuyDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactInformation: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        public var email: String
        public var phone: String
        public var address1: String
        public var city: String
        public var state: String
        public var zip: String
        public var country: String
        public var address2: String?
        @Named("companyName")
        public var companyName: String?
        public var fax: String?
        public var additional: [String: [String: String]]?

        public init(
            firstName: String,
            lastName: String,
            email: String,
            phone: String,
            address1: String,
            city: String,
            state: String,
            zip: String,
            country: String,
            address2: String? = nil,
            companyName: String? = nil,
            fax: String? = nil,
            additional: [String: [String: String]]? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.phone = phone
            self.address1 = address1
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
            self.address2 = address2
            self.companyName = companyName
            self.fax = fax
            self.additional = additional
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain.Links.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain.Links {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var method: VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain.Links.Method

        public init(href: String, method: VercelContracts5.V1.Registrar.Domains.Reply.BuyDomain.Links.Method) {
            self.href = href
            self.method = method
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Request.Renew {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactInformation: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        public var email: String
        public var phone: String
        public var address1: String
        public var city: String
        public var state: String
        public var zip: String
        public var country: String
        public var address2: String?
        @Named("companyName")
        public var companyName: String?
        public var fax: String?

        public init(
            firstName: String,
            lastName: String,
            email: String,
            phone: String,
            address1: String,
            city: String,
            state: String,
            zip: String,
            country: String,
            address2: String? = nil,
            companyName: String? = nil,
            fax: String? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.phone = phone
            self.address1 = address1
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
            self.address2 = address2
            self.companyName = companyName
            self.fax = fax
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Reply.Renew.Links.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Reply.Renew.Links {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Reply.Renew {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var method: VercelContracts5.V1.Registrar.Domains.Reply.Renew.Links.Method

        public init(href: String, method: VercelContracts5.V1.Registrar.Domains.Reply.Renew.Links.Method) {
            self.href = href
            self.method = method
        }
    }
}
