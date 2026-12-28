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
    public struct Buy: Buy.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts5.V1.Registrar.Domains.Buy.Request.CreateQuery,
                _ request: VercelContracts5.V1.Registrar.Domains.Buy.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Buy: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Domains.Buy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains/buy"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Buy.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Registrar.Domains.Buy.Request.Create.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Buy {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Domains.Buy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Buy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [VercelContracts5.V1.Registrar.Domains.Buy.Request.Create.Domains]
        @Named("contactInformation")
        public var contactInformation: VercelContracts5.V1.Registrar.Domains.Buy.Request.Create.ContactInformation

        public init(domains: [VercelContracts5.V1.Registrar.Domains.Buy.Request.Create.Domains], contactInformation: VercelContracts5.V1.Registrar.Domains.Buy.Request.Create.ContactInformation) {
            self.domains = domains
            self.contactInformation = contactInformation
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Buy {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Domains.Buy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("_links")
        public var links: [String: VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create.Links]

        public init(orderId: String, links: [String: VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create.Links]) {
            self.orderId = orderId
            self.links = links
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Buy.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        @Named("domainName")
        public var domainName: String
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("expectedPrice")
        public var expectedPrice: Double
        @Named("languageCode")
        public var languageCode: String?

        public init(domainName: String, autoRenew: Bool, years: Double, expectedPrice: Double, languageCode: String? = nil) {
            self.domainName = domainName
            self.autoRenew = autoRenew
            self.years = years
            self.expectedPrice = expectedPrice
            self.languageCode = languageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Buy.Request.Create {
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

extension VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create.Links.Method {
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

extension VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create.Links {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var method: VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create.Links.Method

        public init(href: String, method: VercelContracts5.V1.Registrar.Domains.Buy.Reply.Create.Links.Method) {
            self.href = href
            self.method = method
        }
    }
}
