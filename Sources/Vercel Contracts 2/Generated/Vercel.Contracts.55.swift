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

extension VercelContracts2.V1.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var search: VercelContracts2.V1.Registrar.Domains.Search { get }
            var availability: VercelContracts2.V1.Registrar.Domains.Availability { get }
            var price: VercelContracts2.V1.Registrar.Domains.Price { get }
            var contactInfo: VercelContracts2.V1.Registrar.Domains.ContactInfo { get }
            var authCode: VercelContracts2.V1.Registrar.Domains.AuthCode { get }
            var buy: VercelContracts2.V1.Registrar.Domains.Buy { get }
            var transfer: VercelContracts2.V1.Registrar.Domains.Transfer { get }
            var autoRenew: VercelContracts2.V1.Registrar.Domains.AutoRenew { get }
            var nameservers: VercelContracts2.V1.Registrar.Domains.Nameservers { get }
            var contactVerification: VercelContracts2.V1.Registrar.Domains.ContactVerification { get }
            func buyDomain(
                domain: String,
                _ query: VercelContracts2.V1.Registrar.Domains.Request.BuyDomainQuery,
                _ request: VercelContracts2.V1.Registrar.Domains.Request.BuyDomain
            ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply
            func renew(
                domain: String,
                _ query: VercelContracts2.V1.Registrar.Domains.Request.RenewQuery,
                _ request: VercelContracts2.V1.Registrar.Domains.Request.Renew
            ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Domains.BuyDomain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains"
        \.domain
        "buy"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.Request.BuyDomainQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Registrar.Domains.Request.BuyDomain.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Renew: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains"
        \.domain
        "renew"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.Request.RenewQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Registrar.Domains.Request.Renew.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BuyDomainQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyDomain: Hashable, Sendable, JSON.Coded {
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("expectedPrice")
        public var expectedPrice: Double
        @Named("contactInformation")
        public var contactInformation: Vercel.ContactInformation
        @Named("languageCode")
        public var languageCode: String?

        public init(autoRenew: Bool, years: Double, expectedPrice: Double, contactInformation: Vercel.ContactInformation, languageCode: String? = nil) {
            self.autoRenew = autoRenew
            self.years = years
            self.expectedPrice = expectedPrice
            self.contactInformation = contactInformation
            self.languageCode = languageCode
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenewQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Renew: Hashable, Sendable, JSON.Coded {
        public var years: Double
        @Named("expectedPrice")
        public var expectedPrice: Double
        @Named("contactInformation")
        public var contactInformation: Vercel.ContactInformation2?

        public init(years: Double, expectedPrice: Double, contactInformation: Vercel.ContactInformation2? = nil) {
            self.years = years
            self.expectedPrice = expectedPrice
            self.contactInformation = contactInformation
        }
    }
}
