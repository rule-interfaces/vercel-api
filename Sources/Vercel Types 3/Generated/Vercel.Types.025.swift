import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case any(Vercel.Error.`Any`)
        indirect case object(Vercel.Error.Object)
        case other(JSON)
    }
}

extension Vercel.Error.`Any`.UnsupportedLanguageCode.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.UnsupportedLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsupportedLanguageCode = "unsupported-language-code"
    }
}

extension Vercel.Error.`Any`.IncorrectLanguageCode.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.IncorrectLanguageCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectLanguageCode = "incorrect-language-code"
    }
}

extension Vercel.Error.`Any`.ClientTransferProhibited.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.ClientTransferProhibited {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientTransferProhibited = "client-transfer-prohibited"
    }
}

extension Vercel.Error.`Any`.IncorrectAuthCode.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.IncorrectAuthCode {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incorrectAuthCode = "incorrect-auth-code"
    }
}

extension Vercel.Error.`Any`.ClaimsNoticeRequired.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.ClaimsNoticeRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case claimsNoticeRequired = "claims-notice-required"
    }
}

extension Vercel.Error.`Any`.CannotTransferInUntil.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.CannotTransferInUntil {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cannotTransferInUntil = "cannot-transfer-in-until"
    }
}

extension Vercel.Error.`Any`.CannotTransferInUntil {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("numDaysUntilTransferrable")
        public var numDaysUntilTransferrable: Double

        public init(numDaysUntilTransferrable: Double) {
            self.numDaysUntilTransferrable = numDaysUntilTransferrable
        }
    }
}

extension Vercel.Error.`Any`.AccountTransferRequired.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.AccountTransferRequired {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountTransferRequired = "account-transfer-required"
    }
}

extension Vercel.Error.`Any`.PriceChange.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.PriceChange {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case priceChange = "price-change"
    }
}

extension Vercel.Error.`Any`.UnavailableLegal.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.UnavailableLegal {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailableLegal = "unavailable-legal"
    }
}

extension Vercel.Error.`Any`.InvalidContact.Code {
    public var description: String { rawValue }
}

extension Vercel.Error.`Any`.InvalidContact.Details.InvalidField {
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

extension Vercel.Error.`Any`.InvalidContact.Details {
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

extension Vercel.Error.`Any`.InvalidContact {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidContact = "invalid-contact"
    }
}

extension Vercel.Error.`Any`.InvalidContact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("invalidField")
        public var invalidField: Vercel.Error.`Any`.InvalidContact.Details.InvalidField?

        public init(invalidField: Vercel.Error.`Any`.InvalidContact.Details.InvalidField? = nil) {
            self.invalidField = invalidField
        }
    }
}

extension Vercel.Error.`Any` {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["code"] == .string("unsupported-language-code") { return .unsupportedLanguageCode(try Vercel.Error.`Any`.UnsupportedLanguageCode.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("incorrect-language-code") { return .incorrectLanguageCode(try Vercel.Error.`Any`.IncorrectLanguageCode.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("cannot-transfer-in-until") { return .cannotTransferInUntil(try Vercel.Error.`Any`.CannotTransferInUntil.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("invalid-contact") { return .invalidContact(try Vercel.Error.`Any`.InvalidContact.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("client-transfer-prohibited") { return .clientTransferProhibited(try Vercel.Error.`Any`.ClientTransferProhibited.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("incorrect-auth-code") { return .incorrectAuthCode(try Vercel.Error.`Any`.IncorrectAuthCode.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("claims-notice-required") { return .claimsNoticeRequired(try Vercel.Error.`Any`.ClaimsNoticeRequired.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("account-transfer-required") { return .accountTransferRequired(try Vercel.Error.`Any`.AccountTransferRequired.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("price-change") { return .priceChange(try Vercel.Error.`Any`.PriceChange.coder.parse(json: json)) }
                if json.isObject && json["code"] == .string("unavailable-legal") { return .unavailableLegal(try Vercel.Error.`Any`.UnavailableLegal.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unsupportedLanguageCode(let value): try Vercel.Error.`Any`.UnsupportedLanguageCode.coder.json(value)
                case .incorrectLanguageCode(let value): try Vercel.Error.`Any`.IncorrectLanguageCode.coder.json(value)
                case .clientTransferProhibited(let value): try Vercel.Error.`Any`.ClientTransferProhibited.coder.json(value)
                case .incorrectAuthCode(let value): try Vercel.Error.`Any`.IncorrectAuthCode.coder.json(value)
                case .claimsNoticeRequired(let value): try Vercel.Error.`Any`.ClaimsNoticeRequired.coder.json(value)
                case .cannotTransferInUntil(let value): try Vercel.Error.`Any`.CannotTransferInUntil.coder.json(value)
                case .accountTransferRequired(let value): try Vercel.Error.`Any`.AccountTransferRequired.coder.json(value)
                case .priceChange(let value): try Vercel.Error.`Any`.PriceChange.coder.json(value)
                case .unavailableLegal(let value): try Vercel.Error.`Any`.UnavailableLegal.coder.json(value)
                case .invalidContact(let value): try Vercel.Error.`Any`.InvalidContact.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsupportedLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.UnsupportedLanguageCode.Code
        public var details: Vercel.Details

        public init(details: Vercel.Details) {
            self.details = details
            self.code = .unsupportedLanguageCode
        }

        private init(code: Vercel.Error.`Any`.UnsupportedLanguageCode.Code, details: Vercel.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectLanguageCode: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.IncorrectLanguageCode.Code
        public var details: Vercel.Details

        public init(details: Vercel.Details) {
            self.details = details
            self.code = .incorrectLanguageCode
        }

        private init(code: Vercel.Error.`Any`.IncorrectLanguageCode.Code, details: Vercel.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTransferProhibited: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.ClientTransferProhibited.Code

        public init() {
            self.code = .clientTransferProhibited
        }

        private init(code: Vercel.Error.`Any`.ClientTransferProhibited.Code) {
            self.code = code
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncorrectAuthCode: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.IncorrectAuthCode.Code

        public init() {
            self.code = .incorrectAuthCode
        }

        private init(code: Vercel.Error.`Any`.IncorrectAuthCode.Code) {
            self.code = code
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimsNoticeRequired: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.ClaimsNoticeRequired.Code

        public init() {
            self.code = .claimsNoticeRequired
        }

        private init(code: Vercel.Error.`Any`.ClaimsNoticeRequired.Code) {
            self.code = code
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CannotTransferInUntil: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.CannotTransferInUntil.Code
        public var details: Vercel.Error.`Any`.CannotTransferInUntil.Details

        public init(details: Vercel.Error.`Any`.CannotTransferInUntil.Details) {
            self.details = details
            self.code = .cannotTransferInUntil
        }

        private init(code: Vercel.Error.`Any`.CannotTransferInUntil.Code, details: Vercel.Error.`Any`.CannotTransferInUntil.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTransferRequired: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.AccountTransferRequired.Code

        public init() {
            self.code = .accountTransferRequired
        }

        private init(code: Vercel.Error.`Any`.AccountTransferRequired.Code) {
            self.code = code
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceChange: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.PriceChange.Code

        public init() {
            self.code = .priceChange
        }

        private init(code: Vercel.Error.`Any`.PriceChange.Code) {
            self.code = code
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnavailableLegal: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.UnavailableLegal.Code

        public init() {
            self.code = .unavailableLegal
        }

        private init(code: Vercel.Error.`Any`.UnavailableLegal.Code) {
            self.code = code
        }
    }
}

extension Vercel.Error.`Any` {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidContact: Hashable, Sendable, JSON.Coded {
        public let code: Vercel.Error.`Any`.InvalidContact.Code
        public var details: Vercel.Error.`Any`.InvalidContact.Details

        public init(details: Vercel.Error.`Any`.InvalidContact.Details) {
            self.details = details
            self.code = .invalidContact
        }

        private init(code: Vercel.Error.`Any`.InvalidContact.Code, details: Vercel.Error.`Any`.InvalidContact.Details) {
            self.code = code
            self.details = details
        }
    }
}

extension Vercel.Error {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["code"]) { return .object(try Vercel.Error.Object.coder.parse(json: json)) }
                if json.isObject { return .any(try Vercel.Error.`Any`.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Vercel.Error.`Any`.coder.json(value)
                case .object(let value): try Vercel.Error.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Error {
    public enum `Any`: Hashable, Sendable, JSON.Coded {
        indirect case unsupportedLanguageCode(Vercel.Error.`Any`.UnsupportedLanguageCode)
        indirect case incorrectLanguageCode(Vercel.Error.`Any`.IncorrectLanguageCode)
        indirect case clientTransferProhibited(Vercel.Error.`Any`.ClientTransferProhibited)
        indirect case incorrectAuthCode(Vercel.Error.`Any`.IncorrectAuthCode)
        indirect case claimsNoticeRequired(Vercel.Error.`Any`.ClaimsNoticeRequired)
        indirect case cannotTransferInUntil(Vercel.Error.`Any`.CannotTransferInUntil)
        indirect case accountTransferRequired(Vercel.Error.`Any`.AccountTransferRequired)
        indirect case priceChange(Vercel.Error.`Any`.PriceChange)
        indirect case unavailableLegal(Vercel.Error.`Any`.UnavailableLegal)
        indirect case invalidContact(Vercel.Error.`Any`.InvalidContact)
        case other(JSON)
    }
}

extension Vercel.Error {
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
