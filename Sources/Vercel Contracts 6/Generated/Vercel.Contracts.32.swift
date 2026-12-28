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

extension VercelContracts6.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var resolve: VercelContracts6.V1.Integrations.Configuration.Resolve { get }
            var products: VercelContracts6.V1.Integrations.Configuration.Products { get }
            func get(id: String, _ query: VercelContracts6.V1.Integrations.Configuration.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V1.Integrations.Configuration.Reply.Get
            func delete(id: String, _ query: VercelContracts6.V1.Integrations.Configuration.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration: HTTP.Interface {}

extension VercelContracts6.V1.Integrations.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/configuration"
        \.id
        HTTP.Query.form(VercelContracts6.V1.Integrations.Configuration.Request.GetQuery.self)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/integrations/configuration"
        \.id
        HTTP.Query.form(VercelContracts6.V1.Integrations.Configuration.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V1.Integrations.Configuration {
    public enum Request {}
}

extension VercelContracts6.V1.Integrations.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration {
    public enum Reply {}
}

extension VercelContracts6.V1.Integrations.Configuration.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case notification(VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification)
        indirect case integrationConfiguration(VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration)
        case other(JSON)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "original-owner-left-the-team": .originalOwnerLeftTheTeam
            case "original-owner-role-downgraded": .originalOwnerRoleDowngraded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .originalOwnerLeftTheTeam: "original-owner-left-the-team"
        case .originalOwnerRoleDowngraded: "original-owner-role-downgraded"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.InstallationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "marketplace": .marketplace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .marketplace: "marketplace"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.NotificationValue.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "info": .info
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .info: "info"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.NotificationValue {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case info
        case warn
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.ProjectSelection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "backoffice": .backoffice
            case "cli": .cli
            case "deploy-button": .deployButton
            case "external": .external
            case "import-recommended-integrations": .importRecommendedIntegrations
            case "marketplace": .marketplace
            case "oauth": .oauth
            case "organization": .organization
            case "project-overview-recommended-integrations": .projectOverviewRecommendedIntegrations
            case "resource-claims": .resourceClaims
            case "v0": .v0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .backoffice: "backoffice"
        case .cli: "cli"
        case .deployButton: "deploy-button"
        case .external: "external"
        case .importRecommendedIntegrations: "import-recommended-integrations"
        case .marketplace: "marketplace"
        case .oauth: "oauth"
        case .organization: "organization"
        case .projectOverviewRecommendedIntegrations: "project-overview-recommended-integrations"
        case .resourceClaims: "resource-claims"
        case .v0: "v0"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "onboarding": .onboarding
            case "pending": .pending
            case "ready": .ready
            case "resumed": .resumed
            case "suspended": .suspended
            case "uninstalled": .uninstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .onboarding: "onboarding"
        case .pending: "pending"
        case .ready: "ready"
        case .resumed: "resumed"
        case .suspended: "suspended"
        case .uninstalled: "uninstalled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case originalOwnerLeftTheTeam
        case originalOwnerRoleDowngraded
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification {
    public enum InstallationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case marketplace
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationValue: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.NotificationValue.Level
        public var title: String
        public var href: String?
        public var message: String?

        public init(level: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.NotificationValue.Level, title: String, href: String? = nil, message: String? = nil) {
            self.level = level
            self.title = title
            self.href = href
            self.message = message
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification {
    public enum ProjectSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backoffice
        case cli
        case deployButton
        case external
        case importRecommendedIntegrations
        case marketplace
        case oauth
        case organization
        case projectOverviewRecommendedIntegrations
        case resourceClaims
        case v0
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case onboarding
        case pending
        case ready
        case resumed
        case suspended
        case uninstalled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConfiguration = "integration-configuration"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-plan-downgrade": .accountPlanDowngrade
            case "disabled-by-admin": .disabledByAdmin
            case "disabled-by-owner": .disabledByOwner
            case "feature-not-available": .featureNotAvailable
            case "original-owner-left-the-team": .originalOwnerLeftTheTeam
            case "original-owner-role-downgraded": .originalOwnerRoleDowngraded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountPlanDowngrade: "account-plan-downgrade"
        case .disabledByAdmin: "disabled-by-admin"
        case .disabledByOwner: "disabled-by-owner"
        case .featureNotAvailable: "feature-not-available"
        case .originalOwnerLeftTheTeam: "original-owner-left-the-team"
        case .originalOwnerRoleDowngraded: "original-owner-role-downgraded"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.InstallationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "marketplace": .marketplace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .marketplace: "marketplace"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "backoffice": .backoffice
            case "cli": .cli
            case "deploy-button": .deployButton
            case "external": .external
            case "import-recommended-integrations": .importRecommendedIntegrations
            case "marketplace": .marketplace
            case "oauth": .oauth
            case "organization": .organization
            case "project-overview-recommended-integrations": .projectOverviewRecommendedIntegrations
            case "resource-claims": .resourceClaims
            case "v0": .v0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .backoffice: "backoffice"
        case .cli: "cli"
        case .deployButton: "deploy-button"
        case .external: "external"
        case .importRecommendedIntegrations: "import-recommended-integrations"
        case .marketplace: "marketplace"
        case .oauth: "oauth"
        case .organization: "organization"
        case .projectOverviewRecommendedIntegrations: "project-overview-recommended-integrations"
        case .resourceClaims: "resource-claims"
        case .v0: "v0"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "onboarding": .onboarding
            case "pending": .pending
            case "ready": .ready
            case "resumed": .resumed
            case "suspended": .suspended
            case "uninstalled": .uninstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .onboarding: "onboarding"
        case .pending: "pending"
        case .ready: "ready"
        case .resumed: "resumed"
        case .suspended: "suspended"
        case .uninstalled: "uninstalled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountPlanDowngrade
        case disabledByAdmin
        case disabledByOwner
        case featureNotAvailable
        case originalOwnerLeftTheTeam
        case originalOwnerRoleDowngraded
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration {
    public enum InstallationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case marketplace
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backoffice
        case cli
        case deployButton
        case external
        case importRecommendedIntegrations
        case marketplace
        case oauth
        case organization
        case projectOverviewRecommendedIntegrations
        case resourceClaims
        case v0
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case onboarding
        case pending
        case ready
        case resumed
        case suspended
        case uninstalled
        case other(String)
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConfiguration = "integration-configuration"
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-configuration") {
                    do throws(JSON.Error) {
                        return .notification(try VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("integration-configuration") {
                    return .integrationConfiguration(try VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notification(let value): try VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.coder.json(value)
                case .integrationConfiguration(let value): try VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("integrationId")
        public var integrationId: String
        public var notification: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.NotificationValue
        @Named("ownerId")
        public var ownerId: String
        @Named("projectSelection")
        public var projectSelection: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.ProjectSelection
        public var scopes: [String]
        public var slug: String
        public let type: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("userId")
        public var userId: String
        @Named("acceptedPoliciesInheritedFromInstallationId")
        public var acceptedPoliciesInheritedFromInstallationId: String?
        @Named("canConfigureOpenTelemetry")
        public var canConfigureOpenTelemetry: Bool?
        @Named("completedAt")
        public var completedAt: Double?
        @Named("customerDeleteRequestedAt")
        public var customerDeleteRequestedAt: Double?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deleteRequestedAt")
        public var deleteRequestedAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledReason")
        public var disabledReason: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.DisabledReason?
        @Named("externalId")
        public var externalId: String?
        @Named("installationType")
        public var installationType: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.InstallationType?
        public var projects: [String]?
        public var source: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Source?
        public var status: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Status?
        @Named("teamId")
        public var teamId: String?

        public init(
            createdAt: Double,
            id: String,
            integrationId: String,
            notification: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.NotificationValue,
            ownerId: String,
            projectSelection: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.ProjectSelection,
            scopes: [String],
            slug: String,
            updatedAt: Double,
            userId: String,
            acceptedPoliciesInheritedFromInstallationId: String? = nil,
            canConfigureOpenTelemetry: Bool? = nil,
            completedAt: Double? = nil,
            customerDeleteRequestedAt: Double? = nil,
            deletedAt: Double? = nil,
            deleteRequestedAt: Double? = nil,
            disabledAt: Double? = nil,
            disabledReason: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.DisabledReason? = nil,
            externalId: String? = nil,
            installationType: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.InstallationType? = nil,
            projects: [String]? = nil,
            source: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Source? = nil,
            status: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Status? = nil,
            teamId: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.integrationId = integrationId
            self.notification = notification
            self.ownerId = ownerId
            self.projectSelection = projectSelection
            self.scopes = scopes
            self.slug = slug
            self.updatedAt = updatedAt
            self.userId = userId
            self.acceptedPoliciesInheritedFromInstallationId = acceptedPoliciesInheritedFromInstallationId
            self.canConfigureOpenTelemetry = canConfigureOpenTelemetry
            self.completedAt = completedAt
            self.customerDeleteRequestedAt = customerDeleteRequestedAt
            self.deletedAt = deletedAt
            self.deleteRequestedAt = deleteRequestedAt
            self.disabledAt = disabledAt
            self.disabledReason = disabledReason
            self.externalId = externalId
            self.installationType = installationType
            self.projects = projects
            self.source = source
            self.status = status
            self.teamId = teamId
            self.type = .integrationConfiguration
        }

        private init(
            createdAt: Double,
            id: String,
            integrationId: String,
            notification: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.NotificationValue,
            ownerId: String,
            projectSelection: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.ProjectSelection,
            scopes: [String],
            slug: String,
            type: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.TypeValue,
            updatedAt: Double,
            userId: String,
            acceptedPoliciesInheritedFromInstallationId: String?,
            canConfigureOpenTelemetry: Bool?,
            completedAt: Double?,
            customerDeleteRequestedAt: Double?,
            deletedAt: Double?,
            deleteRequestedAt: Double?,
            disabledAt: Double?,
            disabledReason: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.DisabledReason?,
            externalId: String?,
            installationType: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.InstallationType?,
            projects: [String]?,
            source: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Source?,
            status: VercelContracts6.V1.Integrations.Configuration.Reply.Get.Notification.Status?,
            teamId: String?
        ) {
            self.createdAt = createdAt
            self.id = id
            self.integrationId = integrationId
            self.notification = notification
            self.ownerId = ownerId
            self.projectSelection = projectSelection
            self.scopes = scopes
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.userId = userId
            self.acceptedPoliciesInheritedFromInstallationId = acceptedPoliciesInheritedFromInstallationId
            self.canConfigureOpenTelemetry = canConfigureOpenTelemetry
            self.completedAt = completedAt
            self.customerDeleteRequestedAt = customerDeleteRequestedAt
            self.deletedAt = deletedAt
            self.deleteRequestedAt = deleteRequestedAt
            self.disabledAt = disabledAt
            self.disabledReason = disabledReason
            self.externalId = externalId
            self.installationType = installationType
            self.projects = projects
            self.source = source
            self.status = status
            self.teamId = teamId
        }
    }
}

extension VercelContracts6.V1.Integrations.Configuration.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("integrationId")
        public var integrationId: String
        @Named("ownerId")
        public var ownerId: String
        public var scopes: [String]
        public var slug: String
        public let type: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("userId")
        public var userId: String
        @Named("acceptedPoliciesInheritedFromInstallationId")
        public var acceptedPoliciesInheritedFromInstallationId: String?
        @Named("completedAt")
        public var completedAt: Double?
        @Named("customerDeleteRequestedAt")
        public var customerDeleteRequestedAt: Double?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deleteRequestedAt")
        public var deleteRequestedAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledReason")
        public var disabledReason: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.DisabledReason?
        @Named("externalId")
        public var externalId: String?
        @Named("installationType")
        public var installationType: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.InstallationType?
        public var projects: [String]?
        public var source: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Source?
        public var status: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Status?
        @Named("teamId")
        public var teamId: String?

        public init(
            createdAt: Double,
            id: String,
            integrationId: String,
            ownerId: String,
            scopes: [String],
            slug: String,
            updatedAt: Double,
            userId: String,
            acceptedPoliciesInheritedFromInstallationId: String? = nil,
            completedAt: Double? = nil,
            customerDeleteRequestedAt: Double? = nil,
            deletedAt: Double? = nil,
            deleteRequestedAt: Double? = nil,
            disabledAt: Double? = nil,
            disabledReason: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.DisabledReason? = nil,
            externalId: String? = nil,
            installationType: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.InstallationType? = nil,
            projects: [String]? = nil,
            source: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Source? = nil,
            status: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Status? = nil,
            teamId: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.integrationId = integrationId
            self.ownerId = ownerId
            self.scopes = scopes
            self.slug = slug
            self.updatedAt = updatedAt
            self.userId = userId
            self.acceptedPoliciesInheritedFromInstallationId = acceptedPoliciesInheritedFromInstallationId
            self.completedAt = completedAt
            self.customerDeleteRequestedAt = customerDeleteRequestedAt
            self.deletedAt = deletedAt
            self.deleteRequestedAt = deleteRequestedAt
            self.disabledAt = disabledAt
            self.disabledReason = disabledReason
            self.externalId = externalId
            self.installationType = installationType
            self.projects = projects
            self.source = source
            self.status = status
            self.teamId = teamId
            self.type = .integrationConfiguration
        }

        private init(
            createdAt: Double,
            id: String,
            integrationId: String,
            ownerId: String,
            scopes: [String],
            slug: String,
            type: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.TypeValue,
            updatedAt: Double,
            userId: String,
            acceptedPoliciesInheritedFromInstallationId: String?,
            completedAt: Double?,
            customerDeleteRequestedAt: Double?,
            deletedAt: Double?,
            deleteRequestedAt: Double?,
            disabledAt: Double?,
            disabledReason: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.DisabledReason?,
            externalId: String?,
            installationType: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.InstallationType?,
            projects: [String]?,
            source: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Source?,
            status: VercelContracts6.V1.Integrations.Configuration.Reply.Get.IntegrationConfiguration.Status?,
            teamId: String?
        ) {
            self.createdAt = createdAt
            self.id = id
            self.integrationId = integrationId
            self.ownerId = ownerId
            self.scopes = scopes
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.userId = userId
            self.acceptedPoliciesInheritedFromInstallationId = acceptedPoliciesInheritedFromInstallationId
            self.completedAt = completedAt
            self.customerDeleteRequestedAt = customerDeleteRequestedAt
            self.deletedAt = deletedAt
            self.deleteRequestedAt = deleteRequestedAt
            self.disabledAt = disabledAt
            self.disabledReason = disabledReason
            self.externalId = externalId
            self.installationType = installationType
            self.projects = projects
            self.source = source
            self.status = status
            self.teamId = teamId
        }
    }
}
