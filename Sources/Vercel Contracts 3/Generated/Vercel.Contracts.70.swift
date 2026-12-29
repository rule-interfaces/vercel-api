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
public import Vercel_Types_1
public import Vercel_Types_3

extension VercelContracts3.V1.Installations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var invoices: VercelContracts3.V1.Installations.Billing.Invoices { get }
            var finalize: VercelContracts3.V1.Installations.Billing.Finalize { get }
            var balance: VercelContracts3.V1.Installations.Billing.Balance { get }
            func submit(integrationConfigurationId: String, _ request: VercelContracts3.V1.Installations.Billing.Request.Submit) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Installations.Billing: HTTP.Interface {}

extension VercelContracts3.V1.Installations.Billing.Submit: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "billing"
        HTTP.Body.json(VercelContracts3.V1.Installations.Billing.Request.Submit.self)
    }
}

extension VercelContracts3.V1.Installations.Billing {
    public enum Request {}
}

extension VercelContracts3.V1.Installations.Billing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eod: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var period: Vercel.TimeRange
        public var billing: VercelContracts3.V1.Installations.Billing.Request.Submit.Billing
        public var usage: [VercelContracts3.V1.Installations.Billing.Request.Submit.Usage]

        public init(
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eod: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            period: Vercel.TimeRange,
            billing: VercelContracts3.V1.Installations.Billing.Request.Submit.Billing,
            usage: [VercelContracts3.V1.Installations.Billing.Request.Submit.Usage]
        ) {
            self.timestamp = timestamp
            self.eod = eod
            self.period = period
            self.billing = billing
            self.usage = usage
        }
    }
}

extension VercelContracts3.V1.Installations.Billing.Request.Submit.Billing {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["items"]) { return .object(try VercelContracts3.V1.Installations.Billing.Request.Submit.Billing.Object.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Vercel.Billing.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Vercel.Billing.coder).json(value)
                case .object(let value): try VercelContracts3.V1.Installations.Billing.Request.Submit.Billing.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Installations.Billing.Request.Submit.Billing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var items: [Vercel.Billing]
        public var discounts: [Vercel.Discounts]?

        public init(items: [Vercel.Billing], discounts: [Vercel.Discounts]? = nil) {
            self.items = items
            self.discounts = discounts
        }
    }
}

extension VercelContracts3.V1.Installations.Billing.Request.Submit.Usage.TypeValue {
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

extension VercelContracts3.V1.Installations.Billing.Request.Submit.Usage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case total
        case interval
        case rate
        case other(String)
    }
}

extension VercelContracts3.V1.Installations.Billing.Request.Submit {
    public enum Billing: Hashable, Sendable, JSON.Coded {
        indirect case list([Vercel.Billing])
        indirect case object(VercelContracts3.V1.Installations.Billing.Request.Submit.Billing.Object)
        case other(JSON)
    }
}

extension VercelContracts3.V1.Installations.Billing.Request.Submit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: VercelContracts3.V1.Installations.Billing.Request.Submit.Usage.TypeValue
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
            type: VercelContracts3.V1.Installations.Billing.Request.Submit.Usage.TypeValue,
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
