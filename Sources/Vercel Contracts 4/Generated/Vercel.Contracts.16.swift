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

extension VercelContracts4.V1.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buy: Buy.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts4.V1.Billing.Buy.Request.CreateQuery,
                _ request: VercelContracts4.V1.Billing.Buy.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Billing.Buy.Reply.Create
        }
    }
}

extension VercelContracts4.V1.Billing.Buy: HTTP.Interface {}

extension VercelContracts4.V1.Billing.Buy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/buy"
        HTTP.Query.form(VercelContracts4.V1.Billing.Buy.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Billing.Buy.Request.Create.self)
    }
}

extension VercelContracts4.V1.Billing.Buy {
    public enum Request {}
}

extension VercelContracts4.V1.Billing.Buy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var source: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(source: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.source = source
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var item: VercelContracts4.V1.Billing.Buy.Request.Create.Item

        public init(item: VercelContracts4.V1.Billing.Buy.Request.Create.Item) {
            self.item = item
        }
    }
}

extension VercelContracts4.V1.Billing.Buy {
    public enum Reply {}
}

extension VercelContracts4.V1.Billing.Buy.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case checkoutSessionId(VercelContracts4.V1.Billing.Buy.Reply.Create.CheckoutSessionId)
        indirect case purchaseIntent(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent)
        indirect case orbSubscriptionIntent(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Request.Create.Item.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Request.Create.Item.CreditType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v0": .v0
            case "gateway": .gateway
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v0: "v0"
        case .gateway: "gateway"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Request.Create.Item {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case credits
    }
}

extension VercelContracts4.V1.Billing.Buy.Request.Create.Item {
    public enum CreditType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v0
        case gateway
        case agent
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Billing.Buy.Request.Create.Item.TypeValue
        @Named("creditType")
        public var creditType: VercelContracts4.V1.Billing.Buy.Request.Create.Item.CreditType
        public var amount: Int64

        public init(creditType: VercelContracts4.V1.Billing.Buy.Request.Create.Item.CreditType, amount: Int64) {
            self.creditType = creditType
            self.amount = amount
            self.type = .credits
        }

        private init(type: VercelContracts4.V1.Billing.Buy.Request.Create.Item.TypeValue, creditType: VercelContracts4.V1.Billing.Buy.Request.Create.Item.CreditType, amount: Int64) {
            self.type = type
            self.creditType = creditType
            self.amount = amount
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.Options.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai_credits": .aiCredits
            case "ai_gateway_credits": .aiGatewayCredits
            case "copper_test_units": .copperTestUnits
            case "v0_user_credits": .v0UserCredits
            case "vercel_agent_credits": .vercelAgentCredits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiCredits: "ai_credits"
        case .aiGatewayCredits: "ai_gateway_credits"
        case .copperTestUnits: "copper_test_units"
        case .v0UserCredits: "v0_user_credits"
        case .vercelAgentCredits: "vercel_agent_credits"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.Options {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiCredits
        case aiGatewayCredits
        case copperTestUnits
        case v0UserCredits
        case vercelAgentCredits
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var currency: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.Options.Currency
        @Named("expirationDate")
        public var expirationDate: String?

        public init(
            amount: String,
            currency: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.Options.Currency,
            expirationDate: String? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.expirationDate = expirationDate
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditTopup = "credit_topup"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "purchase": .purchase
            case "renewal": .renewal
            case "transfer": .transfer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .purchase: "purchase"
        case .renewal: "renewal"
        case .transfer: "transfer"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case purchase
        case renewal
        case transfer
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var subtotal: String
        public var type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options.Items.TypeValue
        public var years: Double

        public init(
            name: String,
            subtotal: String,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options.Items.TypeValue,
            years: Double
        ) {
            self.name = name
            self.subtotal = subtotal
            self.type = type
            self.years = years
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options.Items]
        @Named("orderId")
        public var orderId: String

        public init(items: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options.Items], orderId: String) {
            self.items = items
            self.orderId = orderId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainName = "domain_name"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "end_of_subscription_term": .endOfSubscriptionTerm
            case "immediate": .immediate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endOfSubscriptionTerm: "end_of_subscription_term"
        case .immediate: "immediate"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("end_of_subscription_term"), .string("immediate")].contains(json) {
                    return .choice(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate.Choice.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .choice(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfSubscriptionTerm
        case immediate
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options {
    public enum EffectiveDate: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case choice(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate.Choice)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplacePrices: Hashable, Sendable, JSON.Coded {
        @Named("fixedPriceQuantity")
        public var fixedPriceQuantity: Double
        @Named("replacesPriceId")
        public var replacesPriceId: String

        public init(fixedPriceQuantity: Double, replacesPriceId: String) {
            self.fixedPriceQuantity = fixedPriceQuantity
            self.replacesPriceId = replacesPriceId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("effectiveDate")
        public var effectiveDate: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate
        @Named("orbSubscriptionId")
        public var orbSubscriptionId: String
        @Named("alignBillingWithPlanChangeDate")
        public var alignBillingWithPlanChangeDate: Bool?
        @Named("couponRedemptionCode")
        public var couponRedemptionCode: String?
        @Named("externalPlanId")
        public var externalPlanId: String?
        @Named("replacePrices")
        public var replacePrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.ReplacePrices]?

        public init(
            effectiveDate: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.EffectiveDate,
            orbSubscriptionId: String,
            alignBillingWithPlanChangeDate: Bool? = nil,
            couponRedemptionCode: String? = nil,
            externalPlanId: String? = nil,
            replacePrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options.ReplacePrices]? = nil
        ) {
            self.effectiveDate = effectiveDate
            self.orbSubscriptionId = orbSubscriptionId
            self.alignBillingWithPlanChangeDate = alignBillingWithPlanChangeDate
            self.couponRedemptionCode = couponRedemptionCode
            self.externalPlanId = externalPlanId
            self.replacePrices = replacePrices
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String

        public init(pendingSubscriptionChangeId: String) {
            self.pendingSubscriptionChangeId = pendingSubscriptionChangeId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orbPlanChange = "orb_plan_change"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("orbSubscriptionId")
        public var orbSubscriptionId: String
        public var add: [JSON]?
        @Named("addAdjustments")
        public var addAdjustments: [JSON]?
        @Named("allowInvoiceCreditOrVoid")
        public var allowInvoiceCreditOrVoid: Bool?
        public var edit: [JSON]?
        @Named("editAdjustments")
        public var editAdjustments: [JSON]?

        public init(orbSubscriptionId: String, add: [JSON]? = nil, addAdjustments: [JSON]? = nil, allowInvoiceCreditOrVoid: Bool? = nil, edit: [JSON]? = nil, editAdjustments: [JSON]? = nil) {
            self.orbSubscriptionId = orbSubscriptionId
            self.add = add
            self.addAdjustments = addAdjustments
            self.allowInvoiceCreditOrVoid = allowInvoiceCreditOrVoid
            self.edit = edit
            self.editAdjustments = editAdjustments
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String

        public init(pendingSubscriptionChangeId: String) {
            self.pendingSubscriptionChangeId = pendingSubscriptionChangeId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orbPriceInterval = "orb_price_interval"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.AddPrices {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["priceId"]) {
                    return .priceId(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.AddPrices.PriceId.coder.parse(json: json))
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .priceId(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.AddPrices.PriceId.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.AddPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceId: Hashable, Sendable, JSON.Coded {
        @Named("priceId")
        public var priceId: String

        public init(priceId: String) {
            self.priceId = priceId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options {
    public enum AddPrices: Hashable, Sendable, JSON.Coded {
        indirect case priceId(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.AddPrices.PriceId)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePrices: Hashable, Sendable, JSON.Coded {
        @Named("priceId")
        public var priceId: String

        public init(priceId: String) {
            self.priceId = priceId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplacePrices: Hashable, Sendable, JSON.Coded {
        @Named("fixedPriceQuantity")
        public var fixedPriceQuantity: Double
        @Named("replacesPriceId")
        public var replacesPriceId: String

        public init(fixedPriceQuantity: Double, replacesPriceId: String) {
            self.fixedPriceQuantity = fixedPriceQuantity
            self.replacesPriceId = replacesPriceId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("externalPlanId")
        public var externalPlanId: String
        @Named("addPrices")
        public var addPrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.AddPrices]?
        @Named("alignBillingWithSubscriptionStartDate")
        public var alignBillingWithSubscriptionStartDate: Bool?
        @Named("couponRedemptionCode")
        public var couponRedemptionCode: String?
        @Named("initialPhaseOrder")
        public var initialPhaseOrder: Double?
        public var metadata: [String: String]?
        @Named("removePrices")
        public var removePrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.RemovePrices]?
        @Named("replacePrices")
        public var replacePrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.ReplacePrices]?
        @Named("startDate")
        public var startDate: String?

        public init(
            externalPlanId: String,
            addPrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.AddPrices]? = nil,
            alignBillingWithSubscriptionStartDate: Bool? = nil,
            couponRedemptionCode: String? = nil,
            initialPhaseOrder: Double? = nil,
            metadata: [String: String]? = nil,
            removePrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.RemovePrices]? = nil,
            replacePrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options.ReplacePrices]? = nil,
            startDate: String? = nil
        ) {
            self.externalPlanId = externalPlanId
            self.addPrices = addPrices
            self.alignBillingWithSubscriptionStartDate = alignBillingWithSubscriptionStartDate
            self.couponRedemptionCode = couponRedemptionCode
            self.initialPhaseOrder = initialPhaseOrder
            self.metadata = metadata
            self.removePrices = removePrices
            self.replacePrices = replacePrices
            self.startDate = startDate
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String

        public init(pendingSubscriptionChangeId: String) {
            self.pendingSubscriptionChangeId = pendingSubscriptionChangeId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orbSubscription = "orb_subscription"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        @Named("productId")
        public var productId: String
        public var quantity: String
        @Named("unitAmount")
        public var unitAmount: String
        public var metadata: [String: String]?
        @Named("productAlias")
        public var productAlias: String?
        public var refund: String?

        public init(
            description: String,
            id: String,
            name: String,
            productId: String,
            quantity: String,
            unitAmount: String,
            metadata: [String: String]? = nil,
            productAlias: String? = nil,
            refund: String? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.productId = productId
            self.quantity = quantity
            self.unitAmount = unitAmount
            self.metadata = metadata
            self.productAlias = productAlias
            self.refund = refund
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("orbCustomerId")
        public var orbCustomerId: String
        @Named("orbExternalCustomerId")
        public var orbExternalCustomerId: String
        @Named("orbExternalPlanId")
        public var orbExternalPlanId: String
        @Named("orbPlanId")
        public var orbPlanId: String
        @Named("orbSubscriptionId")
        public var orbSubscriptionId: String
        @Named("lineItems")
        public var lineItems: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Options.LineItems]?
        @Named("orbPendingSubscriptionChangeId")
        public var orbPendingSubscriptionChangeId: String?

        public init(
            orbCustomerId: String,
            orbExternalCustomerId: String,
            orbExternalPlanId: String,
            orbPlanId: String,
            orbSubscriptionId: String,
            lineItems: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Options.LineItems]? = nil,
            orbPendingSubscriptionChangeId: String? = nil
        ) {
            self.orbCustomerId = orbCustomerId
            self.orbExternalCustomerId = orbExternalCustomerId
            self.orbExternalPlanId = orbExternalPlanId
            self.orbPlanId = orbPlanId
            self.orbSubscriptionId = orbSubscriptionId
            self.lineItems = lineItems
            self.orbPendingSubscriptionChangeId = orbPendingSubscriptionChangeId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String?

        public init(pendingSubscriptionChangeId: String? = nil) {
            self.pendingSubscriptionChangeId = pendingSubscriptionChangeId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orbSubscriptionIntent = "orb_subscription_intent"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Subscription.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Subscription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscription
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Items.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("items") {
                    return .items(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Items.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isObject && json["type"] == .string("subscription") {
                    return .subscription(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Subscription.coder
                            .parse(
                                json: json
                            )
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .subscription(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Subscription.coder.json(
                        value
                    )

                case .items(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Items.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Subscription.TypeValue

        public init() {
            self.type = .subscription
        }

        private init(
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Subscription.TypeValue
        ) {
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("productAliases")
        public var productAliases: [String]
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Items.TypeValue

        public init(productAliases: [String]) {
            self.productAliases = productAliases
            self.type = .items
        }

        private init(
            productAliases: [String],
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Items.TypeValue
        ) {
            self.productAliases = productAliases
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Discount.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Discount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentage
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Cycles.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Cycles {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cycles
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Forever.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Forever {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forever
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("cycles") {
                    return .cycles(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Cycles.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isObject && json["type"] == .string("forever") {
                    return .forever(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Forever.coder.parse(
                            json: json
                        )
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cycles(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Cycles.coder.json(value)

                case .forever(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Forever.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cycles: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Cycles.TypeValue

        public init(count: Double) {
            self.count = count
            self.type = .cycles
        }

        private init(
            count: Double,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Cycles.TypeValue
        ) {
            self.count = count
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Forever: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Forever.TypeValue

        public init() {
            self.type = .forever
        }

        private init(type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Forever.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue {
    public enum AppliesTo: Hashable, Sendable, JSON.Coded {
        indirect case subscription(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Subscription)
        indirect case items(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo.Items)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discount: Hashable, Sendable, JSON.Coded {
        public var percentage: String
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Discount.TypeValue

        public init(percentage: String) {
            self.percentage = percentage
            self.type = .percentage
        }

        private init(
            percentage: String,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Discount.TypeValue
        ) {
            self.percentage = percentage
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue {
    public enum Duration: Hashable, Sendable, JSON.Coded {
        indirect case cycles(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Cycles)
        indirect case forever(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration.Forever)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices.Price.Model {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices.Price {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unit
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        public let model: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices.Price.Model
        @Named("unitAmount")
        public var unitAmount: String

        public init(unitAmount: String) {
            self.unitAmount = unitAmount
            self.model = .unit
        }

        private init(
            model: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices.Price.Model,
            unitAmount: String
        ) {
            self.model = model
            self.unitAmount = unitAmount
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalSubscriptions: Hashable, Sendable, JSON.Coded {
        @Named("currentCycleEndDate")
        public var currentCycleEndDate: String
        @Named("orbSubscriptionId")
        public var orbSubscriptionId: String
        @Named("planId")
        public var planId: String

        public init(currentCycleEndDate: String, orbSubscriptionId: String, planId: String) {
            self.currentCycleEndDate = currentCycleEndDate
            self.orbSubscriptionId = orbSubscriptionId
            self.planId = planId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanItemPrices: Hashable, Sendable, JSON.Coded {
        @Named("planItemId")
        public var planItemId: String
        public var price: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices.Price

        public init(
            planItemId: String,
            price: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices.Price
        ) {
            self.planItemId = planItemId
            self.price = price
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanItemQuantities: Hashable, Sendable, JSON.Coded {
        @Named("planItemId")
        public var planItemId: String
        public var quantity: Double
        @Named("resourceIds")
        public var resourceIds: [String]?

        public init(planItemId: String, quantity: Double, resourceIds: [String]? = nil) {
            self.planItemId = planItemId
            self.quantity = quantity
            self.resourceIds = resourceIds
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices.Price.Model {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices.Price {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unit
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Price: Hashable, Sendable, JSON.Coded {
        public let model: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices.Price.Model
        @Named("unitAmount")
        public var unitAmount: String

        public init(unitAmount: String) {
            self.unitAmount = unitAmount
            self.model = .unit
        }

        private init(
            model: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices.Price.Model,
            unitAmount: String
        ) {
            self.model = model
            self.unitAmount = unitAmount
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.Transition.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.Transition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restartCycle = "restart_cycle"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscountsValue: Hashable, Sendable, JSON.Coded {
        @Named("appliesTo")
        public var appliesTo: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo
        public var discount: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Discount
        public var duration: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration
        public var name: String?

        public init(
            appliesTo: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.AppliesTo,
            discount: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Discount,
            duration: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue.Duration,
            name: String? = nil
        ) {
            self.appliesTo = appliesTo
            self.discount = discount
            self.duration = duration
            self.name = name
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromPlan: Hashable, Sendable, JSON.Coded {
        @Named("currentCycleEndDate")
        public var currentCycleEndDate: String
        @Named("orbSubscriptionId")
        public var orbSubscriptionId: String
        @Named("planId")
        public var planId: String
        @Named("additionalSubscriptions")
        public var additionalSubscriptions:
            [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.AdditionalSubscriptions]?
        @Named("planItemPrices")
        public var planItemPrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices]?
        @Named("planItemQuantities")
        public var planItemQuantities: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemQuantities]?
        @Named("rateVariantKey")
        public var rateVariantKey: String?

        public init(
            currentCycleEndDate: String,
            orbSubscriptionId: String,
            planId: String,
            additionalSubscriptions:
                [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.AdditionalSubscriptions]? = nil,
            planItemPrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemPrices]? = nil,
            planItemQuantities: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan.PlanItemQuantities]? = nil,
            rateVariantKey: String? = nil
        ) {
            self.currentCycleEndDate = currentCycleEndDate
            self.orbSubscriptionId = orbSubscriptionId
            self.planId = planId
            self.additionalSubscriptions = additionalSubscriptions
            self.planItemPrices = planItemPrices
            self.planItemQuantities = planItemQuantities
            self.rateVariantKey = rateVariantKey
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanItemPrices: Hashable, Sendable, JSON.Coded {
        @Named("planItemId")
        public var planItemId: String
        public var price: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices.Price

        public init(planItemId: String, price: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices.Price) {
            self.planItemId = planItemId
            self.price = price
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanItemQuantities: Hashable, Sendable, JSON.Coded {
        @Named("planItemId")
        public var planItemId: String
        public var quantity: Double
        @Named("resourceIds")
        public var resourceIds: [String]?

        public init(planItemId: String, quantity: Double, resourceIds: [String]? = nil) {
            self.planItemId = planItemId
            self.quantity = quantity
            self.resourceIds = resourceIds
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transition: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.Transition.TypeValue

        public init() {
            self.type = .restartCycle
        }

        private init(type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.Transition.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.Transition.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.Transition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case preserveSourceCycle = "preserve_source_cycle"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromPlan: Hashable, Sendable, JSON.Coded {
        @Named("orbSubscriptionId")
        public var orbSubscriptionId: String

        public init(orbSubscriptionId: String) {
            self.orbSubscriptionId = orbSubscriptionId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanItemQuantities: Hashable, Sendable, JSON.Coded {
        @Named("planItemId")
        public var planItemId: String
        public var quantity: Double

        public init(planItemId: String, quantity: Double) {
            self.planItemId = planItemId
            self.quantity = quantity
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transition: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.Transition.TypeValue

        public init() {
            self.type = .preserveSourceCycle
        }

        private init(type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.Transition.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["fromPlan", "planId", "transition"]) {
                    return .object(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["planId"]) {
                    return .discounts(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .discounts(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.coder.json(value)
                case .object(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        @Named("planId")
        public var planId: String
        public var discounts: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue]?
        @Named("fromPlan")
        public var fromPlan: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan?
        @Named("planItemPrices")
        public var planItemPrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices]?
        @Named("planItemQuantities")
        public var planItemQuantities: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemQuantities]?
        @Named("rateVariantKey")
        public var rateVariantKey: String?
        public var transition: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.Transition?

        public init(
            planId: String,
            discounts: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.DiscountsValue]? = nil,
            fromPlan: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.FromPlan? = nil,
            planItemPrices: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemPrices]? = nil,
            planItemQuantities: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.PlanItemQuantities]? = nil,
            rateVariantKey: String? = nil,
            transition: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts.Transition? = nil
        ) {
            self.planId = planId
            self.discounts = discounts
            self.fromPlan = fromPlan
            self.planItemPrices = planItemPrices
            self.planItemQuantities = planItemQuantities
            self.rateVariantKey = rateVariantKey
            self.transition = transition
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("fromPlan")
        public var fromPlan: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.FromPlan
        @Named("planId")
        public var planId: String
        public var transition: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.Transition
        @Named("planItemQuantities")
        public var planItemQuantities: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.PlanItemQuantities]?

        public init(
            fromPlan: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.FromPlan,
            planId: String,
            transition: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.Transition,
            planItemQuantities: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object.PlanItemQuantities]? = nil
        ) {
            self.fromPlan = fromPlan
            self.planId = planId
            self.transition = transition
            self.planItemQuantities = planItemQuantities
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription {
    public enum Options: Hashable, Sendable, JSON.Coded {
        indirect case discounts(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Discounts)
        indirect case object(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options.Object)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("planChangeId")
        public var planChangeId: String?

        public init(planChangeId: String? = nil) {
            self.planChangeId = planChangeId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscription
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("orb_plan_change") {
                    return .orbPlanChange(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("orb_price_interval") {
                    return .orbPriceInterval(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("orb_subscription") {
                    return .orbSubscription(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("orb_subscription_intent") {
                    return .orbSubscriptionIntent(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("subscription") {
                    return .subscription(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("credit_topup") {
                    return .creditTopup(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("domain_name") {
                    return .domainName(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .creditTopup(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.coder.json(value)
                case .domainName(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.coder.json(value)
                case .orbPlanChange(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.coder.json(value)
                case .orbPriceInterval(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.coder.json(value)
                case .orbSubscription(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.coder.json(value)
                case .orbSubscriptionIntent(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.coder.json(value)
                case .subscription(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    @Coded(keys: .snake)
    public struct CreditTopup: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.Options
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.TypeValue
        public var output: JSON?

        public init(options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.Options, output: JSON? = nil) {
            self.options = options
            self.output = output
            self.type = .creditTopup
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.Options,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup.TypeValue,
            output: JSON?
        ) {
            self.options = options
            self.type = type
            self.output = output
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    @Coded(keys: .snake)
    public struct DomainName: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.TypeValue
        public var output: JSON?

        public init(options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options, output: JSON? = nil) {
            self.options = options
            self.output = output
            self.type = .domainName
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.Options,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName.TypeValue,
            output: JSON?
        ) {
            self.options = options
            self.type = type
            self.output = output
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrbPlanChange: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Output
        ) {
            self.options = options
            self.output = output
            self.type = .orbPlanChange
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrbPriceInterval: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.Output
        ) {
            self.options = options
            self.output = output
            self.type = .orbPriceInterval
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrbSubscription: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Output
        ) {
            self.options = options
            self.output = output
            self.type = .orbSubscription
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrbSubscriptionIntent: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Output
        ) {
            self.options = options
            self.output = output
            self.type = .orbSubscriptionIntent
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Output
        ) {
            self.options = options
            self.output = output
            self.type = .subscription
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "miu": .miu
            case "usd": .usd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .miu: "miu"
        case .usd: "usd"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Provider.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "apple_in_app_purchase": .appleInAppPurchase
            case "orb_ledger": .orbLedger
            case "stripe_elements": .stripeElements
            case "stripe_hosted": .stripeHosted
            case "stripe_invoice_deferred": .stripeInvoiceDeferred
            case "stripe_invoice_elements": .stripeInvoiceElements
            case "stripe_invoice_immediate": .stripeInvoiceImmediate
            case "tackle_aws_marketplace": .tackleAwsMarketplace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appleInAppPurchase: "apple_in_app_purchase"
        case .orbLedger: "orb_ledger"
        case .stripeElements: "stripe_elements"
        case .stripeHosted: "stripe_hosted"
        case .stripeInvoiceDeferred: "stripe_invoice_deferred"
        case .stripeInvoiceElements: "stripe_invoice_elements"
        case .stripeInvoiceImmediate: "stripe_invoice_immediate"
        case .tackleAwsMarketplace: "tackle_aws_marketplace"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Provider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appleInAppPurchase
        case orbLedger
        case stripeElements
        case stripeHosted
        case stripeInvoiceDeferred
        case stripeInvoiceElements
        case stripeInvoiceImmediate
        case tackleAwsMarketplace
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "pending": .pending
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue {
    public enum Configuration: Hashable, Sendable, JSON.Coded {
        indirect case creditTopup(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.CreditTopup)
        indirect case domainName(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.DomainName)
        indirect case orbPlanChange(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPlanChange)
        indirect case orbPriceInterval(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbPriceInterval)
        indirect case orbSubscription(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscription)
        indirect case orbSubscriptionIntent(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.OrbSubscriptionIntent)
        indirect case subscription(VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration.Subscription)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case miu
        case usd
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue {
    @Coded(keys: .snake)
    public struct Dispute: Hashable, Sendable, JSON.Coded {
        public var amount: String
        @Named("createdAt")
        public var createdAt: String
        public var currency: String
        public var id: String
        @Named("providerId")
        public var providerId: String
        public var status: String
        @Named("updatedAt")
        public var updatedAt: String
        public var reason: String?

        public init(amount: String, createdAt: String, currency: String, id: String, providerId: String, status: String, updatedAt: String, reason: String? = nil) {
            self.amount = amount
            self.createdAt = createdAt
            self.currency = currency
            self.id = id
            self.providerId = providerId
            self.status = status
            self.updatedAt = updatedAt
            self.reason = reason
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        @Named("productId")
        public var productId: String
        public var quantity: String
        @Named("unitAmount")
        public var unitAmount: String
        public var metadata: [String: String]?
        @Named("productAlias")
        public var productAlias: String?
        public var refund: String?

        public init(
            description: String,
            id: String,
            name: String,
            productId: String,
            quantity: String,
            unitAmount: String,
            metadata: [String: String]? = nil,
            productAlias: String? = nil,
            refund: String? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.productId = productId
            self.quantity = quantity
            self.unitAmount = unitAmount
            self.metadata = metadata
            self.productAlias = productAlias
            self.refund = refund
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String
        public var type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Provider.TypeValue
        @Named("currencyConversionRate")
        public var currencyConversionRate: String?
        @Named("stripeSharedPaymentTokenUsed")
        public var stripeSharedPaymentTokenUsed: Bool?

        public init(
            resourceId: String,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Provider.TypeValue,
            currencyConversionRate: String? = nil,
            stripeSharedPaymentTokenUsed: Bool? = nil
        ) {
            self.resourceId = resourceId
            self.type = type
            self.currencyConversionRate = currencyConversionRate
            self.stripeSharedPaymentTokenUsed = stripeSharedPaymentTokenUsed
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseIntentValue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration
        @Named("createdAt")
        public var createdAt: String
        public var currency: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Currency
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        public var provider: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Provider
        public var status: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Status
        public var subtotal: String
        public var tax: String
        public var total: String
        @Named("updatedAt")
        public var updatedAt: String
        public var dispute: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Dispute?
        @Named("lineItems")
        public var lineItems: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.LineItems]?
        public var metadata: [String: String]?
        public var refund: String?
        @Named("returnUrl")
        public var returnUrl: String?

        public init(
            configuration: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Configuration,
            createdAt: String,
            currency: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Currency,
            id: String,
            ownerId: String,
            provider: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Provider,
            status: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Status,
            subtotal: String,
            tax: String,
            total: String,
            updatedAt: String,
            dispute: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.Dispute? = nil,
            lineItems: [VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue.LineItems]? = nil,
            metadata: [String: String]? = nil,
            refund: String? = nil,
            returnUrl: String? = nil
        ) {
            self.configuration = configuration
            self.createdAt = createdAt
            self.currency = currency
            self.id = id
            self.ownerId = ownerId
            self.provider = provider
            self.status = status
            self.subtotal = subtotal
            self.tax = tax
            self.total = total
            self.updatedAt = updatedAt
            self.dispute = dispute
            self.lineItems = lineItems
            self.metadata = metadata
            self.refund = refund
            self.returnUrl = returnUrl
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.EffectiveBehavior {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.PricingSource {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output {
    public enum EffectiveBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfTerm
        case immediate
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output {
    public enum PricingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copper
        case orb
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("productAlias")
        public var productAlias: String
        public var quantity: Double

        public init(productAlias: String, quantity: Double) {
            self.productAlias = productAlias
            self.quantity = quantity
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("effectiveBehavior")
        public var effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.EffectiveBehavior
        @Named("orbPriceId")
        public var orbPriceId: String
        @Named("pricingSource")
        public var pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.PricingSource
        @Named("productId")
        public var productId: String
        @Named("changedResources")
        public var changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.ChangedResources]?
        @Named("customerTimezone")
        public var customerTimezone: String?
        public var metadata: [String: String]?
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String?
        @Named("referenceBillingPeriod")
        public var referenceBillingPeriod:
            VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.ReferenceBillingPeriod?

        public init(
            effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.EffectiveBehavior,
            orbPriceId: String,
            pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.PricingSource,
            productId: String,
            changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.ChangedResources]? = nil,
            customerTimezone: String? = nil,
            metadata: [String: String]? = nil,
            pendingSubscriptionChangeId: String? = nil,
            referenceBillingPeriod: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output.ReferenceBillingPeriod? = nil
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setPlanItemQuantity = "set_plan_item_quantity"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.EffectiveBehavior {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.PricingSource {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output {
    public enum EffectiveBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfTerm
        case immediate
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output {
    public enum PricingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copper
        case orb
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("productAlias")
        public var productAlias: String
        public var quantity: Double
        @Named("resourceIds")
        public var resourceIds: [String]

        public init(productAlias: String, quantity: Double, resourceIds: [String]) {
            self.productAlias = productAlias
            self.quantity = quantity
            self.resourceIds = resourceIds
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("effectiveBehavior")
        public var effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.EffectiveBehavior
        @Named("orbPriceId")
        public var orbPriceId: String
        @Named("pricingSource")
        public var pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.PricingSource
        @Named("productId")
        public var productId: String
        @Named("changedResources")
        public var changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.ChangedResources]?
        @Named("customerTimezone")
        public var customerTimezone: String?
        public var metadata: [String: String]?
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String?
        @Named("referenceBillingPeriod")
        public var referenceBillingPeriod:
            VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.ReferenceBillingPeriod?

        public init(
            effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.EffectiveBehavior,
            orbPriceId: String,
            pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.PricingSource,
            productId: String,
            changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.ChangedResources]? = nil,
            customerTimezone: String? = nil,
            metadata: [String: String]? = nil,
            pendingSubscriptionChangeId: String? = nil,
            referenceBillingPeriod:
                VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output.ReferenceBillingPeriod? = nil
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setPlanItemQuantity = "set_plan_item_quantity"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.EffectiveBehavior {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.PricingSource {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output {
    public enum EffectiveBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfTerm
        case immediate
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output {
    public enum PricingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copper
        case orb
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("productAlias")
        public var productAlias: String
        @Named("resourceIds")
        public var resourceIds: [String]

        public init(productAlias: String, resourceIds: [String]) {
            self.productAlias = productAlias
            self.resourceIds = resourceIds
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("effectiveBehavior")
        public var effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.EffectiveBehavior
        @Named("orbPriceId")
        public var orbPriceId: String
        @Named("pricingSource")
        public var pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.PricingSource
        @Named("productId")
        public var productId: String
        @Named("changedResources")
        public var changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.ChangedResources]?
        @Named("customerTimezone")
        public var customerTimezone: String?
        public var metadata: [String: String]?
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String?
        @Named("referenceBillingPeriod")
        public var referenceBillingPeriod:
            VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.ReferenceBillingPeriod?

        public init(
            effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.EffectiveBehavior,
            orbPriceId: String,
            pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.PricingSource,
            productId: String,
            changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.ChangedResources]? = nil,
            customerTimezone: String? = nil,
            metadata: [String: String]? = nil,
            pendingSubscriptionChangeId: String? = nil,
            referenceBillingPeriod:
                VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output.ReferenceBillingPeriod? = nil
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case increasePlanItemQuantity = "increase_plan_item_quantity"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.EffectiveBehavior {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.PricingSource {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output {
    public enum EffectiveBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfTerm
        case immediate
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output {
    public enum PricingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copper
        case orb
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("productAlias")
        public var productAlias: String
        @Named("resourceIds")
        public var resourceIds: [String]

        public init(productAlias: String, resourceIds: [String]) {
            self.productAlias = productAlias
            self.resourceIds = resourceIds
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("effectiveBehavior")
        public var effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.EffectiveBehavior
        @Named("orbPriceId")
        public var orbPriceId: String
        @Named("pricingSource")
        public var pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.PricingSource
        @Named("productId")
        public var productId: String
        @Named("changedResources")
        public var changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.ChangedResources]?
        @Named("customerTimezone")
        public var customerTimezone: String?
        public var metadata: [String: String]?
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String?
        @Named("referenceBillingPeriod")
        public var referenceBillingPeriod:
            VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.ReferenceBillingPeriod?

        public init(
            effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.EffectiveBehavior,
            orbPriceId: String,
            pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.PricingSource,
            productId: String,
            changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.ChangedResources]? = nil,
            customerTimezone: String? = nil,
            metadata: [String: String]? = nil,
            pendingSubscriptionChangeId: String? = nil,
            referenceBillingPeriod:
                VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output.ReferenceBillingPeriod? = nil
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decreasePlanItemQuantity = "decrease_plan_item_quantity"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.EffectiveBehavior {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.PricingSource {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output {
    public enum EffectiveBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfTerm
        case immediate
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output {
    public enum PricingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copper
        case orb
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output {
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("addedResourceIds")
        public var addedResourceIds: [String]
        @Named("productAlias")
        public var productAlias: String
        @Named("removedResourceIds")
        public var removedResourceIds: [String]

        public init(addedResourceIds: [String], productAlias: String, removedResourceIds: [String]) {
            self.addedResourceIds = addedResourceIds
            self.productAlias = productAlias
            self.removedResourceIds = removedResourceIds
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        @Named("effectiveBehavior")
        public var effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.EffectiveBehavior
        @Named("orbPriceId")
        public var orbPriceId: String
        @Named("pricingSource")
        public var pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.PricingSource
        @Named("productId")
        public var productId: String
        @Named("changedResources")
        public var changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.ChangedResources]?
        @Named("customerTimezone")
        public var customerTimezone: String?
        public var metadata: [String: String]?
        @Named("pendingSubscriptionChangeId")
        public var pendingSubscriptionChangeId: String?
        @Named("referenceBillingPeriod")
        public var referenceBillingPeriod:
            VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.ReferenceBillingPeriod?

        public init(
            effectiveBehavior: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.EffectiveBehavior,
            orbPriceId: String,
            pricingSource: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.PricingSource,
            productId: String,
            changedResources: [VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.ChangedResources]? = nil,
            customerTimezone: String? = nil,
            metadata: [String: String]? = nil,
            pendingSubscriptionChangeId: String? = nil,
            referenceBillingPeriod:
                VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output.ReferenceBillingPeriod? = nil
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

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adjustPlanItemQuantity = "adjust_plan_item_quantity"
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("set_plan_item_quantity") {
                    do throws(JSON.Error) {
                        return .setPlanItemQuantity(
                            try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.coder.parse(json: json)
                        )
                    } catch {}
                }
                if json.isObject && json["type"] == .string("set_plan_item_quantity") {
                    return .setPlanItemQuantity2(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("increase_plan_item_quantity") {
                    return .increasePlanItemQuantity(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("decrease_plan_item_quantity") {
                    return .decreasePlanItemQuantity(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("adjust_plan_item_quantity") {
                    return .adjustPlanItemQuantity(
                        try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .setPlanItemQuantity(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.coder.json(value)

                case .setPlanItemQuantity2(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.coder.json(value)

                case .increasePlanItemQuantity(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.coder.json(value)

                case .decreasePlanItemQuantity(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.coder.json(value)

                case .adjustPlanItemQuantity(let value):
                    try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPlanItemQuantity: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output
        ) {
            self.options = options
            self.output = output
            self.type = .setPlanItemQuantity
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPlanItemQuantity2: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output
        ) {
            self.options = options
            self.output = output
            self.type = .setPlanItemQuantity
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncreasePlanItemQuantity: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output
        ) {
            self.options = options
            self.output = output
            self.type = .increasePlanItemQuantity
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecreasePlanItemQuantity: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output
        ) {
            self.options = options
            self.output = output
            self.type = .decreasePlanItemQuantity
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdjustPlanItemQuantity: Hashable, Sendable, JSON.Coded {
        public var options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Options
        public var output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output
        public let type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.TypeValue

        public init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output
        ) {
            self.options = options
            self.output = output
            self.type = .adjustPlanItemQuantity
        }

        private init(
            options: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Options,
            output: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.Output,
            type: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity.TypeValue
        ) {
            self.options = options
            self.output = output
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Sync.Mode {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Sync {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sync
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.Mode {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "pending": .pending
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .pending: "pending"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case async
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case pending
        case running
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.Mode {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.Status {
    public var description: String { rawValue }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case async
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("async") && json["status"] == .string("succeeded") {
                    return .appliedAt(try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("async") {
                    return .async(try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("sync") {
                    return .sync(try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Sync.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sync(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Sync.coder.json(value)
                case .async(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.coder.json(value)
                case .appliedAt(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sync: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Sync.Mode

        public init() {
            self.mode = .sync
        }

        private init(mode: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Sync.Mode) {
            self.mode = mode
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Async: Hashable, Sendable, JSON.Coded {
        public let mode: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.Mode
        public var status: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.Status

        public init(status: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.Status) {
            self.status = status
            self.mode = .async
        }

        private init(
            mode: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.Mode,
            status: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async.Status
        ) {
            self.mode = mode
            self.status = status
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedAt: Hashable, Sendable, JSON.Coded {
        @Named("appliedAt")
        public var appliedAt: String
        public let mode: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.Mode
        public let status: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.Status

        public init(appliedAt: String) {
            self.appliedAt = appliedAt
            self.mode = .async
            self.status = .succeeded
        }

        private init(
            appliedAt: String,
            mode: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.Mode,
            status: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt.Status
        ) {
            self.appliedAt = appliedAt
            self.mode = mode
            self.status = status
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "pending": .pending
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue {
    public enum Configuration: Hashable, Sendable, JSON.Coded {
        indirect case setPlanItemQuantity(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity)
        indirect case setPlanItemQuantity2(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.SetPlanItemQuantity2)
        indirect case increasePlanItemQuantity(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.IncreasePlanItemQuantity)
        indirect case decreasePlanItemQuantity(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.DecreasePlanItemQuantity)
        indirect case adjustPlanItemQuantity(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration.AdjustPlanItemQuantity)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue {
    public enum OrbUpdate: Hashable, Sendable, JSON.Coded {
        indirect case sync(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Sync)
        indirect case async(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.Async)
        indirect case appliedAt(VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate.AppliedAt)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrbSubscriptionIntentValue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration
        @Named("createdAt")
        public var createdAt: String
        public var id: String
        @Named("orbSubscriptionId")
        public var orbSubscriptionId: String
        @Named("orbUpdate")
        public var orbUpdate: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate
        @Named("ownerId")
        public var ownerId: String
        public var status: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("purchaseIntentId")
        public var purchaseIntentId: String?

        public init(
            configuration: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Configuration,
            createdAt: String,
            id: String,
            orbSubscriptionId: String,
            orbUpdate: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.OrbUpdate,
            ownerId: String,
            status: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue.Status,
            updatedAt: String,
            purchaseIntentId: String? = nil
        ) {
            self.configuration = configuration
            self.createdAt = createdAt
            self.id = id
            self.orbSubscriptionId = orbSubscriptionId
            self.orbUpdate = orbUpdate
            self.ownerId = ownerId
            self.status = status
            self.updatedAt = updatedAt
            self.purchaseIntentId = purchaseIntentId
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["checkoutSessionId", "checkoutSessionUrl"]) {
                    return .checkoutSessionId(try VercelContracts4.V1.Billing.Buy.Reply.Create.CheckoutSessionId.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["purchaseIntent"]) { return .purchaseIntent(try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["orbSubscriptionIntent"]) {
                    return .orbSubscriptionIntent(try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .checkoutSessionId(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.CheckoutSessionId.coder.json(value)
                case .purchaseIntent(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.coder.json(value)
                case .orbSubscriptionIntent(let value): try VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSessionId: Hashable, Sendable, JSON.Coded {
        @Named("checkoutSessionId")
        public var checkoutSessionId: String
        @Named("checkoutSessionUrl")
        public var checkoutSessionUrl: String

        public init(checkoutSessionId: String, checkoutSessionUrl: String) {
            self.checkoutSessionId = checkoutSessionId
            self.checkoutSessionUrl = checkoutSessionUrl
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseIntent: Hashable, Sendable, JSON.Coded {
        @Named("purchaseIntent")
        public var purchaseIntent: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue

        public init(purchaseIntent: VercelContracts4.V1.Billing.Buy.Reply.Create.PurchaseIntent.PurchaseIntentValue) {
            self.purchaseIntent = purchaseIntent
        }
    }
}

extension VercelContracts4.V1.Billing.Buy.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrbSubscriptionIntent: Hashable, Sendable, JSON.Coded {
        @Named("orbSubscriptionIntent")
        public var orbSubscriptionIntent: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue

        public init(orbSubscriptionIntent: VercelContracts4.V1.Billing.Buy.Reply.Create.OrbSubscriptionIntent.OrbSubscriptionIntentValue) {
            self.orbSubscriptionIntent = orbSubscriptionIntent
        }
    }
}
