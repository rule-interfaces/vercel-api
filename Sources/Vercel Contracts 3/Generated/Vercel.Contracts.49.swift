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

extension VercelContracts3.V1.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts3.V1.Integrations.Configurations.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Configurations.Reply.List
        }
    }
}

extension VercelContracts3.V1.Integrations.Configurations: HTTP.Interface {}

extension VercelContracts3.V1.Integrations.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/configurations"
        HTTP.Query.form(VercelContracts3.V1.Integrations.Configurations.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Integrations.Configurations {
    public enum Request {}
}

extension VercelContracts3.V1.Integrations.Configurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var view: VercelContracts3.V1.Integrations.Configurations.Request.ListQuery.View
        @Named("installationType")
        public var installationType: VercelContracts3.V1.Integrations.Configurations.Request.ListQuery.InstallationType?
        @Named("integrationIdOrSlug")
        public var integrationIdOrSlug: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            view: VercelContracts3.V1.Integrations.Configurations.Request.ListQuery.View,
            installationType: VercelContracts3.V1.Integrations.Configurations.Request.ListQuery.InstallationType? = nil,
            integrationIdOrSlug: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.view = view
            self.installationType = installationType
            self.integrationIdOrSlug = integrationIdOrSlug
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts3.V1.Integrations.Configurations {
    public enum Reply {}
}

extension VercelContracts3.V1.Integrations.Configurations.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case integrationConfigurationList([VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList])
        indirect case integrationConfigurationList2([VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2])
        case other(JSON)
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Request.ListQuery.View {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Integrations.Configurations.Request.ListQuery.InstallationType {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Integrations.Configurations.Request.ListQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case account
        case project
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Request.ListQuery {
    public enum InstallationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case marketplace
        case external
        case provisioning
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.DisabledReason {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.InstallationType {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.Source {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.Status {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList {
    public enum InstallationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case marketplace
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.DisabledReason {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.InstallationType {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Integration.TagIds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tag_agents": .tagAgents
            case "tag_ai": .tagAi
            case "tag_analytics": .tagAnalytics
            case "tag_authentication": .tagAuthentication
            case "tag_cms": .tagCms
            case "tag_code_repository": .tagCodeRepository
            case "tag_code_review": .tagCodeReview
            case "tag_code_security": .tagCodeSecurity
            case "tag_code_testing": .tagCodeTesting
            case "tag_commerce": .tagCommerce
            case "tag_databases": .tagDatabases
            case "tag_dev_tools": .tagDevTools
            case "tag_experimentation": .tagExperimentation
            case "tag_flags": .tagFlags
            case "tag_logging": .tagLogging
            case "tag_messaging": .tagMessaging
            case "tag_monitoring": .tagMonitoring
            case "tag_observability": .tagObservability
            case "tag_payments": .tagPayments
            case "tag_performance": .tagPerformance
            case "tag_productivity": .tagProductivity
            case "tag_searching": .tagSearching
            case "tag_security": .tagSecurity
            case "tag_support_agent": .tagSupportAgent
            case "tag_testing": .tagTesting
            case "tag_video": .tagVideo
            case "tag_web_automation": .tagWebAutomation
            case "tag_workflow": .tagWorkflow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tagAgents: "tag_agents"
        case .tagAi: "tag_ai"
        case .tagAnalytics: "tag_analytics"
        case .tagAuthentication: "tag_authentication"
        case .tagCms: "tag_cms"
        case .tagCodeRepository: "tag_code_repository"
        case .tagCodeReview: "tag_code_review"
        case .tagCodeSecurity: "tag_code_security"
        case .tagCodeTesting: "tag_code_testing"
        case .tagCommerce: "tag_commerce"
        case .tagDatabases: "tag_databases"
        case .tagDevTools: "tag_dev_tools"
        case .tagExperimentation: "tag_experimentation"
        case .tagFlags: "tag_flags"
        case .tagLogging: "tag_logging"
        case .tagMessaging: "tag_messaging"
        case .tagMonitoring: "tag_monitoring"
        case .tagObservability: "tag_observability"
        case .tagPayments: "tag_payments"
        case .tagPerformance: "tag_performance"
        case .tagProductivity: "tag_productivity"
        case .tagSearching: "tag_searching"
        case .tagSecurity: "tag_security"
        case .tagSupportAgent: "tag_support_agent"
        case .tagTesting: "tag_testing"
        case .tagVideo: "tag_video"
        case .tagWebAutomation: "tag_web_automation"
        case .tagWorkflow: "tag_workflow"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Integration {
    public enum TagIds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tagAgents
        case tagAi
        case tagAnalytics
        case tagAuthentication
        case tagCms
        case tagCodeRepository
        case tagCodeReview
        case tagCodeSecurity
        case tagCodeTesting
        case tagCommerce
        case tagDatabases
        case tagDevTools
        case tagExperimentation
        case tagFlags
        case tagLogging
        case tagMessaging
        case tagMonitoring
        case tagObservability
        case tagPayments
        case tagPerformance
        case tagProductivity
        case tagSearching
        case tagSecurity
        case tagSupportAgent
        case tagTesting
        case tagVideo
        case tagWebAutomation
        case tagWorkflow
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Source {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Status {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2 {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2 {
    public enum InstallationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case marketplace
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var icon: String
        @Named("isLegacy")
        public var isLegacy: Bool
        public var name: String
        @Named("assignedBetaLabelAt")
        public var assignedBetaLabelAt: Double?
        public var flags: [String]?
        @Named("tagIds")
        public var tagIds: [VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Integration.TagIds]?

        public init(
            icon: String,
            isLegacy: Bool,
            name: String,
            assignedBetaLabelAt: Double? = nil,
            flags: [String]? = nil,
            tagIds: [VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Integration.TagIds]? = nil
        ) {
            self.icon = icon
            self.isLegacy = isLegacy
            self.name = name
            self.assignedBetaLabelAt = assignedBetaLabelAt
            self.flags = flags
            self.tagIds = tagIds
        }
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2 {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2 {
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

extension VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationConfiguration = "integration-configuration"
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integrationConfigurationList(try JSON.Array(VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    return .integrationConfigurationList2(try JSON.Array(VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.coder).parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationConfigurationList(let value): try JSON.Array(VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.coder).json(value)
                case .integrationConfigurationList2(let value): try JSON.Array(VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationConfigurationList: Hashable, Sendable, JSON.Coded {
        @Named("acceptedPoliciesInheritedFromInstallationId")
        public var acceptedPoliciesInheritedFromInstallationId: String?
        @Named("completedAt")
        public var completedAt: Double?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customerDeleteRequestedAt")
        public var customerDeleteRequestedAt: Double?
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("deleteRequestedAt")
        public var deleteRequestedAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("disabledReason")
        public var disabledReason: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.DisabledReason?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        @Named("installationType")
        public var installationType: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.InstallationType?
        @Named("integrationId")
        public var integrationId: String?
        @Named("ownerId")
        public var ownerId: String?
        public var projects: [String]?
        public var scopes: [String]?
        public var slug: String?
        public var source: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.Source?
        public var status: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.Status?
        @Named("teamId")
        public var teamId: String?
        public var type: String?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("userId")
        public var userId: String?

        public init(
            acceptedPoliciesInheritedFromInstallationId: String? = nil,
            completedAt: Double? = nil,
            createdAt: Double? = nil,
            customerDeleteRequestedAt: Double? = nil,
            deletedAt: Double? = nil,
            deleteRequestedAt: Double? = nil,
            disabledAt: Double? = nil,
            disabledReason: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.DisabledReason? = nil,
            externalId: String? = nil,
            id: String? = nil,
            installationType: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.InstallationType? = nil,
            integrationId: String? = nil,
            ownerId: String? = nil,
            projects: [String]? = nil,
            scopes: [String]? = nil,
            slug: String? = nil,
            source: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.Source? = nil,
            status: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList.Status? = nil,
            teamId: String? = nil,
            type: String? = nil,
            updatedAt: Double? = nil,
            userId: String? = nil
        ) {
            self.acceptedPoliciesInheritedFromInstallationId = acceptedPoliciesInheritedFromInstallationId
            self.completedAt = completedAt
            self.createdAt = createdAt
            self.customerDeleteRequestedAt = customerDeleteRequestedAt
            self.deletedAt = deletedAt
            self.deleteRequestedAt = deleteRequestedAt
            self.disabledAt = disabledAt
            self.disabledReason = disabledReason
            self.externalId = externalId
            self.id = id
            self.installationType = installationType
            self.integrationId = integrationId
            self.ownerId = ownerId
            self.projects = projects
            self.scopes = scopes
            self.slug = slug
            self.source = source
            self.status = status
            self.teamId = teamId
            self.type = type
            self.updatedAt = updatedAt
            self.userId = userId
        }
    }
}

extension VercelContracts3.V1.Integrations.Configurations.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationConfigurationList2: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var integration: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Integration
        @Named("integrationId")
        public var integrationId: String
        @Named("ownerId")
        public var ownerId: String
        public var scopes: [String]
        public var slug: String
        public let type: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.TypeValue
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
        public var disabledReason: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.DisabledReason?
        @Named("externalId")
        public var externalId: String?
        @Named("installationType")
        public var installationType: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.InstallationType?
        public var projects: [String]?
        public var source: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Source?
        public var status: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Status?
        @Named("teamId")
        public var teamId: String?

        public init(
            createdAt: Double,
            id: String,
            integration: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Integration,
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
            disabledReason: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.DisabledReason? = nil,
            externalId: String? = nil,
            installationType: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.InstallationType? = nil,
            projects: [String]? = nil,
            source: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Source? = nil,
            status: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Status? = nil,
            teamId: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.integration = integration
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
            integration: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Integration,
            integrationId: String,
            ownerId: String,
            scopes: [String],
            slug: String,
            type: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.TypeValue,
            updatedAt: Double,
            userId: String,
            acceptedPoliciesInheritedFromInstallationId: String?,
            completedAt: Double?,
            customerDeleteRequestedAt: Double?,
            deletedAt: Double?,
            deleteRequestedAt: Double?,
            disabledAt: Double?,
            disabledReason: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.DisabledReason?,
            externalId: String?,
            installationType: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.InstallationType?,
            projects: [String]?,
            source: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Source?,
            status: VercelContracts3.V1.Integrations.Configurations.Reply.List.IntegrationConfigurationList2.Status?,
            teamId: String?
        ) {
            self.createdAt = createdAt
            self.id = id
            self.integration = integration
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
