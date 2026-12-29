import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types
public import Vercel_Types_2
public import Vercel_Types_3

extension VercelContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installations: Installations.Interface, Sendable {
        public protocol Interface {
            var account: VercelContracts3.V1.Installations.Account { get }
            var member: VercelContracts3.V1.Installations.Member { get }
            var credentials: VercelContracts3.V1.Installations.Credentials { get }
            var resources: VercelContracts3.V1.Installations.Resources { get }
            var billing: VercelContracts3.V1.Installations.Billing { get }
            var products: VercelContracts3.V1.Installations.Products { get }
            func update(integrationConfigurationId: String, _ request: VercelContracts3.V1.Installations.Request.Update) async throws(Vercel.Failure)
            func create(integrationConfigurationId: String, _ request: VercelContracts3.V1.Installations.Request.Create) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts3.V1.Installations: HTTP.Interface {}

extension VercelContracts3.V1.Installations.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/installations"
        \.integrationConfigurationId
        HTTP.Body.json(VercelContracts3.V1.Installations.Request.Update.self)
    }
}

extension VercelContracts3.V1.Installations.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/installations"
        \.integrationConfigurationId
        "events"
        HTTP.Body.json(VercelContracts3.V1.Installations.Request.Create.self)
    }
}

extension VercelContracts3.V1.Installations {
    public enum Request {}
}

extension VercelContracts3.V1.Installations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts3.V1.Installations.Request.Update.Status?
        @Named("externalId")
        public var externalId: String?
        @Named("billingPlan")
        public var billingPlan: Vercel.BillingPlan?
        public var notification: Vercel.Notification?

        public init(
            status: VercelContracts3.V1.Installations.Request.Update.Status? = nil,
            externalId: String? = nil,
            billingPlan: Vercel.BillingPlan? = nil,
            notification: Vercel.Notification? = nil
        ) {
            self.status = status
            self.externalId = externalId
            self.billingPlan = billingPlan
            self.notification = notification
        }
    }
}

extension VercelContracts3.V1.Installations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var event: VercelContracts3.V1.Installations.Request.Create.Event

        public init(event: VercelContracts3.V1.Installations.Request.Create.Event) {
            self.event = event
        }
    }
}

extension VercelContracts3.V1.Installations.Request.Update.Status {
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

extension VercelContracts3.V1.Installations.Request.Update {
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

extension VercelContracts3.V1.Installations.Request.Create.Event.InstallationUpdated.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Installations.Request.Create.Event.InstallationUpdated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case installationUpdated = "installation.updated"
    }
}

extension VercelContracts3.V1.Installations.Request.Create.Event.ResourceUpdated.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Installations.Request.Create.Event.ResourceUpdated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceUpdated = "resource.updated"
    }
}

extension VercelContracts3.V1.Installations.Request.Create.Event {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("resource.updated") {
                    return .resourceUpdated(try VercelContracts3.V1.Installations.Request.Create.Event.ResourceUpdated.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("installation.updated") {
                    return .installationUpdated(try VercelContracts3.V1.Installations.Request.Create.Event.InstallationUpdated.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .installationUpdated(let value): try VercelContracts3.V1.Installations.Request.Create.Event.InstallationUpdated.coder.json(value)
                case .resourceUpdated(let value): try VercelContracts3.V1.Installations.Request.Create.Event.ResourceUpdated.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Installations.Request.Create.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallationUpdated: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts3.V1.Installations.Request.Create.Event.InstallationUpdated.TypeValue
        @Named("billingPlanId")
        public var billingPlanId: String?

        public init(billingPlanId: String? = nil) {
            self.billingPlanId = billingPlanId
            self.type = .installationUpdated
        }

        private init(type: VercelContracts3.V1.Installations.Request.Create.Event.InstallationUpdated.TypeValue, billingPlanId: String?) {
            self.type = type
            self.billingPlanId = billingPlanId
        }
    }
}

extension VercelContracts3.V1.Installations.Request.Create.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceUpdated: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts3.V1.Installations.Request.Create.Event.ResourceUpdated.TypeValue
        @Named("resourceId")
        public var resourceId: String
        @Named("productId")
        public var productId: String?

        public init(resourceId: String, productId: String? = nil) {
            self.resourceId = resourceId
            self.productId = productId
            self.type = .resourceUpdated
        }

        private init(type: VercelContracts3.V1.Installations.Request.Create.Event.ResourceUpdated.TypeValue, resourceId: String, productId: String?) {
            self.type = type
            self.resourceId = resourceId
            self.productId = productId
        }
    }
}

extension VercelContracts3.V1.Installations.Request.Create {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case installationUpdated(VercelContracts3.V1.Installations.Request.Create.Event.InstallationUpdated)
        indirect case resourceUpdated(VercelContracts3.V1.Installations.Request.Create.Event.ResourceUpdated)
        case other(JSON)
    }
}
