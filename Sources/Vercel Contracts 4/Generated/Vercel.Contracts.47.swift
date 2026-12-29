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
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts4.V1.Storage.Stores.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Direct: Direct.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.CreateQuery,
                _ request: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct: HTTP.Interface {}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/storage/stores/integration/direct"
        HTTP.Query.form(VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.self)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct {
    public enum Request {}
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationProductIdOrSlug")
        public var integrationProductIdOrSlug: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.IntegrationProductIdOrSlug
        public var metadata: [String: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Metadata]?
        @Named("externalId")
        public var externalId: String?
        @Named("protocolSettings")
        public var protocolSettings: JSON?
        public var source: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Source?
        @Named("billingPlanId")
        public var billingPlanId: String?
        @Named("paymentMethodId")
        public var paymentMethodId: String?
        @Named("prepaymentAmountCents")
        public var prepaymentAmountCents: Double?

        public init(
            name: String,
            integrationConfigurationId: String,
            integrationProductIdOrSlug: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.IntegrationProductIdOrSlug,
            metadata: [String: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Metadata]? = nil,
            externalId: String? = nil,
            protocolSettings: JSON? = nil,
            source: VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Source? = nil,
            billingPlanId: String? = nil,
            paymentMethodId: String? = nil,
            prepaymentAmountCents: Double? = nil
        ) {
            self.name = name
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationProductIdOrSlug = integrationProductIdOrSlug
            self.metadata = metadata
            self.externalId = externalId
            self.protocolSettings = protocolSettings
            self.source = source
            self.billingPlanId = billingPlanId
            self.paymentMethodId = paymentMethodId
            self.prepaymentAmountCents = prepaymentAmountCents
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct {
    public enum Reply {}
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var store: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store?

        @inline(never)
        public init(store: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store? = nil) {
            self.store = store
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.IntegrationProductIdOrSlug {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .any(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any2(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try JSON.coder.json(value)
                case .any2(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Metadata {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberList(try JSON.Array(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "marketplace": .marketplace
            case "deploy-button": .deployButton
            case "external": .external
            case "v0": .v0
            case "resource-claims": .resourceClaims
            case "cli": .cli
            case "oauth": .oauth
            case "backoffice": .backoffice
            case "import-recommended-integrations": .importRecommendedIntegrations
            case "project-overview-recommended-integrations": .projectOverviewRecommendedIntegrations
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .marketplace: "marketplace"
        case .deployButton: "deploy-button"
        case .external: "external"
        case .v0: "v0"
        case .resourceClaims: "resource-claims"
        case .cli: "cli"
        case .oauth: "oauth"
        case .backoffice: "backoffice"
        case .importRecommendedIntegrations: "import-recommended-integrations"
        case .projectOverviewRecommendedIntegrations: "project-overview-recommended-integrations"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create {
    public enum IntegrationProductIdOrSlug: Hashable, Sendable, JSON.Coded {
        indirect case any(JSON)
        indirect case any2(JSON)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case textList([String])
        indirect case numberList([Double])
        case other(JSON)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case marketplace
        case deployButton
        case external
        case v0
        case resourceClaims
        case cli
        case oauth
        case backoffice
        case importRecommendedIntegrations
        case projectOverviewRecommendedIntegrations
        case organization
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "error": .error
            case "initializing": .initializing
            case "limits-exceeded-suspended": .limitsExceededSuspended
            case "limits-exceeded-suspended-store-count": .limitsExceededSuspendedStoreCount
            case "onboarding": .onboarding
            case "suspended": .suspended
            case "uninstalled": .uninstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .error: "error"
        case .initializing: "initializing"
        case .limitsExceededSuspended: "limits-exceeded-suspended"
        case .limitsExceededSuspendedStoreCount: "limits-exceeded-suspended-store-count"
        case .onboarding: "onboarding"
        case .suspended: "suspended"
        case .uninstalled: "uninstalled"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.AvailableCredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.CredentialTypesTransitions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities {
    public enum AvailableCredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities {
    public enum CredentialTypesTransitions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition.To {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition {
    public enum To: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ExternalResourceStatus {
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

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Metadata {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberList(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Ownership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linked": .linked
            case "owned": .owned
            case "sandbox": .sandbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linked: "linked"
        case .owned: "owned"
        case .sandbox: "sandbox"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ProjectConnectionScopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read-write:deployment": .readWriteDeployment
            case "read-write:deployment-check": .readWriteDeploymentCheck
            case "read-write:domain": .readWriteDomain
            case "read-write:drains": .readWriteDrains
            case "read-write:global-project-env-vars": .readWriteGlobalProjectEnvVars
            case "read-write:integration-deployment-action": .readWriteIntegrationDeploymentAction
            case "read-write:log-drain": .readWriteLogDrain
            case "read-write:project-env-vars": .readWriteProjectEnvVars
            case "read-write:project-protection-bypass": .readWriteProjectProtectionBypass
            case "read:deployment": .readDeployment
            case "read:domain": .readDomain
            case "read:project": .readProject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readWriteDeployment: "read-write:deployment"
        case .readWriteDeploymentCheck: "read-write:deployment-check"
        case .readWriteDomain: "read-write:domain"
        case .readWriteDrains: "read-write:drains"
        case .readWriteGlobalProjectEnvVars: "read-write:global-project-env-vars"
        case .readWriteIntegrationDeploymentAction: "read-write:integration-deployment-action"
        case .readWriteLogDrain: "read-write:log-drain"
        case .readWriteProjectEnvVars: "read-write:project-env-vars"
        case .readWriteProjectProtectionBypass: "read-write:project-protection-bypass"
        case .readDeployment: "read:deployment"
        case .readDomain: "read:domain"
        case .readProject: "read:project"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Tags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "authentication": .authentication
            case "blob": .blob
            case "checks": .checks
            case "drains": .drains
            case "edge-config": .edgeConfig
            case "experimentation": .experimentation
            case "kv": .kv
            case "libsql": .libsql
            case "logDrain": .logDrain
            case "mcp": .mcp
            case "messaging": .messaging
            case "mysql": .mysql
            case "observability": .observability
            case "other": .other
            case "postgres": .postgres
            case "rds": .rds
            case "redis": .redis
            case "sqlite": .sqlite
            case "storage": .storage
            case "tag_agents": .tagAgents
            case "tag_ai": .tagAi
            case "tag_analytics": .tagAnalytics
            case "tag_authentication": .tagAuthentication
            case "tag_checks": .tagChecks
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
            case "tag_logDrain": .tagLogDrain
            case "tag_logging": .tagLogging
            case "tag_messaging": .tagMessaging
            case "tag_monitoring": .tagMonitoring
            case "tag_observability": .tagObservability
            case "tag_other": .tagOther
            case "tag_payments": .tagPayments
            case "tag_performance": .tagPerformance
            case "tag_productivity": .tagProductivity
            case "tag_searching": .tagSearching
            case "tag_security": .tagSecurity
            case "tag_storage": .tagStorage
            case "tag_support_agent": .tagSupportAgent
            case "tag_testing": .tagTesting
            case "tag_traceDrain": .tagTraceDrain
            case "tag_video": .tagVideo
            case "tag_web_automation": .tagWebAutomation
            case "tag_workflow": .tagWorkflow
            case "traceDrain": .traceDrain
            case "vector": .vector
            case "video": .video
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .authentication: "authentication"
        case .blob: "blob"
        case .checks: "checks"
        case .drains: "drains"
        case .edgeConfig: "edge-config"
        case .experimentation: "experimentation"
        case .kv: "kv"
        case .libsql: "libsql"
        case .logDrain: "logDrain"
        case .mcp: "mcp"
        case .messaging: "messaging"
        case .mysql: "mysql"
        case .observability: "observability"
        case .other: "other"
        case .postgres: "postgres"
        case .rds: "rds"
        case .redis: "redis"
        case .sqlite: "sqlite"
        case .storage: "storage"
        case .tagAgents: "tag_agents"
        case .tagAi: "tag_ai"
        case .tagAnalytics: "tag_analytics"
        case .tagAuthentication: "tag_authentication"
        case .tagChecks: "tag_checks"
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
        case .tagLogDrain: "tag_logDrain"
        case .tagLogging: "tag_logging"
        case .tagMessaging: "tag_messaging"
        case .tagMonitoring: "tag_monitoring"
        case .tagObservability: "tag_observability"
        case .tagOther: "tag_other"
        case .tagPayments: "tag_payments"
        case .tagPerformance: "tag_performance"
        case .tagProductivity: "tag_productivity"
        case .tagSearching: "tag_searching"
        case .tagSecurity: "tag_security"
        case .tagStorage: "tag_storage"
        case .tagSupportAgent: "tag_support_agent"
        case .tagTesting: "tag_testing"
        case .tagTraceDrain: "tag_traceDrain"
        case .tagVideo: "tag_video"
        case .tagWebAutomation: "tag_web_automation"
        case .tagWorkflow: "tag_workflow"
        case .traceDrain: "traceDrain"
        case .vector: "vector"
        case .video: "video"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.CredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add_drain": .addDrain
            case "configure_project_connections": .configureProjectConnections
            case "connect_to_project": .connectToProject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addDrain: "add_drain"
        case .configureProjectConnections: "configure_project_connections"
        case .connectToProject: "connect_to_project"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addDrain
        case configureProjectConnections
        case connectToProject
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions.TypeValue

        public init(type: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var title: String
        public var actions: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions]?

        public init(content: String, title: String, actions: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions]? = nil) {
            self.content = content
            self.title = title
            self.actions = actions
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.CredentialTypesCreate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities {
    public enum CredentialTypesCreate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens.Beta {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens {
    public enum Beta: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var billable: Bool?
        public var checks: Bool?
        @Named("connectedImportResource")
        public var connectedImportResource: Bool?
        @Named("connectedProvisioning")
        public var connectedProvisioning: Bool?
        @Named("credentialTypesCreate")
        public var credentialTypesCreate: [[VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.CredentialTypesCreate]]?
        @Named("flexCommitEligible")
        public var flexCommitEligible: Bool?
        @Named("importResource")
        public var importResource: Bool?
        @Named("maxAllowedTeams")
        public var maxAllowedTeams: Double?
        public var mcp: Bool?
        @Named("mcpConfiguration")
        public var mcpConfiguration: Bool?
        @Named("mcpReadonly")
        public var mcpReadonly: Bool?
        @Named("multipleConnectedAccounts")
        public var multipleConnectedAccounts: Bool?
        @Named("nativeImportResource")
        public var nativeImportResource: Bool?
        public var provisioning: Bool?
        @Named("requiresBrowserInstall")
        public var requiresBrowserInstall: Bool?
        @Named("secretRotation")
        public var secretRotation: Vercel.SecretRotation?
        public var sso: Bool?
        @Named("templateCloneOnly")
        public var templateCloneOnly: Bool?
        public var transferable: Bool?
        @Named("updateConfiguration")
        public var updateConfiguration: Bool?
        @Named("v0Flavors")
        public var v0Flavors: Bool?

        public init(
            billable: Bool? = nil,
            checks: Bool? = nil,
            connectedImportResource: Bool? = nil,
            connectedProvisioning: Bool? = nil,
            credentialTypesCreate: [[VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.CredentialTypesCreate]]? = nil,
            flexCommitEligible: Bool? = nil,
            importResource: Bool? = nil,
            maxAllowedTeams: Double? = nil,
            mcp: Bool? = nil,
            mcpConfiguration: Bool? = nil,
            mcpReadonly: Bool? = nil,
            multipleConnectedAccounts: Bool? = nil,
            nativeImportResource: Bool? = nil,
            provisioning: Bool? = nil,
            requiresBrowserInstall: Bool? = nil,
            secretRotation: Vercel.SecretRotation? = nil,
            sso: Bool? = nil,
            templateCloneOnly: Bool? = nil,
            transferable: Bool? = nil,
            updateConfiguration: Bool? = nil,
            v0Flavors: Bool? = nil
        ) {
            self.billable = billable
            self.checks = checks
            self.connectedImportResource = connectedImportResource
            self.connectedProvisioning = connectedProvisioning
            self.credentialTypesCreate = credentialTypesCreate
            self.flexCommitEligible = flexCommitEligible
            self.importResource = importResource
            self.maxAllowedTeams = maxAllowedTeams
            self.mcp = mcp
            self.mcpConfiguration = mcpConfiguration
            self.mcpReadonly = mcpReadonly
            self.multipleConnectedAccounts = multipleConnectedAccounts
            self.nativeImportResource = nativeImportResource
            self.provisioning = provisioning
            self.requiresBrowserInstall = requiresBrowserInstall
            self.secretRotation = secretRotation
            self.sso = sso
            self.templateCloneOnly = templateCloneOnly
            self.transferable = transferable
            self.updateConfiguration = updateConfiguration
            self.v0Flavors = v0Flavors
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcResourceTokens: Hashable, Sendable, JSON.Coded {
        public let beta: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens.Beta

        public init() {
            self.beta = .`true`
        }

        private init(beta: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens.Beta) {
            self.beta = beta
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.LogDrainStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.PrimaryProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "authentication": .authentication
            case "checks": .checks
            case "experimentation": .experimentation
            case "logDrain": .logDrain
            case "messaging": .messaging
            case "observability": .observability
            case "other": .other
            case "storage": .storage
            case "traceDrain": .traceDrain
            case "video": .video
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .authentication: "authentication"
        case .checks: "checks"
        case .experimentation: "experimentation"
        case .logDrain: "logDrain"
        case .messaging: "messaging"
        case .observability: "observability"
        case .other: "other"
        case .storage: "storage"
        case .traceDrain: "traceDrain"
        case .video: "video"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.SupportedProtocols {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "authentication": .authentication
            case "checks": .checks
            case "experimentation": .experimentation
            case "logDrain": .logDrain
            case "messaging": .messaging
            case "observability": .observability
            case "other": .other
            case "storage": .storage
            case "traceDrain": .traceDrain
            case "video": .video
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .authentication: "authentication"
        case .checks: "checks"
        case .experimentation: "experimentation"
        case .logDrain: "logDrain"
        case .messaging: "messaging"
        case .observability: "observability"
        case .other: "other"
        case .storage: "storage"
        case .traceDrain: "traceDrain"
        case .video: "video"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("agentTools")
        public var agentTools: Bool?
        @Named("autoSensitive")
        public var autoSensitive: Bool?
        public var billable: Bool?
        @Named("connectedImportResource")
        public var connectedImportResource: Bool?
        @Named("databaseUI")
        public var databaseUi: Bool?
        @Named("importResource")
        public var importResource: Bool?
        public var linking: Bool?
        public var mcp: Bool?
        @Named("mcpReadonly")
        public var mcpReadonly: Bool?
        @Named("nativeImportResource")
        public var nativeImportResource: Bool?
        public var projects: Bool?
        public var sandbox: Bool?
        @Named("secretRotation")
        public var secretRotation: Vercel.SecretRotation?
        @Named("secretsSync")
        public var secretsSync: Bool?
        public var sso: Bool?
        public var transferable: Bool?
        public var v0: Bool?
        @Named("v0Flavors")
        public var v0Flavors: Bool?

        public init(
            agentTools: Bool? = nil,
            autoSensitive: Bool? = nil,
            billable: Bool? = nil,
            connectedImportResource: Bool? = nil,
            databaseUi: Bool? = nil,
            importResource: Bool? = nil,
            linking: Bool? = nil,
            mcp: Bool? = nil,
            mcpReadonly: Bool? = nil,
            nativeImportResource: Bool? = nil,
            projects: Bool? = nil,
            sandbox: Bool? = nil,
            secretRotation: Vercel.SecretRotation? = nil,
            secretsSync: Bool? = nil,
            sso: Bool? = nil,
            transferable: Bool? = nil,
            v0: Bool? = nil,
            v0Flavors: Bool? = nil
        ) {
            self.agentTools = agentTools
            self.autoSensitive = autoSensitive
            self.billable = billable
            self.connectedImportResource = connectedImportResource
            self.databaseUi = databaseUi
            self.importResource = importResource
            self.linking = linking
            self.mcp = mcp
            self.mcpReadonly = mcpReadonly
            self.nativeImportResource = nativeImportResource
            self.projects = projects
            self.sandbox = sandbox
            self.secretRotation = secretRotation
            self.secretsSync = secretsSync
            self.sso = sso
            self.transferable = transferable
            self.v0 = v0
            self.v0Flavors = v0Flavors
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum ProjectConnectionScopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readWriteDeployment
        case readWriteDeploymentCheck
        case readWriteDomain
        case readWriteDrains
        case readWriteGlobalProjectEnvVars
        case readWriteIntegrationDeploymentAction
        case readWriteLogDrain
        case readWriteProjectEnvVars
        case readWriteProjectProtectionBypass
        case readDeployment
        case readDomain
        case readProject
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceLinks: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var title: String

        public init(href: String, title: String) {
            self.href = href
            self.title = title
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum Tags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case authentication
        case blob
        case checks
        case drains
        case edgeConfig
        case experimentation
        case kv
        case libsql
        case logDrain
        case mcp
        case messaging
        case mysql
        case observability
        case other
        case postgres
        case rds
        case redis
        case sqlite
        case storage
        case tagAgents
        case tagAi
        case tagAnalytics
        case tagAuthentication
        case tagChecks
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
        case tagLogDrain
        case tagLogging
        case tagMessaging
        case tagMonitoring
        case tagObservability
        case tagOther
        case tagPayments
        case tagPerformance
        case tagProductivity
        case tagSearching
        case tagSecurity
        case tagStorage
        case tagSupportAgent
        case tagTesting
        case tagTraceDrain
        case tagVideo
        case tagWebAutomation
        case tagWorkflow
        case traceDrain
        case vector
        case video
        case workflow
        case otherValue(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Guides: Hashable, Sendable, JSON.Coded {
        public var framework: String
        public var steps: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps]
        public var title: String
        @Named("credentialTypes")
        public var credentialTypes: [[VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.CredentialTypes]]?

        public init(
            framework: String,
            steps: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps],
            title: String,
            credentialTypes: [[VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.CredentialTypes]]? = nil
        ) {
            self.framework = framework
            self.steps = steps
            self.title = title
            self.credentialTypes = credentialTypes
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var icon: String
        public var id: String
        public var name: String
        public var slug: String
        public var capabilities: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities?
        public var flags: [String]?
        @Named("oidcResourceTokens")
        public var oidcResourceTokens: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens?
        @Named("supportsInstallationBillingPlans")
        public var supportsInstallationBillingPlans: Bool?

        public init(
            icon: String,
            id: String,
            name: String,
            slug: String,
            capabilities: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities? = nil,
            flags: [String]? = nil,
            oidcResourceTokens: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens? = nil,
            supportsInstallationBillingPlans: Bool? = nil
        ) {
            self.icon = icon
            self.id = id
            self.name = name
            self.slug = slug
            self.capabilities = capabilities
            self.flags = flags
            self.oidcResourceTokens = oidcResourceTokens
            self.supportsInstallationBillingPlans = supportsInstallationBillingPlans
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum LogDrainStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum PrimaryProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case authentication
        case checks
        case experimentation
        case logDrain
        case messaging
        case observability
        case other
        case storage
        case traceDrain
        case video
        case workflow
        case otherValue(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum SupportedProtocols: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case authentication
        case checks
        case experimentation
        case logDrain
        case messaging
        case observability
        case other
        case storage
        case traceDrain
        case video
        case workflow
        case otherValue(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Targets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case error
        case initializing
        case limitsExceededSuspended
        case limitsExceededSuspendedStoreCount
        case onboarding
        case suspended
        case uninstalled
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("agentTools")
        public var agentTools: Bool?
        @Named("autoSensitive")
        public var autoSensitive: Bool?
        @Named("availableCredentialTypes")
        public var availableCredentialTypes: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.AvailableCredentialTypes]?
        public var billable: Bool?
        @Named("credentialTypesTransitions")
        public var credentialTypesTransitions: [[VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.CredentialTypesTransitions]]?
        public var mcp: Bool?
        @Named("mcpReadonly")
        public var mcpReadonly: Bool?
        public var projects: Bool?
        @Named("secretRotation")
        public var secretRotation: Vercel.SecretRotation?
        @Named("secretsSync")
        public var secretsSync: Bool?
        public var sso: Bool?
        public var transferable: Bool?
        public var v0: Bool?

        public init(
            agentTools: Bool? = nil,
            autoSensitive: Bool? = nil,
            availableCredentialTypes: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.AvailableCredentialTypes]? = nil,
            billable: Bool? = nil,
            credentialTypesTransitions: [[VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.CredentialTypesTransitions]]? = nil,
            mcp: Bool? = nil,
            mcpReadonly: Bool? = nil,
            projects: Bool? = nil,
            secretRotation: Vercel.SecretRotation? = nil,
            secretsSync: Bool? = nil,
            sso: Bool? = nil,
            transferable: Bool? = nil,
            v0: Bool? = nil
        ) {
            self.agentTools = agentTools
            self.autoSensitive = autoSensitive
            self.availableCredentialTypes = availableCredentialTypes
            self.billable = billable
            self.credentialTypesTransitions = credentialTypesTransitions
            self.mcp = mcp
            self.mcpReadonly = mcpReadonly
            self.projects = projects
            self.secretRotation = secretRotation
            self.secretsSync = secretsSync
            self.sso = sso
            self.transferable = transferable
            self.v0 = v0
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialTypesTransition: Hashable, Sendable, JSON.Coded {
        @Named("requestedAt")
        public var requestedAt: Double
        public var to: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition.To]
        @Named("completedAt")
        public var completedAt: Double?

        public init(requestedAt: Double, to: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition.To], completedAt: Double? = nil) {
            self.requestedAt = requestedAt
            self.to = to
            self.completedAt = completedAt
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum ExternalResourceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case textList([String])
        indirect case numberList([Double])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linked
        case owned
        case sandbox
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("supportedProtocols")
        public var supportedProtocols: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.SupportedProtocols]
        @Named("agentSkills")
        public var agentSkills: [String]?
        public var capabilities: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities?
        @Named("disableResourceRenaming")
        public var disableResourceRenaming: Bool?
        @Named("iconUrl")
        public var iconUrl: String?
        public var id: String?
        @Named("metadataSchema")
        public var metadataSchema: Vercel.MetadataSchema?
        public var name: String?
        @Named("projectConnectionScopes")
        public var projectConnectionScopes: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ProjectConnectionScopes]?
        @Named("resourceLinks")
        public var resourceLinks: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ResourceLinks]?
        @Named("resourceTitle")
        public var resourceTitle: String?
        @Named("shortDescription")
        public var shortDescription: String?
        @Named("showSSOLinkOnProjectConnection")
        public var showSsoLinkOnProjectConnection: Bool?
        public var slug: String?
        public var tags: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Tags]?
        public var repl: Vercel.Repl?
        public var guides: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides]?
        public var aliases: [String]?
        @Named("logDrainStatus")
        public var logDrainStatus: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.LogDrainStatus?
        @Named("primaryProtocol")
        public var primaryProtocol: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.PrimaryProtocol?

        @inline(never)
        public init(
            integration: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration,
            integrationConfigurationId: String,
            supportedProtocols: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.SupportedProtocols],
            agentSkills: [String]? = nil,
            capabilities: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities? = nil,
            disableResourceRenaming: Bool? = nil,
            iconUrl: String? = nil,
            id: String? = nil,
            metadataSchema: Vercel.MetadataSchema? = nil,
            name: String? = nil,
            projectConnectionScopes: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ProjectConnectionScopes]? = nil,
            resourceLinks: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ResourceLinks]? = nil,
            resourceTitle: String? = nil,
            shortDescription: String? = nil,
            showSsoLinkOnProjectConnection: Bool? = nil,
            slug: String? = nil,
            tags: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Tags]? = nil,
            repl: Vercel.Repl? = nil,
            guides: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides]? = nil,
            aliases: [String]? = nil,
            logDrainStatus: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.LogDrainStatus? = nil,
            primaryProtocol: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.PrimaryProtocol? = nil
        ) {
            self.integration = integration
            self.integrationConfigurationId = integrationConfigurationId
            self.supportedProtocols = supportedProtocols
            self.agentSkills = agentSkills
            self.capabilities = capabilities
            self.disableResourceRenaming = disableResourceRenaming
            self.iconUrl = iconUrl
            self.id = id
            self.metadataSchema = metadataSchema
            self.name = name
            self.projectConnectionScopes = projectConnectionScopes
            self.resourceLinks = resourceLinks
            self.resourceTitle = resourceTitle
            self.shortDescription = shortDescription
            self.showSsoLinkOnProjectConnection = showSsoLinkOnProjectConnection
            self.slug = slug
            self.tags = tags
            self.repl = repl
            self.guides = guides
            self.aliases = aliases
            self.logDrainStatus = logDrainStatus
            self.primaryProtocol = primaryProtocol
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTokenMetadata: Hashable, Sendable, JSON.Coded {
        @Named("defaultRole")
        public var defaultRole: String?
        public var roles: [String]?

        public init(defaultRole: String? = nil, roles: [String]? = nil) {
            self.defaultRole = defaultRole
            self.roles = roles
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var length: Double
        public var name: String
        @Named("frameworkPublishable")
        public var frameworkPublishable: Bool?
        @Named("nonSensitive")
        public var nonSensitive: Bool?
        @Named("tokenSetKey")
        public var tokenSetKey: String?

        public init(length: Double, name: String, frameworkPublishable: Bool? = nil, nonSensitive: Bool? = nil, tokenSetKey: String? = nil) {
            self.length = length
            self.name = name
            self.frameworkPublishable = frameworkPublishable
            self.nonSensitive = nonSensitive
            self.tokenSetKey = tokenSetKey
        }
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        @Named("projectsMetadata")
        public var projectsMetadata: [Vercel.ProjectsMetadata2]
        @Named("usageQuotaExceeded")
        public var usageQuotaExceeded: Bool
        @Named("externalResourceId")
        public var externalResourceId: String
        public var product: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product
        public var secrets: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Secrets]
        @Named("projectFilter")
        public var projectFilter: Vercel.ProjectFilter?
        public var status: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Status?
        @Named("totalConnectedProjects")
        public var totalConnectedProjects: Double?
        @Named("billingPlan")
        public var billingPlan: Vercel.Plans?
        public var capabilities: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities?
        @Named("credentialTypes")
        public var credentialTypes: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypes]?
        @Named("credentialTypesTransition")
        public var credentialTypesTransition: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition?
        @Named("directPartnerConsoleUrl")
        public var directPartnerConsoleUrl: String?
        @Named("externalResourceStatus")
        public var externalResourceStatus: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ExternalResourceStatus?
        public var metadata: [String: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Metadata]?
        public var notification: Vercel.Notification2?
        public var ownership: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Ownership?
        @Named("parentId")
        public var parentId: String?
        @Named("protocolSettings")
        public var protocolSettings: Vercel.ProtocolSettings?
        @Named("resourceTokenMetadata")
        public var resourceTokenMetadata: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ResourceTokenMetadata?
        @Named("secretRotationCompletedAt")
        public var secretRotationCompletedAt: Double?
        @Named("secretRotationRequestedAt")
        public var secretRotationRequestedAt: Double?
        @Named("secretRotationRequestedBy")
        public var secretRotationRequestedBy: String?
        @Named("secretRotationRequestedReason")
        public var secretRotationRequestedReason: String?
        @Named("secretsAppliedAt")
        public var secretsAppliedAt: Double?
        public var targets: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Targets]?

        @inline(never)
        public init(
            projectsMetadata: [Vercel.ProjectsMetadata2],
            usageQuotaExceeded: Bool,
            externalResourceId: String,
            product: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product,
            secrets: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Secrets],
            projectFilter: Vercel.ProjectFilter? = nil,
            status: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Status? = nil,
            totalConnectedProjects: Double? = nil,
            billingPlan: Vercel.Plans? = nil,
            capabilities: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities? = nil,
            credentialTypes: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypes]? = nil,
            credentialTypesTransition: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition? = nil,
            directPartnerConsoleUrl: String? = nil,
            externalResourceStatus: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ExternalResourceStatus? = nil,
            metadata: [String: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Metadata]? = nil,
            notification: Vercel.Notification2? = nil,
            ownership: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Ownership? = nil,
            parentId: String? = nil,
            protocolSettings: Vercel.ProtocolSettings? = nil,
            resourceTokenMetadata: VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ResourceTokenMetadata? = nil,
            secretRotationCompletedAt: Double? = nil,
            secretRotationRequestedAt: Double? = nil,
            secretRotationRequestedBy: String? = nil,
            secretRotationRequestedReason: String? = nil,
            secretsAppliedAt: Double? = nil,
            targets: [VercelContracts4.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Targets]? = nil
        ) {
            self.projectsMetadata = projectsMetadata
            self.usageQuotaExceeded = usageQuotaExceeded
            self.externalResourceId = externalResourceId
            self.product = product
            self.secrets = secrets
            self.projectFilter = projectFilter
            self.status = status
            self.totalConnectedProjects = totalConnectedProjects
            self.billingPlan = billingPlan
            self.capabilities = capabilities
            self.credentialTypes = credentialTypes
            self.credentialTypesTransition = credentialTypesTransition
            self.directPartnerConsoleUrl = directPartnerConsoleUrl
            self.externalResourceStatus = externalResourceStatus
            self.metadata = metadata
            self.notification = notification
            self.ownership = ownership
            self.parentId = parentId
            self.protocolSettings = protocolSettings
            self.resourceTokenMetadata = resourceTokenMetadata
            self.secretRotationCompletedAt = secretRotationCompletedAt
            self.secretRotationRequestedAt = secretRotationRequestedAt
            self.secretRotationRequestedBy = secretRotationRequestedBy
            self.secretRotationRequestedReason = secretRotationRequestedReason
            self.secretsAppliedAt = secretsAppliedAt
            self.targets = targets
        }
    }
}
