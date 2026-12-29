import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plans: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        @Named("paymentMethodRequired")
        public var paymentMethodRequired: Bool
        public var scope: Vercel.Plans.Scope
        public var type: Vercel.Plans.TypeValue
        public var cost: String?
        public var details: [Vercel.Details2]?
        public var disabled: Bool?
        @Named("disabledReason")
        public var disabledReason: String?
        @Named("effectiveDate")
        public var effectiveDate: String?
        @Named("highlightedDetails")
        public var highlightedDetails: [Vercel.Details2]?
        @Named("initialCharge")
        public var initialCharge: String?
        @Named("maximumAmount")
        public var maximumAmount: String?
        @Named("maximumAmountAutoPurchasePerPeriod")
        public var maximumAmountAutoPurchasePerPeriod: String?
        @Named("minimumAmount")
        public var minimumAmount: String?
        @Named("preauthorizationAmount")
        public var preauthorizationAmount: Double?
        public var quote: [Vercel.Plans.Quote]?

        public init(
            description: String,
            id: String,
            name: String,
            paymentMethodRequired: Bool,
            scope: Vercel.Plans.Scope,
            type: Vercel.Plans.TypeValue,
            cost: String? = nil,
            details: [Vercel.Details2]? = nil,
            disabled: Bool? = nil,
            disabledReason: String? = nil,
            effectiveDate: String? = nil,
            highlightedDetails: [Vercel.Details2]? = nil,
            initialCharge: String? = nil,
            maximumAmount: String? = nil,
            maximumAmountAutoPurchasePerPeriod: String? = nil,
            minimumAmount: String? = nil,
            preauthorizationAmount: Double? = nil,
            quote: [Vercel.Plans.Quote]? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.paymentMethodRequired = paymentMethodRequired
            self.scope = scope
            self.type = type
            self.cost = cost
            self.details = details
            self.disabled = disabled
            self.disabledReason = disabledReason
            self.effectiveDate = effectiveDate
            self.highlightedDetails = highlightedDetails
            self.initialCharge = initialCharge
            self.maximumAmount = maximumAmount
            self.maximumAmountAutoPurchasePerPeriod = maximumAmountAutoPurchasePerPeriod
            self.minimumAmount = minimumAmount
            self.preauthorizationAmount = preauthorizationAmount
            self.quote = quote
        }
    }
}

extension Vercel.Plans.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installation": .installation
            case "resource": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installation: "installation"
        case .resource: "resource"
        case .other(let value): value
        }
    }
}

extension Vercel.Plans.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prepayment": .prepayment
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prepayment: "prepayment"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension Vercel.Plans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quote: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var line: String

        public init(amount: String, line: String) {
            self.amount = amount
            self.line = line
        }
    }
}

extension Vercel.Plans {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installation
        case resource
        case other(String)
    }
}

extension Vercel.Plans {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepayment
        case subscription
        case other(String)
    }
}
