import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlan: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Vercel.BillingPlan.TypeValue
        public var name: String
        public var description: String?
        @Named("paymentMethodRequired")
        public var paymentMethodRequired: Bool?
        public var cost: String?
        public var details: [Vercel.Details3]?
        @Named("highlightedDetails")
        public var highlightedDetails: [Vercel.Details3]?
        @Named("effectiveDate")
        public var effectiveDate: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            type: Vercel.BillingPlan.TypeValue,
            name: String,
            description: String? = nil,
            paymentMethodRequired: Bool? = nil,
            cost: String? = nil,
            details: [Vercel.Details3]? = nil,
            highlightedDetails: [Vercel.Details3]? = nil,
            effectiveDate: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.description = description
            self.paymentMethodRequired = paymentMethodRequired
            self.cost = cost
            self.details = details
            self.highlightedDetails = highlightedDetails
            self.effectiveDate = effectiveDate
            self.additional = additional
        }
    }
}

extension Vercel.BillingPlan.TypeValue {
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

extension Vercel.BillingPlan {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepayment
        case subscription
        case other(String)
    }
}
