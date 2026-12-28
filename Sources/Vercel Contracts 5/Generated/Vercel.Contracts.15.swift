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
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            func get(orderId: String, _ query: VercelContracts5.V1.Registrar.Orders.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.Registrar.Orders.Reply.Get
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders: HTTP.Interface {}

extension VercelContracts5.V1.Registrar.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/registrar/orders"
        \.orderId
        HTTP.Query.form(VercelContracts5.V1.Registrar.Orders.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.Registrar.Orders {
    public enum Request {}
}

extension VercelContracts5.V1.Registrar.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?

        public init(teamId: String? = nil) {
            self.teamId = teamId
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders {
    public enum Reply {}
}

extension VercelContracts5.V1.Registrar.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String
        public var domains: [VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains]
        public var status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Status
        public var error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error?

        public init(
            orderId: String,
            domains: [VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains],
            status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Status,
            error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error? = nil
        ) {
            self.orderId = orderId
            self.domains = domains
            self.status = status
            self.error = error
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.PurchaseType {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedLanguageCode = "unsupported-language-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("detectedLanguageCode")
        public var detectedLanguageCode: String

        public init(detectedLanguageCode: String) {
            self.detectedLanguageCode = detectedLanguageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectLanguageCode = "incorrect-language-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("detectedLanguageCode")
        public var detectedLanguageCode: String

        public init(detectedLanguageCode: String) {
            self.detectedLanguageCode = detectedLanguageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClientTransferProhibited.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClientTransferProhibited {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientTransferProhibited = "client-transfer-prohibited"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectAuthCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectAuthCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectAuthCode = "incorrect-auth-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClaimsNoticeRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClaimsNoticeRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claimsNoticeRequired = "claims-notice-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cannotTransferInUntil = "cannot-transfer-in-until"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("numDaysUntilTransferrable")
        public var numDaysUntilTransferrable: Double

        public init(numDaysUntilTransferrable: Double) {
            self.numDaysUntilTransferrable = numDaysUntilTransferrable
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.AccountTransferRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.AccountTransferRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountTransferRequired = "account-transfer-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.PriceChange.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.PriceChange {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case priceChange = "price-change"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnavailableLegal.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnavailableLegal {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailableLegal = "unavailable-legal"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Details.InvalidField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "firstName": .firstName
            case "lastName": .lastName
            case "email": .email
            case "phone": .phone
            case "address1": .address1
            case "address2": .address2
            case "city": .city
            case "state": .state
            case "zip": .zip
            case "country": .country
            case "companyName": .companyName
            case "fax": .fax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstName: "firstName"
        case .lastName: "lastName"
        case .email: "email"
        case .phone: "phone"
        case .address1: "address1"
        case .address2: "address2"
        case .city: "city"
        case .state: "state"
        case .zip: "zip"
        case .country: "country"
        case .companyName: "companyName"
        case .fax: "fax"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Details {
    public enum InvalidField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstName
        case lastName
        case email
        case phone
        case address1
        case address2
        case city
        case state
        case zip
        case country
        case companyName
        case fax
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidContact = "invalid-contact"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("invalidField")
        public var invalidField: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Details.InvalidField?

        public init(invalidField: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Details.InvalidField? = nil) {
            self.invalidField = invalidField
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("unsupported-language-code") {
                    return .unsupportedLanguageCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("incorrect-language-code") {
                    return .incorrectLanguageCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("cannot-transfer-in-until") {
                    return .cannotTransferInUntil(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("invalid-contact") {
                    return .invalidContact(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("client-transfer-prohibited") {
                    return .clientTransferProhibited(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClientTransferProhibited.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("incorrect-auth-code") {
                    return .incorrectAuthCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectAuthCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("claims-notice-required") {
                    return .claimsNoticeRequired(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClaimsNoticeRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("account-transfer-required") {
                    return .accountTransferRequired(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.AccountTransferRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("price-change") {
                    return .priceChange(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.PriceChange.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("unavailable-legal") {
                    return .unavailableLegal(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnavailableLegal.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unsupportedLanguageCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.coder.json(value)
                case .incorrectLanguageCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.coder.json(value)
                case .clientTransferProhibited(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClientTransferProhibited.coder.json(value)
                case .incorrectAuthCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectAuthCode.coder.json(value)
                case .claimsNoticeRequired(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClaimsNoticeRequired.coder.json(value)
                case .cannotTransferInUntil(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.coder.json(value)
                case .accountTransferRequired(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.AccountTransferRequired.coder.json(value)
                case .priceChange(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.PriceChange.coder.json(value)
                case .unavailableLegal(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnavailableLegal.coder.json(value)
                case .invalidContact(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsupportedLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.Details) {
            self.details = details
            self.code = .unsupportedLanguageCode
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.Details) {
            self.details = details
            self.code = .incorrectLanguageCode
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTransferProhibited: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClientTransferProhibited.Code

        public init() {
            self.code = .clientTransferProhibited
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClientTransferProhibited.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectAuthCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectAuthCode.Code

        public init() {
            self.code = .incorrectAuthCode
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectAuthCode.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimsNoticeRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClaimsNoticeRequired.Code

        public init() {
            self.code = .claimsNoticeRequired
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClaimsNoticeRequired.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CannotTransferInUntil: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.Details) {
            self.details = details
            self.code = .cannotTransferInUntil
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTransferRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.AccountTransferRequired.Code

        public init() {
            self.code = .accountTransferRequired
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.AccountTransferRequired.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceChange: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.PriceChange.Code

        public init() {
            self.code = .priceChange
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.PriceChange.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnavailableLegal: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnavailableLegal.Code

        public init() {
            self.code = .unavailableLegal
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnavailableLegal.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidContact: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Details) {
            self.details = details
            self.code = .invalidContact
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["code"]) { return .object(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case unsupportedLanguageCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnsupportedLanguageCode)
        indirect case incorrectLanguageCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectLanguageCode)
        indirect case clientTransferProhibited(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClientTransferProhibited)
        indirect case incorrectAuthCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.IncorrectAuthCode)
        indirect case claimsNoticeRequired(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.ClaimsNoticeRequired)
        indirect case cannotTransferInUntil(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.CannotTransferInUntil)
        indirect case accountTransferRequired(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.AccountTransferRequired)
        indirect case priceChange(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.PriceChange)
        indirect case unavailableLegal(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.UnavailableLegal)
        indirect case invalidContact(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`.InvalidContact)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase {
    public enum PurchaseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case purchase
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case refunded
        case refundFailed
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.`Any`)
        indirect case object(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.PurchaseType {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedLanguageCode = "unsupported-language-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("detectedLanguageCode")
        public var detectedLanguageCode: String

        public init(detectedLanguageCode: String) {
            self.detectedLanguageCode = detectedLanguageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectLanguageCode = "incorrect-language-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("detectedLanguageCode")
        public var detectedLanguageCode: String

        public init(detectedLanguageCode: String) {
            self.detectedLanguageCode = detectedLanguageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClientTransferProhibited.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClientTransferProhibited {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientTransferProhibited = "client-transfer-prohibited"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectAuthCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectAuthCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectAuthCode = "incorrect-auth-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClaimsNoticeRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClaimsNoticeRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claimsNoticeRequired = "claims-notice-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cannotTransferInUntil = "cannot-transfer-in-until"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("numDaysUntilTransferrable")
        public var numDaysUntilTransferrable: Double

        public init(numDaysUntilTransferrable: Double) {
            self.numDaysUntilTransferrable = numDaysUntilTransferrable
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.AccountTransferRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.AccountTransferRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountTransferRequired = "account-transfer-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.PriceChange.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.PriceChange {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case priceChange = "price-change"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnavailableLegal.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnavailableLegal {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailableLegal = "unavailable-legal"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Details.InvalidField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "firstName": .firstName
            case "lastName": .lastName
            case "email": .email
            case "phone": .phone
            case "address1": .address1
            case "address2": .address2
            case "city": .city
            case "state": .state
            case "zip": .zip
            case "country": .country
            case "companyName": .companyName
            case "fax": .fax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstName: "firstName"
        case .lastName: "lastName"
        case .email: "email"
        case .phone: "phone"
        case .address1: "address1"
        case .address2: "address2"
        case .city: "city"
        case .state: "state"
        case .zip: "zip"
        case .country: "country"
        case .companyName: "companyName"
        case .fax: "fax"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Details {
    public enum InvalidField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstName
        case lastName
        case email
        case phone
        case address1
        case address2
        case city
        case state
        case zip
        case country
        case companyName
        case fax
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidContact = "invalid-contact"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("invalidField")
        public var invalidField: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Details.InvalidField?

        public init(invalidField: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Details.InvalidField? = nil) {
            self.invalidField = invalidField
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("unsupported-language-code") {
                    return .unsupportedLanguageCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("incorrect-language-code") {
                    return .incorrectLanguageCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("cannot-transfer-in-until") {
                    return .cannotTransferInUntil(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("invalid-contact") {
                    return .invalidContact(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("client-transfer-prohibited") {
                    return .clientTransferProhibited(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClientTransferProhibited.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("incorrect-auth-code") {
                    return .incorrectAuthCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectAuthCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("claims-notice-required") {
                    return .claimsNoticeRequired(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClaimsNoticeRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("account-transfer-required") {
                    return .accountTransferRequired(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.AccountTransferRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("price-change") {
                    return .priceChange(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.PriceChange.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("unavailable-legal") {
                    return .unavailableLegal(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnavailableLegal.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unsupportedLanguageCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.coder.json(value)
                case .incorrectLanguageCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.coder.json(value)
                case .clientTransferProhibited(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClientTransferProhibited.coder.json(value)
                case .incorrectAuthCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectAuthCode.coder.json(value)
                case .claimsNoticeRequired(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClaimsNoticeRequired.coder.json(value)
                case .cannotTransferInUntil(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.coder.json(value)
                case .accountTransferRequired(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.AccountTransferRequired.coder.json(value)
                case .priceChange(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.PriceChange.coder.json(value)
                case .unavailableLegal(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnavailableLegal.coder.json(value)
                case .invalidContact(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsupportedLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.Details) {
            self.details = details
            self.code = .unsupportedLanguageCode
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.Details) {
            self.details = details
            self.code = .incorrectLanguageCode
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTransferProhibited: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClientTransferProhibited.Code

        public init() {
            self.code = .clientTransferProhibited
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClientTransferProhibited.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectAuthCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectAuthCode.Code

        public init() {
            self.code = .incorrectAuthCode
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectAuthCode.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimsNoticeRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClaimsNoticeRequired.Code

        public init() {
            self.code = .claimsNoticeRequired
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClaimsNoticeRequired.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CannotTransferInUntil: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.Details) {
            self.details = details
            self.code = .cannotTransferInUntil
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTransferRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.AccountTransferRequired.Code

        public init() {
            self.code = .accountTransferRequired
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.AccountTransferRequired.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceChange: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.PriceChange.Code

        public init() {
            self.code = .priceChange
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.PriceChange.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnavailableLegal: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnavailableLegal.Code

        public init() {
            self.code = .unavailableLegal
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnavailableLegal.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidContact: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Details) {
            self.details = details
            self.code = .invalidContact
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["code"]) { return .object(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case unsupportedLanguageCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnsupportedLanguageCode)
        indirect case incorrectLanguageCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectLanguageCode)
        indirect case clientTransferProhibited(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClientTransferProhibited)
        indirect case incorrectAuthCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.IncorrectAuthCode)
        indirect case claimsNoticeRequired(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.ClaimsNoticeRequired)
        indirect case cannotTransferInUntil(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.CannotTransferInUntil)
        indirect case accountTransferRequired(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.AccountTransferRequired)
        indirect case priceChange(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.PriceChange)
        indirect case unavailableLegal(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.UnavailableLegal)
        indirect case invalidContact(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`.InvalidContact)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal {
    public enum PurchaseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case renewal
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case refunded
        case refundFailed
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.`Any`)
        indirect case object(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.PurchaseType {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedLanguageCode = "unsupported-language-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("detectedLanguageCode")
        public var detectedLanguageCode: String

        public init(detectedLanguageCode: String) {
            self.detectedLanguageCode = detectedLanguageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectLanguageCode = "incorrect-language-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("detectedLanguageCode")
        public var detectedLanguageCode: String

        public init(detectedLanguageCode: String) {
            self.detectedLanguageCode = detectedLanguageCode
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClientTransferProhibited.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClientTransferProhibited {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientTransferProhibited = "client-transfer-prohibited"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectAuthCode.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectAuthCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectAuthCode = "incorrect-auth-code"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClaimsNoticeRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClaimsNoticeRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claimsNoticeRequired = "claims-notice-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cannotTransferInUntil = "cannot-transfer-in-until"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("numDaysUntilTransferrable")
        public var numDaysUntilTransferrable: Double

        public init(numDaysUntilTransferrable: Double) {
            self.numDaysUntilTransferrable = numDaysUntilTransferrable
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.AccountTransferRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.AccountTransferRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountTransferRequired = "account-transfer-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.PriceChange.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.PriceChange {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case priceChange = "price-change"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnavailableLegal.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnavailableLegal {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailableLegal = "unavailable-legal"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Details.InvalidField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "firstName": .firstName
            case "lastName": .lastName
            case "email": .email
            case "phone": .phone
            case "address1": .address1
            case "address2": .address2
            case "city": .city
            case "state": .state
            case "zip": .zip
            case "country": .country
            case "companyName": .companyName
            case "fax": .fax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstName: "firstName"
        case .lastName: "lastName"
        case .email: "email"
        case .phone: "phone"
        case .address1: "address1"
        case .address2: "address2"
        case .city: "city"
        case .state: "state"
        case .zip: "zip"
        case .country: "country"
        case .companyName: "companyName"
        case .fax: "fax"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Details {
    public enum InvalidField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstName
        case lastName
        case email
        case phone
        case address1
        case address2
        case city
        case state
        case zip
        case country
        case companyName
        case fax
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidContact = "invalid-contact"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("invalidField")
        public var invalidField: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Details.InvalidField?

        public init(invalidField: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Details.InvalidField? = nil) {
            self.invalidField = invalidField
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("unsupported-language-code") {
                    return .unsupportedLanguageCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("incorrect-language-code") {
                    return .incorrectLanguageCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("cannot-transfer-in-until") {
                    return .cannotTransferInUntil(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("invalid-contact") {
                    return .invalidContact(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("client-transfer-prohibited") {
                    return .clientTransferProhibited(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClientTransferProhibited.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("incorrect-auth-code") {
                    return .incorrectAuthCode(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectAuthCode.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("claims-notice-required") {
                    return .claimsNoticeRequired(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClaimsNoticeRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("account-transfer-required") {
                    return .accountTransferRequired(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.AccountTransferRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("price-change") {
                    return .priceChange(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.PriceChange.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("unavailable-legal") {
                    return .unavailableLegal(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnavailableLegal.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unsupportedLanguageCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.coder.json(value)
                case .incorrectLanguageCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.coder.json(value)
                case .clientTransferProhibited(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClientTransferProhibited.coder.json(value)
                case .incorrectAuthCode(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectAuthCode.coder.json(value)
                case .claimsNoticeRequired(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClaimsNoticeRequired.coder.json(value)
                case .cannotTransferInUntil(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.coder.json(value)
                case .accountTransferRequired(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.AccountTransferRequired.coder.json(value)
                case .priceChange(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.PriceChange.coder.json(value)
                case .unavailableLegal(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnavailableLegal.coder.json(value)
                case .invalidContact(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsupportedLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.Details) {
            self.details = details
            self.code = .unsupportedLanguageCode
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.Details) {
            self.details = details
            self.code = .incorrectLanguageCode
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTransferProhibited: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClientTransferProhibited.Code

        public init() {
            self.code = .clientTransferProhibited
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClientTransferProhibited.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectAuthCode: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectAuthCode.Code

        public init() {
            self.code = .incorrectAuthCode
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectAuthCode.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimsNoticeRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClaimsNoticeRequired.Code

        public init() {
            self.code = .claimsNoticeRequired
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClaimsNoticeRequired.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CannotTransferInUntil: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.Details) {
            self.details = details
            self.code = .cannotTransferInUntil
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTransferRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.AccountTransferRequired.Code

        public init() {
            self.code = .accountTransferRequired
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.AccountTransferRequired.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceChange: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.PriceChange.Code

        public init() {
            self.code = .priceChange
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.PriceChange.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnavailableLegal: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnavailableLegal.Code

        public init() {
            self.code = .unavailableLegal
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnavailableLegal.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidContact: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Details) {
            self.details = details
            self.code = .invalidContact
        }

        private init(
            code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Code,
            details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact.Details
        ) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["code"]) { return .object(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case unsupportedLanguageCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnsupportedLanguageCode)
        indirect case incorrectLanguageCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectLanguageCode)
        indirect case clientTransferProhibited(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClientTransferProhibited)
        indirect case incorrectAuthCode(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.IncorrectAuthCode)
        indirect case claimsNoticeRequired(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.ClaimsNoticeRequired)
        indirect case cannotTransferInUntil(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.CannotTransferInUntil)
        indirect case accountTransferRequired(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.AccountTransferRequired)
        indirect case priceChange(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.PriceChange)
        indirect case unavailableLegal(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.UnavailableLegal)
        indirect case invalidContact(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`.InvalidContact)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer {
    public enum PurchaseType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transfer
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case refunded
        case refundFailed
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.`Any`)
        indirect case object(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error.Object)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["purchaseType"] == .string("purchase") { return .purchase(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.coder.parse(json: json)) }
                if json.isObject && json["purchaseType"] == .string("transfer") { return .transfer(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.coder.parse(json: json)) }
                if json.isObject && json["purchaseType"] == .string("renewal") { return .renewal(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .purchase(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.coder.json(value)
                case .renewal(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.coder.json(value)
                case .transfer(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purchase: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public let purchaseType: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.PurchaseType
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("domainName")
        public var domainName: String
        public var status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status
        public var price: Double
        public var error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error?

        public init(
            autoRenew: Bool,
            years: Double,
            domainName: String,
            status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status,
            price: Double,
            error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error? = nil
        ) {
            self.autoRenew = autoRenew
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
            self.purchaseType = .purchase
        }

        private init(
            purchaseType: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.PurchaseType,
            autoRenew: Bool,
            years: Double,
            domainName: String,
            status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Status,
            price: Double,
            error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase.Error?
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Renewal: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public let purchaseType: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.PurchaseType
        public var years: Double
        @Named("domainName")
        public var domainName: String
        public var status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status
        public var price: Double
        public var error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error?

        public init(
            years: Double,
            domainName: String,
            status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status,
            price: Double,
            error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error? = nil
        ) {
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
            self.purchaseType = .renewal
        }

        private init(
            purchaseType: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.PurchaseType,
            years: Double,
            domainName: String,
            status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Status,
            price: Double,
            error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal.Error?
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        @Named("purchaseType")
        public let purchaseType: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.PurchaseType
        @Named("autoRenew")
        public var autoRenew: Bool
        public var years: Double
        @Named("domainName")
        public var domainName: String
        public var status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status
        public var price: Double
        public var error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error?

        public init(
            autoRenew: Bool,
            years: Double,
            domainName: String,
            status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status,
            price: Double,
            error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error? = nil
        ) {
            self.autoRenew = autoRenew
            self.years = years
            self.domainName = domainName
            self.status = status
            self.price = price
            self.error = error
            self.purchaseType = .transfer
        }

        private init(
            purchaseType: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.PurchaseType,
            autoRenew: Bool,
            years: Double,
            domainName: String,
            status: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Status,
            price: Double,
            error: VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer.Error?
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Status {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details.Reason {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details {
    public enum Reason: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationRequired = "authentication-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentFailed = "payment-failed"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public let reason: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details.Reason

        public init() {
            self.reason = .authenticationRequired
        }

        private init(reason: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details.Reason) {
            self.reason = reason
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retryLater = "retry-later"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tldOutage = "tld-outage"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var tlds: [VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details.Tlds]

        public init(tlds: [VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details.Tlds]) {
            self.tlds = tlds
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case priceMismatch = "price-mismatch"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unexpectedError = "unexpected-error"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claimsRequired = "claims-required"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.Code {
    public var description: String { rawValue }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainMismatch = "domain-mismatch"
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("tld-outage") { return .tldOutage(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("price-mismatch") {
                    return .priceMismatch(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("claims-required") {
                    return .claimsRequired(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("payment-failed") {
                    return .paymentFailed(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("retry-later") { return .retryLater(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("unexpected-error") {
                    return .unexpectedError(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.coder.parse(json: json))
                }
                if json.isObject && json["code"] == .string("domain-mismatch") {
                    return .domainMismatch(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .paymentFailed(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.coder.json(value)
                case .retryLater(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.coder.json(value)
                case .tldOutage(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.coder.json(value)
                case .priceMismatch(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.coder.json(value)
                case .unexpectedError(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.coder.json(value)
                case .claimsRequired(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.coder.json(value)
                case .domainMismatch(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFailed: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details?

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details? = nil) {
            self.details = details
            self.code = .paymentFailed
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Code, details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed.Details?) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryLater: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.Code

        public init() {
            self.code = .retryLater
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TldOutage: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details) {
            self.details = details
            self.code = .tldOutage
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Code, details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceMismatch: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Details) {
            self.details = details
            self.code = .priceMismatch
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Code, details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnexpectedError: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.Code

        public init() {
            self.code = .unexpectedError
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimsRequired: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Code
        public var details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Details

        public init(details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Details) {
            self.details = details
            self.code = .claimsRequired
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Code, details: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainMismatch: Hashable, Sendable, JSON.Coded {
        public let code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.Code

        public init() {
            self.code = .domainMismatch
        }

        private init(code: VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch.Code) {
            self.code = code
        }
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["code"]) { return .object(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.coder.json(value)
                case .object(let value): try VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case paymentFailed(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PaymentFailed)
        indirect case retryLater(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.RetryLater)
        indirect case tldOutage(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.TldOutage)
        indirect case priceMismatch(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.PriceMismatch)
        indirect case unexpectedError(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.UnexpectedError)
        indirect case claimsRequired(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.ClaimsRequired)
        indirect case domainMismatch(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`.DomainMismatch)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get.Error {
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

extension VercelContracts5.V1.Registrar.Orders.Reply.Get {
    public enum Domains: Hashable, Sendable, JSON.Coded {
        indirect case purchase(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Purchase)
        indirect case renewal(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Renewal)
        indirect case transfer(VercelContracts5.V1.Registrar.Orders.Reply.Get.Domains.Transfer)
        case other(JSON)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case purchasing
        case completed
        case failed
        case other(String)
    }
}

extension VercelContracts5.V1.Registrar.Orders.Reply.Get {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case any(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.`Any`)
        indirect case object(VercelContracts5.V1.Registrar.Orders.Reply.Get.Error.Object)
        case other(JSON)
    }
}
