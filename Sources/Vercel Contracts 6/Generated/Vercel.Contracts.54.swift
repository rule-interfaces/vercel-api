public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types

extension VercelContracts6.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installations: Installations.Interface, Sendable {
        public protocol Interface {
            var account: VercelContracts6.V1.Installations.Account { get }
            var member: VercelContracts6.V1.Installations.Member { get }
            var credentials: VercelContracts6.V1.Installations.Credentials { get }
            var resources: VercelContracts6.V1.Installations.Resources { get }
            var billing: VercelContracts6.V1.Installations.Billing { get }
            var products: VercelContracts6.V1.Installations.Products { get }
            func update(integrationConfigurationId: String, _ request: VercelContracts6.V1.Installations.Request.Update) async throws(Vercel.Failure)
            func create(integrationConfigurationId: String, _ request: VercelContracts6.V1.Installations.Request.Create) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Installations: HTTP.Interface {}

extension VercelContracts6.V1.Installations.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/installations"
        \.integrationConfigurationId
        HTTP.Body.json(VercelContracts6.V1.Installations.Request.Update.self)
    }
}

extension VercelContracts6.V1.Installations.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "events"
        HTTP.Body.json(VercelContracts6.V1.Installations.Request.Create.self)
    }
}

extension VercelContracts6.V1.Installations {
    public enum Request {}
}

extension VercelContracts6.V1.Installations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts6.V1.Installations.Request.Update.Status?
        @Named("externalId")
        public var externalId: String?
        @Named("billingPlan")
        public var billingPlan: VercelContracts6.V1.Installations.Request.Update.BillingPlan?
        public var notification: VercelContracts6.V1.Installations.Request.Update.Notification?

        public init(
            status: VercelContracts6.V1.Installations.Request.Update.Status? = nil,
            externalId: String? = nil,
            billingPlan: VercelContracts6.V1.Installations.Request.Update.BillingPlan? = nil,
            notification: VercelContracts6.V1.Installations.Request.Update.Notification? = nil
        ) {
            self.status = status
            self.externalId = externalId
            self.billingPlan = billingPlan
            self.notification = notification
        }
    }
}

extension VercelContracts6.V1.Installations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var event: VercelContracts6.V1.Installations.Request.Create.Event

        public init(event: VercelContracts6.V1.Installations.Request.Create.Event) {
            self.event = event
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "pending": .pending
            case "onboarding": .onboarding
            case "suspended": .suspended
            case "resumed": .resumed
            case "uninstalled": .uninstalled
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .pending: "pending"
        case .onboarding: "onboarding"
        case .suspended: "suspended"
        case .resumed: "resumed"
        case .uninstalled: "uninstalled"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Update.BillingPlan.TypeValue {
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

extension VercelContracts6.V1.Installations.Request.Update.BillingPlan {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepayment
        case subscription
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Request.Update.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Update.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedDetails: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Update.Notification.Object.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "warn": .warn
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Update.Notification.Object {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Request.Update.Notification {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["level", "title"]) { return .object(try VercelContracts6.V1.Installations.Request.Update.Notification.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts6.V1.Installations.Request.Update.Notification.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Installations.Request.Update.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts6.V1.Installations.Request.Update.Notification.Object.Level
        public var title: String
        public var message: String?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(level: VercelContracts6.V1.Installations.Request.Update.Notification.Object.Level, title: String, message: String? = nil, href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.level = level
            self.title = title
            self.message = message
            self.href = href
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case pending
        case onboarding
        case suspended
        case resumed
        case uninstalled
        case error
        case other(String)
    }
}

extension VercelContracts6.V1.Installations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlan: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: VercelContracts6.V1.Installations.Request.Update.BillingPlan.TypeValue
        public var name: String
        public var description: String?
        @Named("paymentMethodRequired")
        public var paymentMethodRequired: Bool?
        public var cost: String?
        public var details: [VercelContracts6.V1.Installations.Request.Update.BillingPlan.Details]?
        @Named("highlightedDetails")
        public var highlightedDetails: [VercelContracts6.V1.Installations.Request.Update.BillingPlan.HighlightedDetails]?
        @Named("effectiveDate")
        public var effectiveDate: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            type: VercelContracts6.V1.Installations.Request.Update.BillingPlan.TypeValue,
            name: String,
            description: String? = nil,
            paymentMethodRequired: Bool? = nil,
            cost: String? = nil,
            details: [VercelContracts6.V1.Installations.Request.Update.BillingPlan.Details]? = nil,
            highlightedDetails: [VercelContracts6.V1.Installations.Request.Update.BillingPlan.HighlightedDetails]? = nil,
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

extension VercelContracts6.V1.Installations.Request.Update {
    public enum Notification: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts6.V1.Installations.Request.Update.Notification.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Installations.Request.Create.Event.InstallationUpdated.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Installations.Request.Create.Event.InstallationUpdated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case installationUpdated = "installation.updated"
    }
}

extension VercelContracts6.V1.Installations.Request.Create.Event.ResourceUpdated.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Installations.Request.Create.Event.ResourceUpdated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceUpdated = "resource.updated"
    }
}

extension VercelContracts6.V1.Installations.Request.Create.Event {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("resource.updated") {
                    return .resourceUpdated(try VercelContracts6.V1.Installations.Request.Create.Event.ResourceUpdated.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("installation.updated") {
                    return .installationUpdated(try VercelContracts6.V1.Installations.Request.Create.Event.InstallationUpdated.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .installationUpdated(let value): try VercelContracts6.V1.Installations.Request.Create.Event.InstallationUpdated.coder.json(value)
                case .resourceUpdated(let value): try VercelContracts6.V1.Installations.Request.Create.Event.ResourceUpdated.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Installations.Request.Create.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallationUpdated: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Installations.Request.Create.Event.InstallationUpdated.TypeValue
        @Named("billingPlanId")
        public var billingPlanId: String?

        public init(billingPlanId: String? = nil) {
            self.billingPlanId = billingPlanId
            self.type = .installationUpdated
        }

        private init(type: VercelContracts6.V1.Installations.Request.Create.Event.InstallationUpdated.TypeValue, billingPlanId: String?) {
            self.type = type
            self.billingPlanId = billingPlanId
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Create.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceUpdated: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts6.V1.Installations.Request.Create.Event.ResourceUpdated.TypeValue
        @Named("resourceId")
        public var resourceId: String
        @Named("productId")
        public var productId: String?

        public init(resourceId: String, productId: String? = nil) {
            self.resourceId = resourceId
            self.productId = productId
            self.type = .resourceUpdated
        }

        private init(type: VercelContracts6.V1.Installations.Request.Create.Event.ResourceUpdated.TypeValue, resourceId: String, productId: String?) {
            self.type = type
            self.resourceId = resourceId
            self.productId = productId
        }
    }
}

extension VercelContracts6.V1.Installations.Request.Create {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case installationUpdated(VercelContracts6.V1.Installations.Request.Create.Event.InstallationUpdated)
        indirect case resourceUpdated(VercelContracts6.V1.Installations.Request.Create.Event.ResourceUpdated)
        case other(JSON)
    }
}
