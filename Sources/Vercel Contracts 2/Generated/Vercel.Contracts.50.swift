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
    public struct Buy: Buy.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts2.V1.Registrar.Domains.Buy.Request.CreateQuery,
                _ request: VercelContracts2.V1.Registrar.Domains.Buy.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.BuySingleDomainReply
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Buy: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Domains.Buy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains/buy"
        HTTP.Query.form(VercelContracts2.V1.Registrar.Domains.Buy.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Registrar.Domains.Buy.Request.Create.self)
    }
}

extension VercelContracts2.V1.Registrar.Domains.Buy {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Domains.Buy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Buy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [VercelContracts2.V1.Registrar.Domains.Buy.Request.Create.Domains]
        @Named("contactInformation")
        public var contactInformation: Vercel.ContactInformation

        public init(domains: [VercelContracts2.V1.Registrar.Domains.Buy.Request.Create.Domains], contactInformation: Vercel.ContactInformation) {
            self.domains = domains
            self.contactInformation = contactInformation
        }
    }
}

extension VercelContracts2.V1.Registrar.Domains.Buy.Request.Create {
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
