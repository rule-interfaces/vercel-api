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
public import Vercel_Types_3

extension VercelContracts2.V1.Registrar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func get(orderId: String, _ query: VercelContracts2.V1.Registrar.Orders.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.Registrar.Orders.Reply.Get
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders: HTTP.Interface {}

extension VercelContracts2.V1.Registrar.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/orders"
        \.orderId
        HTTP.Query.form(VercelContracts2.V1.Registrar.Orders.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.Registrar.Orders {
    public enum Request {}
}

extension VercelContracts2.V1.Registrar.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders {
    public enum Reply {}
}

extension VercelContracts2.V1.Registrar.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        public var domains: [VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains]
        public var status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Status
        public var error: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error?

        public init(
            orderId: String,
            domains: [VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains],
            status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Status,
            error: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error? = nil
        ) {
            self.orderId = orderId
            self.domains = domains
            self.status = status
            self.error = error
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.PurchaseType {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "completed": .completed
            case "failed": .failed
            case "refunded": .refunded
            case "refund-failed": .refundFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .failed: "failed"
        case .refunded: "refunded"
        case .refundFailed: "refund-failed"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase {
    public enum PurchaseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case purchase
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case refunded
        case refundFailed
        case other(String)
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.PurchaseType {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "completed": .completed
            case "failed": .failed
            case "refunded": .refunded
            case "refund-failed": .refundFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .failed: "failed"
        case .refunded: "refunded"
        case .refundFailed: "refund-failed"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal {
    public enum PurchaseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case renewal
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case refunded
        case refundFailed
        case other(String)
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.PurchaseType {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "completed": .completed
            case "failed": .failed
            case "refunded": .refunded
            case "refund-failed": .refundFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .failed: "failed"
        case .refunded: "refunded"
        case .refundFailed: "refund-failed"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer {
    public enum PurchaseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transfer
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case refunded
        case refundFailed
        case other(String)
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["purchaseType"] == .string("purchase") { return .purchase(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.coder.parse(json: json)) }
                if json.isObject && json["purchaseType"] == .string("transfer") { return .transfer(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.coder.parse(json: json)) }
                if json.isObject && json["purchaseType"] == .string("renewal") { return .renewal(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .purchase(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.coder.json(value)
                case .renewal(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.coder.json(value)
                case .transfer(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purchase: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public let purchaseType: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.PurchaseType
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("domainName")
        public var domainName: String
        public var status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status
        public var price: Double
        public var error: Vercel.Error?

        public init(autoRenew: Bool, years: Double, domainName: String, status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status, price: Double, error: Vercel.Error? = nil) {
            self.autoRenew = autoRenew
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
            self.purchaseType = .purchase
        }

        private init(
            purchaseType: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.PurchaseType,
            autoRenew: Bool,
            years: Double,
            domainName: String,
            status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status,
            price: Double,
            error: Vercel.Error?
        ) {
            self.purchaseType = purchaseType
            self.autoRenew = autoRenew
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Renewal: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public let purchaseType: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.PurchaseType
        public var years: Double
        @Named("domainName")
        public var domainName: String
        public var status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status
        public var price: Double
        public var error: Vercel.Error?

        public init(years: Double, domainName: String, status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status, price: Double, error: Vercel.Error? = nil) {
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
            self.purchaseType = .renewal
        }

        private init(
            purchaseType: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.PurchaseType,
            years: Double,
            domainName: String,
            status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status,
            price: Double,
            error: Vercel.Error?
        ) {
            self.purchaseType = purchaseType
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public let purchaseType: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.PurchaseType
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("domainName")
        public var domainName: String
        public var status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status
        public var price: Double
        public var error: Vercel.Error?

        public init(autoRenew: Bool, years: Double, domainName: String, status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status, price: Double, error: Vercel.Error? = nil) {
            self.autoRenew = autoRenew
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
            self.purchaseType = .transfer
        }

        private init(
            purchaseType: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.PurchaseType,
            autoRenew: Bool,
            years: Double,
            domainName: String,
            status: VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status,
            price: Double,
            error: Vercel.Error?
        ) {
            self.purchaseType = purchaseType
            self.autoRenew = autoRenew
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "purchasing": .purchasing
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .purchasing: "purchasing"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Code {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details.Reason {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationRequired = "authentication-required"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentFailed = "payment-failed"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public let reason: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details.Reason

        public init() {
            self.reason = .authenticationRequired
        }

        private init(reason: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details.Reason) {
            self.reason = reason
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.Code {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retryLater = "retry-later"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Code {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tlds: Hashable, Sendable, JSON.Coded {
        @Named("tldName")
        public var tldName: String
        @Named("endsAt")
        public var endsAt: String

        public init(tldName: String, endsAt: String) {
            self.tldName = tldName
            self.endsAt = endsAt
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tldOutage = "tld-outage"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var tlds: [VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details.Tlds]

        public init(tlds: [VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details.Tlds]) {
            self.tlds = tlds
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Code {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case priceMismatch = "price-mismatch"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("expectedPrice")
        public var expectedPrice: Double
        @Named("actualPrice")
        public var actualPrice: Double?

        public init(expectedPrice: Double, actualPrice: Double? = nil) {
            self.expectedPrice = expectedPrice
            self.actualPrice = actualPrice
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.Code {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unexpectedError = "unexpected-error"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claimsRequired = "claims-required"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var message: String
        @Named("domainNames")
        public var domainNames: [String]

        public init(message: String, domainNames: [String]) {
            self.message = message
            self.domainNames = domainNames
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.Code {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainMismatch = "domain-mismatch"
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("tld-outage") { return .tldOutage(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("price-mismatch") {
                    return .priceMismatch(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("claims-required") {
                    return .claimsRequired(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("payment-failed") {
                    return .paymentFailed(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("retry-later") { return .retryLater(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("unexpected-error") {
                    return .unexpectedError(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("domain-mismatch") {
                    return .domainMismatch(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentFailed(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.coder.json(value)
                case .retryLater(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.coder.json(value)
                case .tldOutage(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.coder.json(value)
                case .priceMismatch(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.coder.json(value)
                case .unexpectedError(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.coder.json(value)
                case .claimsRequired(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.coder.json(value)
                case .domainMismatch(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFailed: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Code
        public var details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details?

        public init(details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details? = nil) {
            self.details = details
            self.code = .paymentFailed
        }

        private init(code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Code, details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details?) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryLater: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.Code

        public init() {
            self.code = .retryLater
        }

        private init(code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.Code) {
            self.code = code
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TldOutage: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Code
        public var details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details

        public init(details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details) {
            self.details = details
            self.code = .tldOutage
        }

        private init(code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Code, details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceMismatch: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Code
        public var details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Details

        public init(details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Details) {
            self.details = details
            self.code = .priceMismatch
        }

        private init(code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Code, details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnexpectedError: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.Code

        public init() {
            self.code = .unexpectedError
        }

        private init(code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.Code) {
            self.code = code
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimsRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Code
        public var details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Details

        public init(details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Details) {
            self.details = details
            self.code = .claimsRequired
        }

        private init(code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Code, details: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainMismatch: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.Code

        public init() {
            self.code = .domainMismatch
        }

        private init(code: VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.Code) {
            self.code = code
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["code"]) { return .object(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case paymentFailed(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed)
        indirect case retryLater(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater)
        indirect case tldOutage(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage)
        indirect case priceMismatch(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch)
        indirect case unexpectedError(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError)
        indirect case claimsRequired(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired)
        indirect case domainMismatch(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get.Error {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var details: JSON?

        public init(code: String, details: JSON? = nil) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get {
    public enum Domains: Hashable, Sendable, JSON.Coded {
        indirect case purchase(VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Purchase)
        indirect case renewal(VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Renewal)
        indirect case transfer(VercelContracts2.V1.Registrar.Orders.Reply.Get.Domains.Transfer)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case purchasing
        case completed
        case failed
        case other(String)
    }
}

extension VercelContracts2.V1.Registrar.Orders.Reply.Get {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.`Any`)
        indirect case object(VercelContracts2.V1.Registrar.Orders.Reply.Get.Error.Object)
        case other(JSON)
    }
}
