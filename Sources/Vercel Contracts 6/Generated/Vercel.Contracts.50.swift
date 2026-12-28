public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var invoices: VercelContracts6.V1.Installations.Billing.Invoices { get }
            var finalize: VercelContracts6.V1.Installations.Billing.Finalize { get }
            var balance: VercelContracts6.V1.Installations.Billing.Balance { get }
            func submit(integrationConfigurationId: String, _ request: VercelContracts6.V1.Installations.Billing.Request.Submit) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations.Billing: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Billing.Submit: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "billing"
        HTTP.Body.json(VercelContracts6.V1.Installations.Billing.Request.Submit.self)
    }
}

extension VercelContracts6.V1.Installations.Billing {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Billing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eod: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var period: VercelContracts6.V1.Installations.Billing.Request.Submit.Period
        public var billing: VercelContracts6.V1.Installations.Billing.Request.Submit.Billing
        public var usage: [VercelContracts6.V1.Installations.Billing.Request.Submit.Usage]

        public init(
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eod: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            period: VercelContracts6.V1.Installations.Billing.Request.Submit.Period,
            billing: VercelContracts6.V1.Installations.Billing.Request.Submit.Billing,
            usage: [VercelContracts6.V1.Installations.Billing.Request.Submit.Usage]
        ) {
            self.timestamp = timestamp
            self.eod = eod
            self.period = period
            self.billing = billing
            self.usage = usage
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object {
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

extension VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object {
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

extension VercelContracts6.V1.Installations.Billing.Request.Submit.Billing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["items"]) { return .object(try VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.List.coder).json(value)
                case .object(let value): try VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Installations.Billing.Request.Submit.Billing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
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

extension VercelContracts6.V1.Installations.Billing.Request.Submit.Billing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var items: [VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object.Items]
        public var discounts: [VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object.Discounts]?

        public init(
            items: [VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object.Items],
            discounts: [VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object.Discounts]? = nil
        ) {
            self.items = items
            self.discounts = discounts
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Request.Submit.Usage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "total": .total
            case "interval": .interval
            case "rate": .rate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .total: "total"
        case .interval: "interval"
        case .rate: "rate"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Billing.Request.Submit.Usage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case total
        case interval
        case rate
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Billing.Request.Submit {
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

extension VercelContracts6.V1.Installations.Billing.Request.Submit {
    public enum Billing: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.List])
        indirect case object(VercelContracts6.V1.Installations.Billing.Request.Submit.Billing.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Billing.Request.Submit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: VercelContracts6.V1.Installations.Billing.Request.Submit.Usage.TypeValue
        public var units: String
        @Named("dayValue")
        public var dayValue: Double
        @Named("periodValue")
        public var periodValue: Double
        @Named("resourceId")
        public var resourceId: String?
        @Named("planValue")
        public var planValue: Double?

        public init(
            name: String,
            type: VercelContracts6.V1.Installations.Billing.Request.Submit.Usage.TypeValue,
            units: String,
            dayValue: Double,
            periodValue: Double,
            resourceId: String? = nil,
            planValue: Double? = nil
        ) {
            self.name = name
            self.type = type
            self.units = units
            self.dayValue = dayValue
            self.periodValue = periodValue
            self.resourceId = resourceId
            self.planValue = planValue
        }
    }
}
