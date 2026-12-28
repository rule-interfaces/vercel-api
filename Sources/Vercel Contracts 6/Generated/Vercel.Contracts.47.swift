public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Installations.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func create(
                integrationConfigurationId: String,
                _ request: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Billing.Invoices.Reply.Create
            func get(integrationConfigurationId: String, invoiceId: String) async throws(Vercel.Failure) -> VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get
            func actions(integrationConfigurationId: String, invoiceId: String, _ request: VercelContracts6.V1.Installations.Billing.Invoices.Request.ActionsBody) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Billing.Invoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "billing/invoices"
        HTTP.Body.json(VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.self)
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/installations"
        \.integrationConfigurationId
        "billing/invoices"
        \.invoiceId
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Actions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "billing/invoices"
        \.invoiceId
        "actions"
        HTTP.Body.json(VercelContracts6.V1.Installations.Billing.Invoices.Request.ActionsBody.self)
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("invoiceDate")
        public var invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var period: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Period
        public var items: [VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Items]
        @Named("externalId")
        public var externalId: String?
        public var memo: String?
        public var discounts: [VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Discounts]?
        public var final: Bool?
        public var test: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Test?

        public init(
            invoiceDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            period: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Period,
            items: [VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Items],
            externalId: String? = nil,
            memo: String? = nil,
            discounts: [VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Discounts]? = nil,
            final: Bool? = nil,
            test: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Test? = nil
        ) {
            self.invoiceDate = invoiceDate
            self.period = period
            self.items = items
            self.externalId = externalId
            self.memo = memo
            self.discounts = discounts
            self.final = final
            self.test = test
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionsBody: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts6.V1.Installations.Billing.Invoices.Request.ActionsBody.Action
        public var reason: String
        public var total: String

        public init(reason: String, total: String) {
            self.reason = reason
            self.total = total
            self.action = .refund
        }

        private init(action: VercelContracts6.V1.Installations.Billing.Invoices.Request.ActionsBody.Action, reason: String, total: String) {
            self.action = action
            self.reason = reason
            self.total = total
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices {
    public enum Reply {}
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("invoiceId")
        public var invoiceId: String?
        public var test: Bool?
        @Named("validationErrors")
        public var validationErrors: [String]?

        public init(invoiceId: String? = nil, test: Bool? = nil, validationErrors: [String]? = nil) {
            self.invoiceId = invoiceId
            self.test = test
            self.validationErrors = validationErrors
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var created: String
        @Named("invoiceDate")
        public var invoiceDate: String
        @Named("invoiceId")
        public var invoiceId: String
        public var items: [VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.Items]
        public var period: VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.Period
        public var state: VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.State
        public var total: String
        public var updated: String
        public var discounts: [VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.Discounts]?
        @Named("externalId")
        public var externalId: String?
        @Named("invoiceNumber")
        public var invoiceNumber: String?
        public var memo: String?
        @Named("outstandingTotal")
        public var outstandingTotal: String?
        @Named("paidAt")
        public var paidAt: String?
        @Named("paidTotal")
        public var paidTotal: String?
        @Named("pendingRefundTotal")
        public var pendingRefundTotal: String?
        @Named("refundedAt")
        public var refundedAt: String?
        @Named("refundedTotal")
        public var refundedTotal: String?
        @Named("refundReason")
        public var refundReason: String?
        @Named("refundTotal")
        public var refundTotal: String?
        public var test: Bool?

        public init(
            created: String,
            invoiceDate: String,
            invoiceId: String,
            items: [VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.Items],
            period: VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.Period,
            state: VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.State,
            total: String,
            updated: String,
            discounts: [VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.Discounts]? = nil,
            externalId: String? = nil,
            invoiceNumber: String? = nil,
            memo: String? = nil,
            outstandingTotal: String? = nil,
            paidAt: String? = nil,
            paidTotal: String? = nil,
            pendingRefundTotal: String? = nil,
            refundedAt: String? = nil,
            refundedTotal: String? = nil,
            refundReason: String? = nil,
            refundTotal: String? = nil,
            test: Bool? = nil
        ) {
            self.created = created
            self.invoiceDate = invoiceDate
            self.invoiceId = invoiceId
            self.items = items
            self.period = period
            self.state = state
            self.total = total
            self.updated = updated
            self.discounts = discounts
            self.externalId = externalId
            self.invoiceNumber = invoiceNumber
            self.memo = memo
            self.outstandingTotal = outstandingTotal
            self.paidAt = paidAt
            self.paidTotal = paidTotal
            self.pendingRefundTotal = pendingRefundTotal
            self.refundedAt = refundedAt
            self.refundedTotal = refundedTotal
            self.refundReason = refundReason
            self.refundTotal = refundTotal
            self.test = test
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Test.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paid": .paid
            case "notpaid": .notpaid
            case "overdue": .overdue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paid: "paid"
        case .notpaid: "notpaid"
        case .overdue: "overdue"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Test {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paid
        case notpaid
        case overdue
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Period: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.start = start
            self.end = end
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("billingPlanId")
        public var billingPlanId: String
        public var name: String
        public var price: String
        public var quantity: Double
        public var units: String
        public var total: String
        @Named("resourceId")
        public var resourceId: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var details: String?

        public init(
            billingPlanId: String,
            name: String,
            price: String,
            quantity: Double,
            units: String,
            total: String,
            resourceId: String? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            details: String? = nil
        ) {
            self.billingPlanId = billingPlanId
            self.name = name
            self.price = price
            self.quantity = quantity
            self.units = units
            self.total = total
            self.resourceId = resourceId
            self.start = start
            self.end = end
            self.details = details
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        @Named("billingPlanId")
        public var billingPlanId: String
        public var name: String
        public var amount: String
        @Named("resourceId")
        public var resourceId: String?
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var details: String?

        public init(
            billingPlanId: String,
            name: String,
            amount: String,
            resourceId: String? = nil,
            start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            details: String? = nil
        ) {
            self.billingPlanId = billingPlanId
            self.name = name
            self.amount = amount
            self.resourceId = resourceId
            self.start = start
            self.end = end
            self.details = details
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var validate: Bool?
        public var result: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Test.Result?

        public init(validate: Bool? = nil, result: VercelContracts6.V1.Installations.Billing.Invoices.Request.Create.Test.Result? = nil) {
            self.validate = validate
            self.result = result
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "invoiced": .invoiced
            case "notpaid": .notpaid
            case "overdue": .overdue
            case "paid": .paid
            case "pending": .pending
            case "refund_requested": .refundRequested
            case "refunded": .refunded
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .invoiced: "invoiced"
        case .notpaid: "notpaid"
        case .overdue: "overdue"
        case .paid: "paid"
        case .pending: "pending"
        case .refundRequested: "refund_requested"
        case .refunded: "refunded"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: String
        @Named("billingPlanId")
        public var billingPlanId: String
        public var name: String
        public var details: String?
        public var end: String?
        @Named("resourceId")
        public var resourceId: String?
        public var start: String?

        public init(amount: String, billingPlanId: String, name: String, details: String? = nil, end: String? = nil, resourceId: String? = nil, start: String? = nil) {
            self.amount = amount
            self.billingPlanId = billingPlanId
            self.name = name
            self.details = details
            self.end = end
            self.resourceId = resourceId
            self.start = start
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("billingPlanId")
        public var billingPlanId: String
        public var name: String
        public var price: String
        public var quantity: Double
        public var total: String
        public var units: String
        public var details: String?
        public var end: String?
        @Named("resourceId")
        public var resourceId: String?
        public var start: String?

        public init(
            billingPlanId: String,
            name: String,
            price: String,
            quantity: Double,
            total: String,
            units: String,
            details: String? = nil,
            end: String? = nil,
            resourceId: String? = nil,
            start: String? = nil
        ) {
            self.billingPlanId = billingPlanId
            self.name = name
            self.price = price
            self.quantity = quantity
            self.total = total
            self.units = units
            self.details = details
            self.end = end
            self.resourceId = resourceId
            self.start = start
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Period: Hashable, Sendable, JSON.Coded {
        public var end: String
        public var start: String

        public init(end: String, start: String) {
            self.end = end
            self.start = start
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Reply.Get {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case invoiced
        case notpaid
        case overdue
        case paid
        case pending
        case refundRequested
        case refunded
        case scheduled
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.ActionsBody.Action {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Installations.Billing.Invoices.Request.ActionsBody {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refund
    }
}
