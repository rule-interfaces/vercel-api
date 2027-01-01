public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts1.V1.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Charges: Charges.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: VercelContracts1.V1.Billing.Charges.Request.ListQuery
            ) async throws(Vercel.Failure) -> Async::Async.Sequence.Witness<VercelContracts1.V1.Billing.Charges.Reply.List, Vercel.Failure>
        }
    }
}

extension VercelContracts1.V1.Billing.Charges: HTTP.Interface {}

extension VercelContracts1.V1.Billing.Charges.List: HTTP.Streaming {
    public typealias Part = VercelContracts1.V1.Billing.Charges.Reply.List

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/charges"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/jsonl"))
        HTTP.Query.form(VercelContracts1.V1.Billing.Charges.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension VercelContracts1.V1.Billing.Charges {
    public enum Request {}
}

extension VercelContracts1.V1.Billing.Charges.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String
        public var to: String
        @Named("orgId")
        public var orgId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(from: String, to: String, orgId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.from = from
            self.to = to
            self.orgId = orgId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Billing.Charges {
    public enum Reply {}
}

extension VercelContracts1.V1.Billing.Charges.Reply {
    @Coded(keys: .snake)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("BilledCost")
        public var billedCost: Double
        @Named("BillingAccountId")
        public var billingAccountId: String
        @Named("BillingAccountName")
        public var billingAccountName: String
        @Named("BillingCurrency")
        public let billingCurrency: VercelContracts1.V1.Billing.Charges.Reply.List.BillingCurrency
        @Named("BillingPeriodEnd")
        public var billingPeriodEnd: String
        @Named("BillingPeriodStart")
        public var billingPeriodStart: String
        @Named("ChargeCategory")
        public var chargeCategory: VercelContracts1.V1.Billing.Charges.Reply.List.ChargeCategory
        @Named("ChargeDescription")
        public var chargeDescription: String
        @Named("ChargePeriodEnd")
        public var chargePeriodEnd: String
        @Named("ChargePeriodStart")
        public var chargePeriodStart: String
        @Named("ContractedCost")
        public var contractedCost: Double
        @Named("EffectiveCost")
        public var effectiveCost: Double
        @Named("HostProviderName")
        public let hostProviderName: VercelContracts1.V1.Billing.Charges.Reply.List.HostProviderName
        @Named("InvoiceIssuerName")
        public let invoiceIssuerName: VercelContracts1.V1.Billing.Charges.Reply.List.InvoiceIssuerName
        @Named("ListCost")
        public var listCost: Double
        @Named("PricingCategory")
        public var pricingCategory: VercelContracts1.V1.Billing.Charges.Reply.List.PricingCategory
        @Named("PricingCurrency")
        public let pricingCurrency: VercelContracts1.V1.Billing.Charges.Reply.List.PricingCurrency
        @Named("PricingQuantity")
        public var pricingQuantity: Double
        @Named("PricingUnit")
        public var pricingUnit: String
        @Named("ProviderName")
        public let providerName: VercelContracts1.V1.Billing.Charges.Reply.List.ProviderName
        @Named("PublisherName")
        public let publisherName: VercelContracts1.V1.Billing.Charges.Reply.List.PublisherName
        @Named("ServiceCategory")
        public var serviceCategory: VercelContracts1.V1.Billing.Charges.Reply.List.ServiceCategory
        @Named("ServiceName")
        public var serviceName: String
        @Named("ServiceProviderName")
        public var serviceProviderName: String
        @Named("SkuId")
        public var skuId: String
        @Named("SkuPriceId")
        public var skuPriceId: String
        @Named("Tags")
        public var tags: [String: String]
        @Named("ChargeClass")
        public var chargeClass: String?
        @Named("ConsumedQuantity")
        public var consumedQuantity: Double?
        @Named("ConsumedUnit")
        public var consumedUnit: String?
        @Named("RegionId")
        public var regionId: String?
        @Named("RegionName")
        public var regionName: String?
        @Named("SubAccountId")
        public var subAccountId: String?
        @Named("SubAccountName")
        public var subAccountName: String?
        @Named("SubAccountType")
        public var subAccountType: String?
        @Named("x_CostAttribution")
        public var xCostAttribution: VercelContracts1.V1.Billing.Charges.Reply.List.XCostAttribution?
        @Named("x_ServiceCategory")
        public var xServiceCategory: String?

        @inline(never)
        public init(
            billedCost: Double,
            billingAccountId: String,
            billingAccountName: String,
            billingPeriodEnd: String,
            billingPeriodStart: String,
            chargeCategory: VercelContracts1.V1.Billing.Charges.Reply.List.ChargeCategory,
            chargeDescription: String,
            chargePeriodEnd: String,
            chargePeriodStart: String,
            contractedCost: Double,
            effectiveCost: Double,
            listCost: Double,
            pricingCategory: VercelContracts1.V1.Billing.Charges.Reply.List.PricingCategory,
            pricingQuantity: Double,
            pricingUnit: String,
            serviceCategory: VercelContracts1.V1.Billing.Charges.Reply.List.ServiceCategory,
            serviceName: String,
            serviceProviderName: String,
            skuId: String,
            skuPriceId: String,
            tags: [String: String],
            chargeClass: String? = nil,
            consumedQuantity: Double? = nil,
            consumedUnit: String? = nil,
            regionId: String? = nil,
            regionName: String? = nil,
            subAccountId: String? = nil,
            subAccountName: String? = nil,
            subAccountType: String? = nil,
            xCostAttribution: VercelContracts1.V1.Billing.Charges.Reply.List.XCostAttribution? = nil,
            xServiceCategory: String? = nil
        ) {
            self.billedCost = billedCost
            self.billingAccountId = billingAccountId
            self.billingAccountName = billingAccountName
            self.billingPeriodEnd = billingPeriodEnd
            self.billingPeriodStart = billingPeriodStart
            self.chargeCategory = chargeCategory
            self.chargeDescription = chargeDescription
            self.chargePeriodEnd = chargePeriodEnd
            self.chargePeriodStart = chargePeriodStart
            self.contractedCost = contractedCost
            self.effectiveCost = effectiveCost
            self.listCost = listCost
            self.pricingCategory = pricingCategory
            self.pricingQuantity = pricingQuantity
            self.pricingUnit = pricingUnit
            self.serviceCategory = serviceCategory
            self.serviceName = serviceName
            self.serviceProviderName = serviceProviderName
            self.skuId = skuId
            self.skuPriceId = skuPriceId
            self.tags = tags
            self.chargeClass = chargeClass
            self.consumedQuantity = consumedQuantity
            self.consumedUnit = consumedUnit
            self.regionId = regionId
            self.regionName = regionName
            self.subAccountId = subAccountId
            self.subAccountName = subAccountName
            self.subAccountType = subAccountType
            self.xCostAttribution = xCostAttribution
            self.xServiceCategory = xServiceCategory
            self.billingCurrency = .usd
            self.hostProviderName = .vercel
            self.invoiceIssuerName = .vercel
            self.pricingCurrency = .usd
            self.providerName = .vercel
            self.publisherName = .vercel
        }

        private init(
            billedCost: Double,
            billingAccountId: String,
            billingAccountName: String,
            billingCurrency: VercelContracts1.V1.Billing.Charges.Reply.List.BillingCurrency,
            billingPeriodEnd: String,
            billingPeriodStart: String,
            chargeCategory: VercelContracts1.V1.Billing.Charges.Reply.List.ChargeCategory,
            chargeDescription: String,
            chargePeriodEnd: String,
            chargePeriodStart: String,
            contractedCost: Double,
            effectiveCost: Double,
            hostProviderName: VercelContracts1.V1.Billing.Charges.Reply.List.HostProviderName,
            invoiceIssuerName: VercelContracts1.V1.Billing.Charges.Reply.List.InvoiceIssuerName,
            listCost: Double,
            pricingCategory: VercelContracts1.V1.Billing.Charges.Reply.List.PricingCategory,
            pricingCurrency: VercelContracts1.V1.Billing.Charges.Reply.List.PricingCurrency,
            pricingQuantity: Double,
            pricingUnit: String,
            providerName: VercelContracts1.V1.Billing.Charges.Reply.List.ProviderName,
            publisherName: VercelContracts1.V1.Billing.Charges.Reply.List.PublisherName,
            serviceCategory: VercelContracts1.V1.Billing.Charges.Reply.List.ServiceCategory,
            serviceName: String,
            serviceProviderName: String,
            skuId: String,
            skuPriceId: String,
            tags: [String: String],
            chargeClass: String?,
            consumedQuantity: Double?,
            consumedUnit: String?,
            regionId: String?,
            regionName: String?,
            subAccountId: String?,
            subAccountName: String?,
            subAccountType: String?,
            xCostAttribution: VercelContracts1.V1.Billing.Charges.Reply.List.XCostAttribution?,
            xServiceCategory: String?
        ) {
            self.billedCost = billedCost
            self.billingAccountId = billingAccountId
            self.billingAccountName = billingAccountName
            self.billingCurrency = billingCurrency
            self.billingPeriodEnd = billingPeriodEnd
            self.billingPeriodStart = billingPeriodStart
            self.chargeCategory = chargeCategory
            self.chargeDescription = chargeDescription
            self.chargePeriodEnd = chargePeriodEnd
            self.chargePeriodStart = chargePeriodStart
            self.contractedCost = contractedCost
            self.effectiveCost = effectiveCost
            self.hostProviderName = hostProviderName
            self.invoiceIssuerName = invoiceIssuerName
            self.listCost = listCost
            self.pricingCategory = pricingCategory
            self.pricingCurrency = pricingCurrency
            self.pricingQuantity = pricingQuantity
            self.pricingUnit = pricingUnit
            self.providerName = providerName
            self.publisherName = publisherName
            self.serviceCategory = serviceCategory
            self.serviceName = serviceName
            self.serviceProviderName = serviceProviderName
            self.skuId = skuId
            self.skuPriceId = skuPriceId
            self.tags = tags
            self.chargeClass = chargeClass
            self.consumedQuantity = consumedQuantity
            self.consumedUnit = consumedUnit
            self.regionId = regionId
            self.regionName = regionName
            self.subAccountId = subAccountId
            self.subAccountName = subAccountName
            self.subAccountType = subAccountType
            self.xCostAttribution = xCostAttribution
            self.xServiceCategory = xServiceCategory
        }
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.BillingCurrency {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.ChargeCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Adjustment": .adjustment
            case "Credit": .credit
            case "Purchase": .purchase
            case "Tax": .tax
            case "Usage": .usage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "Adjustment"
        case .credit: "Credit"
        case .purchase: "Purchase"
        case .tax: "Tax"
        case .usage: "Usage"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.HostProviderName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.InvoiceIssuerName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.PricingCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Committed": .committed
            case "Dynamic": .dynamic
            case "Other": .other
            case "Standard": .standard
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .committed: "Committed"
        case .dynamic: "Dynamic"
        case .other: "Other"
        case .standard: "Standard"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.PricingCurrency {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.ProviderName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.PublisherName {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.ServiceCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AI and Machine Learning": .aiAndMachineLearning
            case "Analytics": .analytics
            case "Business Applications": .businessApplications
            case "Compute": .compute
            case "Databases": .databases
            case "Developer Tools": .developerTools
            case "Identity": .identity
            case "Integration": .integration
            case "Internet of Things": .internetOfThings
            case "Management and Governance": .managementAndGovernance
            case "Media": .media
            case "Migration": .migration
            case "Mobile": .mobile
            case "Multicloud": .multicloud
            case "Networking": .networking
            case "Other": .other
            case "Security": .security
            case "Storage": .storage
            case "Web": .web
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiAndMachineLearning: "AI and Machine Learning"
        case .analytics: "Analytics"
        case .businessApplications: "Business Applications"
        case .compute: "Compute"
        case .databases: "Databases"
        case .developerTools: "Developer Tools"
        case .identity: "Identity"
        case .integration: "Integration"
        case .internetOfThings: "Internet of Things"
        case .managementAndGovernance: "Management and Governance"
        case .media: "Media"
        case .migration: "Migration"
        case .mobile: "Mobile"
        case .multicloud: "Multicloud"
        case .networking: "Networking"
        case .other: "Other"
        case .security: "Security"
        case .storage: "Storage"
        case .web: "Web"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List.XCostAttribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "calibrated_estimate": .calibratedEstimate
            case "uncalibrated_estimate": .uncalibratedEstimate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .calibratedEstimate: "calibrated_estimate"
        case .uncalibratedEstimate: "uncalibrated_estimate"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum BillingCurrency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum ChargeCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case credit
        case purchase
        case tax
        case usage
        case other(String)
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum HostProviderName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel = "Vercel"
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum InvoiceIssuerName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel = "Vercel"
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum PricingCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case committed
        case dynamic
        case other
        case standard
        case otherValue(String)
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum PricingCurrency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum ProviderName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel = "Vercel"
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum PublisherName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel = "Vercel"
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum ServiceCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiAndMachineLearning
        case analytics
        case businessApplications
        case compute
        case databases
        case developerTools
        case identity
        case integration
        case internetOfThings
        case managementAndGovernance
        case media
        case migration
        case mobile
        case multicloud
        case networking
        case other
        case security
        case storage
        case web
        case otherValue(String)
    }
}

extension VercelContracts1.V1.Billing.Charges.Reply.List {
    public enum XCostAttribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case calibratedEstimate
        case uncalibratedEstimate
        case other(String)
    }
}
