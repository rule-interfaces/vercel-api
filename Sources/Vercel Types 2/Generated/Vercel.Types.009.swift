import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output2: Hashable, Sendable, JSON.Coded {
        @Named("effectiveBehavior")
        public var effectiveBehavior: Vercel.Output2.EffectiveBehavior
        @Named("orbPriceId")
        public var orbPriceId: String
        @Named("pricingSource")
        public var pricingSource: Vercel.Output2.PricingSource
        @Named("productId")
        public var productId: String
        @Named("changedResources")
        public var changedResources: [Vercel.Output2.ChangedResources]?
        @Named("customerTimezone")
        public var customerTimezone: String?
        public var metadata: [String: String]?
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String?
        @Named("referenceBillingPeriod")
        public var referenceBillingPeriod: Vercel.Output2.ReferenceBillingPeriod?

        public init(
            effectiveBehavior: Vercel.Output2.EffectiveBehavior,
            orbPriceId: String,
            pricingSource: Vercel.Output2.PricingSource,
            productId: String,
            changedResources: [Vercel.Output2.ChangedResources]? = nil,
            customerTimezone: String? = nil,
            metadata: [String: String]? = nil,
            pendingSubscriptionChangeId: String? = nil,
            referenceBillingPeriod: Vercel.Output2.ReferenceBillingPeriod? = nil
        ) {
            self.effectiveBehavior = effectiveBehavior
            self.orbPriceId = orbPriceId
            self.pricingSource = pricingSource
            self.productId = productId
            self.changedResources = changedResources
            self.customerTimezone = customerTimezone
            self.metadata = metadata
            self.pendingSubscriptionChangeId = pendingSubscriptionChangeId
            self.referenceBillingPeriod = referenceBillingPeriod
        }
    }
}

extension Vercel.Output2.EffectiveBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "end_of_term": .endOfTerm
            case "immediate": .immediate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endOfTerm: "end_of_term"
        case .immediate: "immediate"
        case .other(let value): value
        }
    }
}

extension Vercel.Output2.PricingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "copper": .copper
            case "orb": .orb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .copper: "copper"
        case .orb: "orb"
        case .other(let value): value
        }
    }
}

extension Vercel.Output2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangedResources: Hashable, Sendable, JSON.Coded {
        @Named("productAlias")
        public var productAlias: String
        @Named("productId")
        public var productId: String
        public var quantity: Double
        @Named("addedResourceIds")
        public var addedResourceIds: [String]?
        @Named("effectiveAt")
        public var effectiveAt: String?
        @Named("removedResourceIds")
        public var removedResourceIds: [String]?
        @Named("resourceIds")
        public var resourceIds: [String]?

        public init(
            productAlias: String,
            productId: String,
            quantity: Double,
            addedResourceIds: [String]? = nil,
            effectiveAt: String? = nil,
            removedResourceIds: [String]? = nil,
            resourceIds: [String]? = nil
        ) {
            self.productAlias = productAlias
            self.productId = productId
            self.quantity = quantity
            self.addedResourceIds = addedResourceIds
            self.effectiveAt = effectiveAt
            self.removedResourceIds = removedResourceIds
            self.resourceIds = resourceIds
        }
    }
}

extension Vercel.Output2 {
    public enum EffectiveBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfTerm
        case immediate
        case other(String)
    }
}

extension Vercel.Output2 {
    public enum PricingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copper
        case orb
        case other(String)
    }
}

extension Vercel.Output2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceBillingPeriod: Hashable, Sendable, JSON.Coded {
        @Named("endDate")
        public var endDate: String
        @Named("startDate")
        public var startDate: String

        public init(endDate: String, startDate: String) {
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}
