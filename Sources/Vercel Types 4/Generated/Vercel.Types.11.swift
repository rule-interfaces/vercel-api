import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

extension Vercel {
    public enum CreateDrainReply: Hashable, Sendable, JSON.Coded {
        indirect case object(Vercel.CreateDrainReply.Object)
        indirect case integrationConfigurationUri(Vercel.CreateDrainReply.IntegrationConfigurationUri)
        case other(JSON)
    }
}

extension Vercel.CreateDrainReply.Object.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension Vercel.CreateDrainReply.Object.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension Vercel.CreateDrainReply.Object {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension Vercel.CreateDrainReply.Object {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension Vercel.CreateDrainReply.IntegrationConfigurationUri.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "auto-paused-delivery-errors": .autoPausedDeliveryErrors
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "limits-exceeded": .limitsExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .autoPausedDeliveryErrors: "auto-paused-delivery-errors"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .limitsExceeded: "limits-exceeded"
        case .other(let value): value
        }
    }
}

extension Vercel.CreateDrainReply.IntegrationConfigurationUri.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            case "errored": .errored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .errored: "errored"
        case .other(let value): value
        }
    }
}

extension Vercel.CreateDrainReply.IntegrationConfigurationUri {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case autoPausedDeliveryErrors
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case limitsExceeded
        case other(String)
    }
}

extension Vercel.CreateDrainReply.IntegrationConfigurationUri {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case errored
        case other(String)
    }
}

extension Vercel.CreateDrainReply {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["createdAt", "delivery", "id", "name", "ownerId", "schemas", "source", "updatedAt"]) {
                    do throws(JSON.Error) {
                        return .object(try Vercel.CreateDrainReply.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Vercel.has(json, ["createdAt", "delivery", "id", "name", "ownerId", "schemas", "source", "updatedAt"]) {
                    return .integrationConfigurationUri(try Vercel.CreateDrainReply.IntegrationConfigurationUri.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Vercel.CreateDrainReply.Object.coder.json(value)
                case .integrationConfigurationUri(let value): try Vercel.CreateDrainReply.IntegrationConfigurationUri.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.CreateDrainReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: Vercel.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: Vercel.Schemas
        public var source: Vercel.Source2
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: Vercel.CreateDrainReply.Object.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [Vercel.Sampling]?
        public var status: Vercel.CreateDrainReply.Object.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: Vercel.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: Vercel.FilterV2?

        public init(
            createdAt: Double,
            delivery: Vercel.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: Vercel.Schemas,
            source: Vercel.Source2,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: Vercel.CreateDrainReply.Object.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [Vercel.Sampling]? = nil,
            status: Vercel.CreateDrainReply.Object.Status? = nil,
            teamId: String? = nil,
            deliveryStats: Vercel.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: Vercel.FilterV2? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
        }
    }
}

extension Vercel.CreateDrainReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationConfigurationUri: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var delivery: Vercel.Delivery
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var schemas: Vercel.Schemas
        public var source: Vercel.Source2
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("disabledReason")
        public var disabledReason: Vercel.CreateDrainReply.IntegrationConfigurationUri.DisabledReason?
        @Named("firstErrorTimestamp")
        public var firstErrorTimestamp: Double?
        @Named("projectIds")
        public var projectIds: [String]?
        public var sampling: [Vercel.Sampling]?
        public var status: Vercel.CreateDrainReply.IntegrationConfigurationUri.Status?
        @Named("teamId")
        public var teamId: String?
        @Named("deliveryStats")
        public var deliveryStats: Vercel.DeliveryStats?
        @Named("enableAutoPause")
        public var enableAutoPause: Bool?
        @Named("filterV2")
        public var filterV2: Vercel.FilterV2?
        @Named("integrationConfigurationUri")
        public var integrationConfigurationUri: String?
        @Named("integrationIcon")
        public var integrationIcon: String?
        @Named("integrationWebsite")
        public var integrationWebsite: String?
        @Named("projectAccess")
        public var projectAccess: Vercel.ProjectAccess?

        public init(
            createdAt: Double,
            delivery: Vercel.Delivery,
            id: String,
            name: String,
            ownerId: String,
            schemas: Vercel.Schemas,
            source: Vercel.Source2,
            updatedAt: Double,
            disabledAt: Double? = nil,
            disabledBy: String? = nil,
            disabledReason: Vercel.CreateDrainReply.IntegrationConfigurationUri.DisabledReason? = nil,
            firstErrorTimestamp: Double? = nil,
            projectIds: [String]? = nil,
            sampling: [Vercel.Sampling]? = nil,
            status: Vercel.CreateDrainReply.IntegrationConfigurationUri.Status? = nil,
            teamId: String? = nil,
            deliveryStats: Vercel.DeliveryStats? = nil,
            enableAutoPause: Bool? = nil,
            filterV2: Vercel.FilterV2? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectAccess: Vercel.ProjectAccess? = nil
        ) {
            self.createdAt = createdAt
            self.delivery = delivery
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.schemas = schemas
            self.source = source
            self.updatedAt = updatedAt
            self.disabledAt = disabledAt
            self.disabledBy = disabledBy
            self.disabledReason = disabledReason
            self.firstErrorTimestamp = firstErrorTimestamp
            self.projectIds = projectIds
            self.sampling = sampling
            self.status = status
            self.teamId = teamId
            self.deliveryStats = deliveryStats
            self.enableAutoPause = enableAutoPause
            self.filterV2 = filterV2
            self.integrationConfigurationUri = integrationConfigurationUri
            self.integrationIcon = integrationIcon
            self.integrationWebsite = integrationWebsite
            self.projectAccess = projectAccess
        }
    }
}
