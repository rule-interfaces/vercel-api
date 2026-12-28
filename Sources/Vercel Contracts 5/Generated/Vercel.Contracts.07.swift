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
    public struct Transfer: Transfer.Interface, Sendable {
        public protocol Interface {
            func get(domain: String, _ query: VercelContracts5.V1.Registrar.Domains.Transfer.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Get
            func create(
                domain: String,
                _ query: VercelContracts5.V1.Registrar.Domains.Transfer.Request.CreateQuery,
                _ request: VercelContracts5.V1.Registrar.Domains.Transfer.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/domains"
        \.domain
        "transfer"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Transfer.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/registrar/domains"
        \.domain
        "transfer"
        HTTP.Query.form(VercelContracts5.V1.Registrar.Domains.Transfer.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.Registrar.Domains.Transfer.Request.Create.self)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authCode")
        public var authCode: String
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("expectedPrice")
        public var expectedPrice: Double
        @Named("contactInformation")
        public var contactInformation: VercelContracts5.V1.Registrar.Domains.Transfer.Request.Create.ContactInformation

        public init(authCode: String, autoRenew: Bool, years: Double, expectedPrice: Double, contactInformation: VercelContracts5.V1.Registrar.Domains.Transfer.Request.Create.ContactInformation) {
            self.authCode = authCode
            self.autoRenew = autoRenew
            self.years = years
            self.expectedPrice = expectedPrice
            self.contactInformation = contactInformation
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Get.Status

        public init(status: VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Get.Status) {
            self.status = status
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        @Named("_links")
        public var links: [String: VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create.Links]

        public init(orderId: String, links: [String: VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create.Links]) {
            self.orderId = orderId
            self.links = links
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "canceled_pending_refund": .canceledPendingRefund
            case "completed": .completed
            case "created": .created
            case "failed": .failed
            case "pending": .pending
            case "pending_insert": .pendingInsert
            case "pending_new_auth_code": .pendingNewAuthCode
            case "pending_transfer": .pendingTransfer
            case "pending_unlock": .pendingUnlock
            case "pending_registry_unlock": .pendingRegistryUnlock
            case "rejected": .rejected
            case "submitting_transfer": .submittingTransfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .canceledPendingRefund: "canceled_pending_refund"
        case .completed: "completed"
        case .created: "created"
        case .failed: "failed"
        case .pending: "pending"
        case .pendingInsert: "pending_insert"
        case .pendingNewAuthCode: "pending_new_auth_code"
        case .pendingTransfer: "pending_transfer"
        case .pendingUnlock: "pending_unlock"
        case .pendingRegistryUnlock: "pending_registry_unlock"
        case .rejected: "rejected"
        case .submittingTransfer: "submitting_transfer"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case canceledPendingRefund
        case completed
        case created
        case failed
        case pending
        case pendingInsert
        case pendingNewAuthCode
        case pendingTransfer
        case pendingUnlock
        case pendingRegistryUnlock
        case rejected
        case submittingTransfer
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Request.Create {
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

extension VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create.Links.Method {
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

extension VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create.Links {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var method: VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create.Links.Method

        public init(href: String, method: VercelContracts5.V1.Registrar.Domains.Transfer.Reply.Create.Links.Method) {
            self.href = href
            self.method = method
        }
    }
}
