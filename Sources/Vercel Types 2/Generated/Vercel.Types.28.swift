import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("creatorId")
        public var creatorId: String
        @Named("defaultDeploymentProtection")
        public var defaultDeploymentProtection: Vercel.Team.DefaultDeploymentProtection
        @Named("directorySyncSource")
        public var directorySyncSource: Vercel.Team.DirectorySyncSource
        public var id: String
        public let limited: Vercel.Team.Limited
        public var slug: String
        @Named("stagingPrefix")
        public var stagingPrefix: String
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("apiKeysInvalidatedAt")
        public var apiKeysInvalidatedAt: Double?
        @Named("appTokensInvalidatedAt")
        public var appTokensInvalidatedAt: Double?
        public var avatar: String?
        public var billing: Vercel.Team.Billing?
        public var connect: Vercel.Team.Connect?
        @Named("defaultContinuousUsageKind")
        public var defaultContinuousUsageKind: Vercel.Team.DefaultContinuousUsageKind?
        @Named("defaultExpirationSettings")
        public var defaultExpirationSettings: Vercel.Team.DefaultExpirationSettings?
        @Named("defaultPassport")
        public var defaultPassport: Vercel.Team.DefaultPassport?
        @Named("defaultProjectJobs")
        public var defaultProjectJobs: Vercel.Team.DefaultProjectJobs?
        @Named("defaultRoles")
        public var defaultRoles: Vercel.Team.DefaultRoles?
        @Named("deploymentPolicy")
        public var deploymentPolicy: Vercel.Team.DeploymentPolicy?
        @Named("deploymentStorageRollout")
        public var deploymentStorageRollout: Vercel.Team.DeploymentStorageRollout?
        public var description: String?
        @Named("directorySyncType")
        public var directorySyncType: String?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("disjunctiveProductionSecretPolicy")
        public var disjunctiveProductionSecretPolicy: Vercel.Team.DisjunctiveProductionSecretPolicy?
        @Named("dpAccessRequestsMode")
        public var dpAccessRequestsMode: Vercel.Team.DpAccessRequestsMode?
        @Named("emailDomain")
        public var emailDomain: String?
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Vercel.Team.EnablePreviewFeedback?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Vercel.Team.EnableProductionFeedback?
        @Named("hideIpAddresses")
        public var hideIpAddresses: Bool?
        @Named("hideIpAddressesInLogDrains")
        public var hideIpAddressesInLogDrains: Bool?
        @Named("integrationTokensInvalidatedAt")
        public var integrationTokensInvalidatedAt: Double?
        @Named("inviteCode")
        public var inviteCode: String?
        @Named("ipBuckets")
        public var ipBuckets: [Vercel.Team.IpBuckets]?
        public var membership: Vercel.Team.Membership?
        public var name: String?
        @Named("nsnbConfig")
        public var nsnbConfig: Vercel.Team.NsnbConfig?
        @Named("orgRootTeamId")
        public var orgRootTeamId: String?
        @Named("parentId")
        public var parentId: String?
        @Named("personalAccessTokensInvalidatedAt")
        public var personalAccessTokensInvalidatedAt: Double?
        public var platform: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("remoteCaching")
        public var remoteCaching: Vercel.Team.RemoteCaching?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?
        @Named("resourceConfig")
        public var resourceConfig: Vercel.Team.ResourceConfig?
        public var saml: Vercel.Team.Saml?
        @Named("sensitiveEnvironmentVariablePolicy")
        public var sensitiveEnvironmentVariablePolicy: Vercel.Team.SensitiveEnvironmentVariablePolicy?
        @Named("strictConnectors")
        public var strictConnectors: Vercel.Team.StrictConnectors?
        @Named("strictDeploymentProtectionSettings")
        public var strictDeploymentProtectionSettings: Vercel.Team.StrictDeploymentProtectionSettings?
        @Named("strictPasswordProtectionSettings")
        public var strictPasswordProtectionSettings: Vercel.Team.StrictPasswordProtectionSettings?
        @Named("strictShareableLinks")
        public var strictShareableLinks: Vercel.Team.StrictShareableLinks?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            createdAt: Double,
            creatorId: String,
            defaultDeploymentProtection: Vercel.Team.DefaultDeploymentProtection,
            directorySyncSource: Vercel.Team.DirectorySyncSource,
            id: String,
            slug: String,
            stagingPrefix: String,
            updatedAt: Double,
            apiKeysInvalidatedAt: Double? = nil,
            appTokensInvalidatedAt: Double? = nil,
            avatar: String? = nil,
            billing: Vercel.Team.Billing? = nil,
            connect: Vercel.Team.Connect? = nil,
            defaultContinuousUsageKind: Vercel.Team.DefaultContinuousUsageKind? = nil,
            defaultExpirationSettings: Vercel.Team.DefaultExpirationSettings? = nil,
            defaultPassport: Vercel.Team.DefaultPassport? = nil,
            defaultProjectJobs: Vercel.Team.DefaultProjectJobs? = nil,
            defaultRoles: Vercel.Team.DefaultRoles? = nil,
            deploymentPolicy: Vercel.Team.DeploymentPolicy? = nil,
            deploymentStorageRollout: Vercel.Team.DeploymentStorageRollout? = nil,
            description: String? = nil,
            directorySyncType: String? = nil,
            disableRepositoryDispatchEvents: Bool? = nil,
            disjunctiveProductionSecretPolicy: Vercel.Team.DisjunctiveProductionSecretPolicy? = nil,
            dpAccessRequestsMode: Vercel.Team.DpAccessRequestsMode? = nil,
            emailDomain: String? = nil,
            enablePreviewFeedback: Vercel.Team.EnablePreviewFeedback? = nil,
            enableProductionFeedback: Vercel.Team.EnableProductionFeedback? = nil,
            hideIpAddresses: Bool? = nil,
            hideIpAddressesInLogDrains: Bool? = nil,
            integrationTokensInvalidatedAt: Double? = nil,
            inviteCode: String? = nil,
            ipBuckets: [Vercel.Team.IpBuckets]? = nil,
            membership: Vercel.Team.Membership? = nil,
            name: String? = nil,
            nsnbConfig: Vercel.Team.NsnbConfig? = nil,
            orgRootTeamId: String? = nil,
            parentId: String? = nil,
            personalAccessTokensInvalidatedAt: Double? = nil,
            platform: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            remoteCaching: Vercel.Team.RemoteCaching? = nil,
            requireVerifiedCommits: Bool? = nil,
            resourceConfig: Vercel.Team.ResourceConfig? = nil,
            saml: Vercel.Team.Saml? = nil,
            sensitiveEnvironmentVariablePolicy: Vercel.Team.SensitiveEnvironmentVariablePolicy? = nil,
            strictConnectors: Vercel.Team.StrictConnectors? = nil,
            strictDeploymentProtectionSettings: Vercel.Team.StrictDeploymentProtectionSettings? = nil,
            strictPasswordProtectionSettings: Vercel.Team.StrictPasswordProtectionSettings? = nil,
            strictShareableLinks: Vercel.Team.StrictShareableLinks? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.createdAt = createdAt
            self.creatorId = creatorId
            self.defaultDeploymentProtection = defaultDeploymentProtection
            self.directorySyncSource = directorySyncSource
            self.id = id
            self.slug = slug
            self.stagingPrefix = stagingPrefix
            self.updatedAt = updatedAt
            self.apiKeysInvalidatedAt = apiKeysInvalidatedAt
            self.appTokensInvalidatedAt = appTokensInvalidatedAt
            self.avatar = avatar
            self.billing = billing
            self.connect = connect
            self.defaultContinuousUsageKind = defaultContinuousUsageKind
            self.defaultExpirationSettings = defaultExpirationSettings
            self.defaultPassport = defaultPassport
            self.defaultProjectJobs = defaultProjectJobs
            self.defaultRoles = defaultRoles
            self.deploymentPolicy = deploymentPolicy
            self.deploymentStorageRollout = deploymentStorageRollout
            self.description = description
            self.directorySyncType = directorySyncType
            self.disableRepositoryDispatchEvents = disableRepositoryDispatchEvents
            self.disjunctiveProductionSecretPolicy = disjunctiveProductionSecretPolicy
            self.dpAccessRequestsMode = dpAccessRequestsMode
            self.emailDomain = emailDomain
            self.enablePreviewFeedback = enablePreviewFeedback
            self.enableProductionFeedback = enableProductionFeedback
            self.hideIpAddresses = hideIpAddresses
            self.hideIpAddressesInLogDrains = hideIpAddressesInLogDrains
            self.integrationTokensInvalidatedAt = integrationTokensInvalidatedAt
            self.inviteCode = inviteCode
            self.ipBuckets = ipBuckets
            self.membership = membership
            self.name = name
            self.nsnbConfig = nsnbConfig
            self.orgRootTeamId = orgRootTeamId
            self.parentId = parentId
            self.personalAccessTokensInvalidatedAt = personalAccessTokensInvalidatedAt
            self.platform = platform
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.remoteCaching = remoteCaching
            self.requireVerifiedCommits = requireVerifiedCommits
            self.resourceConfig = resourceConfig
            self.saml = saml
            self.sensitiveEnvironmentVariablePolicy = sensitiveEnvironmentVariablePolicy
            self.strictConnectors = strictConnectors
            self.strictDeploymentProtectionSettings = strictDeploymentProtectionSettings
            self.strictPasswordProtectionSettings = strictPasswordProtectionSettings
            self.strictShareableLinks = strictShareableLinks
            self.additional = additional
            self.limited = .`false`
        }

        private init(
            createdAt: Double,
            creatorId: String,
            defaultDeploymentProtection: Vercel.Team.DefaultDeploymentProtection,
            directorySyncSource: Vercel.Team.DirectorySyncSource,
            id: String,
            limited: Vercel.Team.Limited,
            slug: String,
            stagingPrefix: String,
            updatedAt: Double,
            apiKeysInvalidatedAt: Double?,
            appTokensInvalidatedAt: Double?,
            avatar: String?,
            billing: Vercel.Team.Billing?,
            connect: Vercel.Team.Connect?,
            defaultContinuousUsageKind: Vercel.Team.DefaultContinuousUsageKind?,
            defaultExpirationSettings: Vercel.Team.DefaultExpirationSettings?,
            defaultPassport: Vercel.Team.DefaultPassport?,
            defaultProjectJobs: Vercel.Team.DefaultProjectJobs?,
            defaultRoles: Vercel.Team.DefaultRoles?,
            deploymentPolicy: Vercel.Team.DeploymentPolicy?,
            deploymentStorageRollout: Vercel.Team.DeploymentStorageRollout?,
            description: String?,
            directorySyncType: String?,
            disableRepositoryDispatchEvents: Bool?,
            disjunctiveProductionSecretPolicy: Vercel.Team.DisjunctiveProductionSecretPolicy?,
            dpAccessRequestsMode: Vercel.Team.DpAccessRequestsMode?,
            emailDomain: String?,
            enablePreviewFeedback: Vercel.Team.EnablePreviewFeedback?,
            enableProductionFeedback: Vercel.Team.EnableProductionFeedback?,
            hideIpAddresses: Bool?,
            hideIpAddressesInLogDrains: Bool?,
            integrationTokensInvalidatedAt: Double?,
            inviteCode: String?,
            ipBuckets: [Vercel.Team.IpBuckets]?,
            membership: Vercel.Team.Membership?,
            name: String?,
            nsnbConfig: Vercel.Team.NsnbConfig?,
            orgRootTeamId: String?,
            parentId: String?,
            personalAccessTokensInvalidatedAt: Double?,
            platform: Bool?,
            previewDeploymentSuffix: String?,
            remoteCaching: Vercel.Team.RemoteCaching?,
            requireVerifiedCommits: Bool?,
            resourceConfig: Vercel.Team.ResourceConfig?,
            saml: Vercel.Team.Saml?,
            sensitiveEnvironmentVariablePolicy: Vercel.Team.SensitiveEnvironmentVariablePolicy?,
            strictConnectors: Vercel.Team.StrictConnectors?,
            strictDeploymentProtectionSettings: Vercel.Team.StrictDeploymentProtectionSettings?,
            strictPasswordProtectionSettings: Vercel.Team.StrictPasswordProtectionSettings?,
            strictShareableLinks: Vercel.Team.StrictShareableLinks?,
            additional: [String: JSON]
        ) {
            self.createdAt = createdAt
            self.creatorId = creatorId
            self.defaultDeploymentProtection = defaultDeploymentProtection
            self.directorySyncSource = directorySyncSource
            self.id = id
            self.limited = limited
            self.slug = slug
            self.stagingPrefix = stagingPrefix
            self.updatedAt = updatedAt
            self.apiKeysInvalidatedAt = apiKeysInvalidatedAt
            self.appTokensInvalidatedAt = appTokensInvalidatedAt
            self.avatar = avatar
            self.billing = billing
            self.connect = connect
            self.defaultContinuousUsageKind = defaultContinuousUsageKind
            self.defaultExpirationSettings = defaultExpirationSettings
            self.defaultPassport = defaultPassport
            self.defaultProjectJobs = defaultProjectJobs
            self.defaultRoles = defaultRoles
            self.deploymentPolicy = deploymentPolicy
            self.deploymentStorageRollout = deploymentStorageRollout
            self.description = description
            self.directorySyncType = directorySyncType
            self.disableRepositoryDispatchEvents = disableRepositoryDispatchEvents
            self.disjunctiveProductionSecretPolicy = disjunctiveProductionSecretPolicy
            self.dpAccessRequestsMode = dpAccessRequestsMode
            self.emailDomain = emailDomain
            self.enablePreviewFeedback = enablePreviewFeedback
            self.enableProductionFeedback = enableProductionFeedback
            self.hideIpAddresses = hideIpAddresses
            self.hideIpAddressesInLogDrains = hideIpAddressesInLogDrains
            self.integrationTokensInvalidatedAt = integrationTokensInvalidatedAt
            self.inviteCode = inviteCode
            self.ipBuckets = ipBuckets
            self.membership = membership
            self.name = name
            self.nsnbConfig = nsnbConfig
            self.orgRootTeamId = orgRootTeamId
            self.parentId = parentId
            self.personalAccessTokensInvalidatedAt = personalAccessTokensInvalidatedAt
            self.platform = platform
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.remoteCaching = remoteCaching
            self.requireVerifiedCommits = requireVerifiedCommits
            self.resourceConfig = resourceConfig
            self.saml = saml
            self.sensitiveEnvironmentVariablePolicy = sensitiveEnvironmentVariablePolicy
            self.strictConnectors = strictConnectors
            self.strictDeploymentProtectionSettings = strictDeploymentProtectionSettings
            self.strictPasswordProtectionSettings = strictPasswordProtectionSettings
            self.strictShareableLinks = strictShareableLinks
            self.additional = additional
        }
    }
}

extension Vercel.Team.Billing.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enterprise": .enterprise
            case "hobby": .hobby
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enterprise: "enterprise"
        case .hobby: "hobby"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Billing {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension Vercel.Team.DefaultContinuousUsageKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metered": .metered
            case "unmetered": .unmetered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metered: "metered"
        case .unmetered: "unmetered"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DefaultDeploymentProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: String

        public init(deploymentType: String) {
            self.deploymentType = deploymentType
        }
    }
}

extension Vercel.Team.DefaultDeploymentProtection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: String

        public init(deploymentType: String) {
            self.deploymentType = deploymentType
        }
    }
}

extension Vercel.Team.DefaultPassport.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .preview: "preview"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DefaultPassport {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension Vercel.Team.DefaultProjectJobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagDefinitionsPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension Vercel.Team.DefaultProjectJobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthCheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension Vercel.Team.DefaultProjectJobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lint: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension Vercel.Team.DefaultProjectJobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MfeConfigPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension Vercel.Team.DefaultProjectJobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Typecheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension Vercel.Team.DefaultRoles.TeamPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AiGatewayBudgetManager": .aiGatewayBudgetManager
            case "AiGatewayCredits": .aiGatewayCredits
            case "AiGatewaySettings": .aiGatewaySettings
            case "AiGatewayTranscriptsManager": .aiGatewayTranscriptsManager
            case "AiGatewayTranscriptsViewer": .aiGatewayTranscriptsViewer
            case "AiGatewayUser": .aiGatewayUser
            case "AiTranscriptsFromTeamViewer": .aiTranscriptsFromTeamViewer
            case "ConnectorManager": .connectorManager
            case "ConnectorProjectDeveloper": .connectorProjectDeveloper
            case "CreateProject": .createProject
            case "EnvVariableManager": .envVariableManager
            case "EnvironmentManager": .environmentManager
            case "FullProductionDeployment": .fullProductionDeployment
            case "IntegrationManager": .integrationManager
            case "OrgAdmin": .orgAdmin
            case "OrgViewer": .orgViewer
            case "UsageViewer": .usageViewer
            case "V0Builder": .v0Builder
            case "V0Chatter": .v0Chatter
            case "V0Viewer": .v0Viewer
            case "WorkflowDecryptor": .workflowDecryptor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiGatewayBudgetManager: "AiGatewayBudgetManager"
        case .aiGatewayCredits: "AiGatewayCredits"
        case .aiGatewaySettings: "AiGatewaySettings"
        case .aiGatewayTranscriptsManager: "AiGatewayTranscriptsManager"
        case .aiGatewayTranscriptsViewer: "AiGatewayTranscriptsViewer"
        case .aiGatewayUser: "AiGatewayUser"
        case .aiTranscriptsFromTeamViewer: "AiTranscriptsFromTeamViewer"
        case .connectorManager: "ConnectorManager"
        case .connectorProjectDeveloper: "ConnectorProjectDeveloper"
        case .createProject: "CreateProject"
        case .envVariableManager: "EnvVariableManager"
        case .environmentManager: "EnvironmentManager"
        case .fullProductionDeployment: "FullProductionDeployment"
        case .integrationManager: "IntegrationManager"
        case .orgAdmin: "OrgAdmin"
        case .orgViewer: "OrgViewer"
        case .usageViewer: "UsageViewer"
        case .v0Builder: "V0Builder"
        case .v0Chatter: "V0Chatter"
        case .v0Viewer: "V0Viewer"
        case .workflowDecryptor: "WorkflowDecryptor"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DefaultRoles.TeamRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DefaultRoles {
    public enum TeamPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiGatewayBudgetManager
        case aiGatewayCredits
        case aiGatewaySettings
        case aiGatewayTranscriptsManager
        case aiGatewayTranscriptsViewer
        case aiGatewayUser
        case aiTranscriptsFromTeamViewer
        case connectorManager
        case connectorProjectDeveloper
        case createProject
        case envVariableManager
        case environmentManager
        case fullProductionDeployment
        case integrationManager
        case orgAdmin
        case orgViewer
        case usageViewer
        case v0Builder
        case v0Chatter
        case v0Viewer
        case workflowDecryptor
        case other(String)
    }
}

extension Vercel.Team.DefaultRoles {
    public enum TeamRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") { return .system(try Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .custom(try Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.coder.json(value)
                case .custom(let value): try Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.Target
        public let type: Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue

        public init(target: Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(target: Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.Target, type: Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cli": .cli
            case "deploy-hook": .deployHook
            case "git": .git
            case "integration": .integration
            case "rest-api": .restApi
            case "v0": .v0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cli: "cli"
        case .deployHook: "deploy-hook"
        case .git: "git"
        case .integration: "integration"
        case .restApi: "rest-api"
        case .v0: "v0"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.System)
        indirect case custom(Vercel.Team.DeploymentPolicy.DeploymentSources.Environments.Custom)
        case other(JSON)
    }
}

extension Vercel.Team.DeploymentPolicy.DeploymentSources {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cli
        case deployHook
        case git
        case integration
        case restApi
        case v0
        case other(String)
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments.System.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preview": .preview
            case "production": .production
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "preview"
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") { return .system(try Vercel.Team.DeploymentPolicy.GitSources.Environments.System.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .custom(try Vercel.Team.DeploymentPolicy.GitSources.Environments.Custom.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try Vercel.Team.DeploymentPolicy.GitSources.Environments.System.coder.json(value)
                case .custom(let value): try Vercel.Team.DeploymentPolicy.GitSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: Vercel.Team.DeploymentPolicy.GitSources.Environments.System.Target
        public let type: Vercel.Team.DeploymentPolicy.GitSources.Environments.System.TypeValue

        public init(target: Vercel.Team.DeploymentPolicy.GitSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(target: Vercel.Team.DeploymentPolicy.GitSources.Environments.System.Target, type: Vercel.Team.DeploymentPolicy.GitSources.Environments.System.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: Vercel.Team.DeploymentPolicy.GitSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: Vercel.Team.DeploymentPolicy.GitSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Sources.Org.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "github": .github
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .github: "github"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Sources.Org {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case other(String)
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Sources.Gitlab.Provider {
    public var description: String { rawValue }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Sources.Gitlab {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Sources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gitlab") { return .gitlab(try Vercel.Team.DeploymentPolicy.GitSources.Sources.Gitlab.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["org", "provider"]) { return .org(try Vercel.Team.DeploymentPolicy.GitSources.Sources.Org.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try Vercel.Team.DeploymentPolicy.GitSources.Sources.Org.coder.json(value)
                case .gitlab(let value): try Vercel.Team.DeploymentPolicy.GitSources.Sources.Gitlab.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var provider: Vercel.Team.DeploymentPolicy.GitSources.Sources.Org.Provider
        public var repo: String?

        public init(org: String, provider: Vercel.Team.DeploymentPolicy.GitSources.Sources.Org.Provider, repo: String? = nil) {
            self.org = org
            self.provider = provider
            self.repo = repo
        }
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public let provider: Vercel.Team.DeploymentPolicy.GitSources.Sources.Gitlab.Provider
        public var project: String?

        public init(namespace: String, project: String? = nil) {
            self.namespace = namespace
            self.project = project
            self.provider = .gitlab
        }

        private init(namespace: String, provider: Vercel.Team.DeploymentPolicy.GitSources.Sources.Gitlab.Provider, project: String?) {
            self.namespace = namespace
            self.provider = provider
            self.project = project
        }
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(Vercel.Team.DeploymentPolicy.GitSources.Environments.System)
        indirect case custom(Vercel.Team.DeploymentPolicy.GitSources.Environments.Custom)
        case other(JSON)
    }
}

extension Vercel.Team.DeploymentPolicy.GitSources {
    public enum Sources: Hashable, Sendable, JSON.Coded {
        indirect case org(Vercel.Team.DeploymentPolicy.GitSources.Sources.Org)
        indirect case gitlab(Vercel.Team.DeploymentPolicy.GitSources.Sources.Gitlab)
        case other(JSON)
    }
}

extension Vercel.Team.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [Vercel.Team.DeploymentPolicy.DeploymentSources.Environments]
        public var sources: [Vercel.Team.DeploymentPolicy.DeploymentSources.Sources]

        public init(enabled: Bool, environments: [Vercel.Team.DeploymentPolicy.DeploymentSources.Environments], sources: [Vercel.Team.DeploymentPolicy.DeploymentSources.Sources]) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension Vercel.Team.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [Vercel.Team.DeploymentPolicy.GitSources.Environments]
        public var sources: [Vercel.Team.DeploymentPolicy.GitSources.Sources]

        public init(enabled: Bool, environments: [Vercel.Team.DeploymentPolicy.GitSources.Environments], sources: [Vercel.Team.DeploymentPolicy.GitSources.Sources]) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension Vercel.Team.DeploymentStorageRollout.Cohort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "already_metered": .alreadyMetered
            case "extreme": .extreme
            case "high": .high
            case "low": .low
            case "medium": .medium
            case "medium_no_billing_history": .mediumNoBillingHistory
            case "medium_plus": .mediumPlus
            case "medium_under_50g": .mediumUnder50G
            case "medium_under_5_percent": .mediumUnder5Percent
            case "metered_opt_in": .meteredOptIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alreadyMetered: "already_metered"
        case .extreme: "extreme"
        case .high: "high"
        case .low: "low"
        case .medium: "medium"
        case .mediumNoBillingHistory: "medium_no_billing_history"
        case .mediumPlus: "medium_plus"
        case .mediumUnder50G: "medium_under_50g"
        case .mediumUnder5Percent: "medium_under_5_percent"
        case .meteredOptIn: "metered_opt_in"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DeploymentStorageRollout.MeterReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low_scheduled": .lowScheduled
            case "medium_scheduled": .mediumScheduled
            case "retention_opt_out": .retentionOptOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lowScheduled: "low_scheduled"
        case .mediumScheduled: "medium_scheduled"
        case .retentionOptOut: "retention_opt_out"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DeploymentStorageRollout {
    public enum Cohort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alreadyMetered
        case extreme
        case high
        case low
        case medium
        case mediumNoBillingHistory
        case mediumPlus
        case mediumUnder50G
        case mediumUnder5Percent
        case meteredOptIn
        case other(String)
    }
}

extension Vercel.Team.DeploymentStorageRollout {
    public enum MeterReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowScheduled
        case mediumScheduled
        case retentionOptOut
        case other(String)
    }
}

extension Vercel.Team.DirectorySyncSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "organization": .organization
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .organization: "organization"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DisjunctiveProductionSecretPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.DpAccessRequestsMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "email-domain": .emailDomain
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .emailDomain: "email-domain"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.EnablePreviewFeedback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "default-force": .defaultForce
            case "off": .off
            case "off-force": .offForce
            case "on": .on
            case "on-force": .onForce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .defaultForce: "default-force"
        case .off: "off"
        case .offForce: "off-force"
        case .on: "on"
        case .onForce: "on-force"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.EnableProductionFeedback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "default-force": .defaultForce
            case "off": .off
            case "off-force": .offForce
            case "on": .on
            case "on-force": .onForce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .defaultForce: "default-force"
        case .off: "off"
        case .offForce: "off-force"
        case .on: "on"
        case .onForce: "on-force"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Limited {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension Vercel.Team.Membership.Confirmed {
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

extension Vercel.Team.Membership.JoinedFrom.GitUserId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Team.Membership.JoinedFrom.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account-update": .accountUpdate
            case "bitbucket": .bitbucket
            case "dsync": .dsync
            case "feedback": .feedback
            case "github": .github
            case "gitlab": .gitlab
            case "import": .`import`
            case "link": .link
            case "mail": .mail
            case "nsnb-auto-approve": .nsnbAutoApprove
            case "nsnb-hobby-upgrade": .nsnbHobbyUpgrade
            case "nsnb-invite": .nsnbInvite
            case "nsnb-redeploy": .nsnbRedeploy
            case "nsnb-redeploy-attribution-card": .nsnbRedeployAttributionCard
            case "nsnb-request-access": .nsnbRequestAccess
            case "nsnb-viewer-upgrade": .nsnbViewerUpgrade
            case "org-admin-sync": .orgAdminSync
            case "organization-teams": .organizationTeams
            case "saml": .saml
            case "teams": .teams
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountUpdate: "account-update"
        case .bitbucket: "bitbucket"
        case .dsync: "dsync"
        case .feedback: "feedback"
        case .github: "github"
        case .gitlab: "gitlab"
        case .`import`: "import"
        case .link: "link"
        case .mail: "mail"
        case .nsnbAutoApprove: "nsnb-auto-approve"
        case .nsnbHobbyUpgrade: "nsnb-hobby-upgrade"
        case .nsnbInvite: "nsnb-invite"
        case .nsnbRedeploy: "nsnb-redeploy"
        case .nsnbRedeployAttributionCard: "nsnb-redeploy-attribution-card"
        case .nsnbRequestAccess: "nsnb-request-access"
        case .nsnbViewerUpgrade: "nsnb-viewer-upgrade"
        case .orgAdminSync: "org-admin-sync"
        case .organizationTeams: "organization-teams"
        case .saml: "saml"
        case .teams: "teams"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Membership.JoinedFrom {
    public enum GitUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Vercel.Team.Membership.JoinedFrom {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountUpdate
        case bitbucket
        case dsync
        case feedback
        case github
        case gitlab
        case `import`
        case link
        case mail
        case nsnbAutoApprove
        case nsnbHobbyUpgrade
        case nsnbInvite
        case nsnbRedeploy
        case nsnbRedeployAttributionCard
        case nsnbRequestAccess
        case nsnbViewerUpgrade
        case orgAdminSync
        case organizationTeams
        case saml
        case teams
        case other(String)
    }
}

extension Vercel.Team.Membership.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Membership.TeamPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AiGatewayBudgetManager": .aiGatewayBudgetManager
            case "AiGatewayCredits": .aiGatewayCredits
            case "AiGatewaySettings": .aiGatewaySettings
            case "AiGatewayTranscriptsManager": .aiGatewayTranscriptsManager
            case "AiGatewayTranscriptsViewer": .aiGatewayTranscriptsViewer
            case "AiGatewayUser": .aiGatewayUser
            case "AiTranscriptsFromTeamViewer": .aiTranscriptsFromTeamViewer
            case "ConnectorManager": .connectorManager
            case "ConnectorProjectDeveloper": .connectorProjectDeveloper
            case "CreateProject": .createProject
            case "EnvVariableManager": .envVariableManager
            case "EnvironmentManager": .environmentManager
            case "FullProductionDeployment": .fullProductionDeployment
            case "IntegrationManager": .integrationManager
            case "OrgAdmin": .orgAdmin
            case "OrgViewer": .orgViewer
            case "UsageViewer": .usageViewer
            case "V0Builder": .v0Builder
            case "V0Chatter": .v0Chatter
            case "V0Viewer": .v0Viewer
            case "WorkflowDecryptor": .workflowDecryptor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiGatewayBudgetManager: "AiGatewayBudgetManager"
        case .aiGatewayCredits: "AiGatewayCredits"
        case .aiGatewaySettings: "AiGatewaySettings"
        case .aiGatewayTranscriptsManager: "AiGatewayTranscriptsManager"
        case .aiGatewayTranscriptsViewer: "AiGatewayTranscriptsViewer"
        case .aiGatewayUser: "AiGatewayUser"
        case .aiTranscriptsFromTeamViewer: "AiTranscriptsFromTeamViewer"
        case .connectorManager: "ConnectorManager"
        case .connectorProjectDeveloper: "ConnectorProjectDeveloper"
        case .createProject: "CreateProject"
        case .envVariableManager: "EnvVariableManager"
        case .environmentManager: "EnvironmentManager"
        case .fullProductionDeployment: "FullProductionDeployment"
        case .integrationManager: "IntegrationManager"
        case .orgAdmin: "OrgAdmin"
        case .orgViewer: "OrgViewer"
        case .usageViewer: "UsageViewer"
        case .v0Builder: "V0Builder"
        case .v0Chatter: "V0Chatter"
        case .v0Viewer: "V0Viewer"
        case .workflowDecryptor: "WorkflowDecryptor"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Membership.TeamRoles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Membership {
    public enum Confirmed: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Vercel.Team.Membership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entitlements: Hashable, Sendable, JSON.Coded {
        public var entitlement: String

        public init(entitlement: String) {
            self.entitlement = entitlement
        }
    }
}

extension Vercel.Team.Membership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinedFrom: Hashable, Sendable, JSON.Coded {
        public var origin: Vercel.Team.Membership.JoinedFrom.Origin
        @Named("commitId")
        public var commitId: String?
        @Named("dsyncConnectedAt")
        public var dsyncConnectedAt: Double?
        @Named("dsyncUserId")
        public var dsyncUserId: String?
        @Named("gitUserId")
        public var gitUserId: Vercel.Team.Membership.JoinedFrom.GitUserId?
        @Named("gitUserLogin")
        public var gitUserLogin: String?
        @Named("idpUserId")
        public var idpUserId: String?
        @Named("repoId")
        public var repoId: String?
        @Named("repoPath")
        public var repoPath: String?
        @Named("ssoConnectedAt")
        public var ssoConnectedAt: Double?
        @Named("ssoIdFingerprint")
        public var ssoIdFingerprint: String?
        @Named("ssoUserId")
        public var ssoUserId: String?

        public init(
            origin: Vercel.Team.Membership.JoinedFrom.Origin,
            commitId: String? = nil,
            dsyncConnectedAt: Double? = nil,
            dsyncUserId: String? = nil,
            gitUserId: Vercel.Team.Membership.JoinedFrom.GitUserId? = nil,
            gitUserLogin: String? = nil,
            idpUserId: String? = nil,
            repoId: String? = nil,
            repoPath: String? = nil,
            ssoConnectedAt: Double? = nil,
            ssoIdFingerprint: String? = nil,
            ssoUserId: String? = nil
        ) {
            self.origin = origin
            self.commitId = commitId
            self.dsyncConnectedAt = dsyncConnectedAt
            self.dsyncUserId = dsyncUserId
            self.gitUserId = gitUserId
            self.gitUserLogin = gitUserLogin
            self.idpUserId = idpUserId
            self.repoId = repoId
            self.repoPath = repoPath
            self.ssoConnectedAt = ssoConnectedAt
            self.ssoIdFingerprint = ssoIdFingerprint
            self.ssoUserId = ssoUserId
        }
    }
}

extension Vercel.Team.Membership {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension Vercel.Team.Membership {
    public enum TeamPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiGatewayBudgetManager
        case aiGatewayCredits
        case aiGatewaySettings
        case aiGatewayTranscriptsManager
        case aiGatewayTranscriptsViewer
        case aiGatewayUser
        case aiTranscriptsFromTeamViewer
        case connectorManager
        case connectorProjectDeveloper
        case createProject
        case envVariableManager
        case environmentManager
        case fullProductionDeployment
        case integrationManager
        case orgAdmin
        case orgViewer
        case usageViewer
        case v0Builder
        case v0Chatter
        case v0Viewer
        case workflowDecryptor
        case other(String)
    }
}

extension Vercel.Team.Membership {
    public enum TeamRoles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension Vercel.Team.NsnbConfig.Preference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto-approval": .autoApproval
            case "block": .block
            case "manual-approval": .manualApproval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoApproval: "auto-approval"
        case .block: "block"
        case .manualApproval: "manual-approval"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.NsnbConfig {
    public enum Preference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproval
        case block
        case manualApproval
        case other(String)
    }
}

extension Vercel.Team.ResourceConfig.BuildMachine.Default {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic": .basic
            case "elastic": .elastic
            case "enhanced": .enhanced
            case "standard": .standard
            case "turbo": .turbo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basic: "basic"
        case .elastic: "elastic"
        case .enhanced: "enhanced"
        case .standard: "standard"
        case .turbo: "turbo"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.ResourceConfig.BuildMachine {
    public enum Default: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension Vercel.Team.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildEntitlements: Hashable, Sendable, JSON.Coded {
        @Named("enhancedBuilds")
        public var enhancedBuilds: Bool?

        public init(enhancedBuilds: Bool? = nil) {
            self.enhancedBuilds = enhancedBuilds
        }
    }
}

extension Vercel.Team.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var `default`: Vercel.Team.ResourceConfig.BuildMachine.Default?

        public init(default: Vercel.Team.ResourceConfig.BuildMachine.Default? = nil) {
            self.`default` = `default`
        }
    }
}

extension Vercel.Team.Saml.Connection.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SETUP": .setup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .setup: "SETUP"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Saml.Connection {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case setup
        case other(String)
    }
}

extension Vercel.Team.Saml.DefaultRedirectUri {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v0.app": .v0App
            case "v0.dev": .v0Dev
            case "vercel.com": .vercelCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v0App: "v0.app"
        case .v0Dev: "v0.dev"
        case .vercelCom: "vercel.com"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Saml.Directory.SyncState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "SETUP": .setup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .setup: "SETUP"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Saml.Directory {
    public enum SyncState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case setup
        case other(String)
    }
}

extension Vercel.Team.Saml.Roles.TeamRoles.TeamPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AiGatewayBudgetManager": .aiGatewayBudgetManager
            case "AiGatewayCredits": .aiGatewayCredits
            case "AiGatewaySettings": .aiGatewaySettings
            case "AiGatewayTranscriptsManager": .aiGatewayTranscriptsManager
            case "AiGatewayTranscriptsViewer": .aiGatewayTranscriptsViewer
            case "AiGatewayUser": .aiGatewayUser
            case "AiTranscriptsFromTeamViewer": .aiTranscriptsFromTeamViewer
            case "ConnectorManager": .connectorManager
            case "ConnectorProjectDeveloper": .connectorProjectDeveloper
            case "CreateProject": .createProject
            case "EnvVariableManager": .envVariableManager
            case "EnvironmentManager": .environmentManager
            case "FullProductionDeployment": .fullProductionDeployment
            case "IntegrationManager": .integrationManager
            case "OrgAdmin": .orgAdmin
            case "OrgViewer": .orgViewer
            case "UsageViewer": .usageViewer
            case "V0Builder": .v0Builder
            case "V0Chatter": .v0Chatter
            case "V0Viewer": .v0Viewer
            case "WorkflowDecryptor": .workflowDecryptor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aiGatewayBudgetManager: "AiGatewayBudgetManager"
        case .aiGatewayCredits: "AiGatewayCredits"
        case .aiGatewaySettings: "AiGatewaySettings"
        case .aiGatewayTranscriptsManager: "AiGatewayTranscriptsManager"
        case .aiGatewayTranscriptsViewer: "AiGatewayTranscriptsViewer"
        case .aiGatewayUser: "AiGatewayUser"
        case .aiTranscriptsFromTeamViewer: "AiTranscriptsFromTeamViewer"
        case .connectorManager: "ConnectorManager"
        case .connectorProjectDeveloper: "ConnectorProjectDeveloper"
        case .createProject: "CreateProject"
        case .envVariableManager: "EnvVariableManager"
        case .environmentManager: "EnvironmentManager"
        case .fullProductionDeployment: "FullProductionDeployment"
        case .integrationManager: "IntegrationManager"
        case .orgAdmin: "OrgAdmin"
        case .orgViewer: "OrgViewer"
        case .usageViewer: "UsageViewer"
        case .v0Builder: "V0Builder"
        case .v0Chatter: "V0Chatter"
        case .v0Viewer: "V0Viewer"
        case .workflowDecryptor: "WorkflowDecryptor"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Saml.Roles.TeamRoles.TeamRolesValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Saml.Roles.TeamRoles {
    public enum TeamPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aiGatewayBudgetManager
        case aiGatewayCredits
        case aiGatewaySettings
        case aiGatewayTranscriptsManager
        case aiGatewayTranscriptsViewer
        case aiGatewayUser
        case aiTranscriptsFromTeamViewer
        case connectorManager
        case connectorProjectDeveloper
        case createProject
        case envVariableManager
        case environmentManager
        case fullProductionDeployment
        case integrationManager
        case orgAdmin
        case orgViewer
        case usageViewer
        case v0Builder
        case v0Chatter
        case v0Viewer
        case workflowDecryptor
        case other(String)
    }
}

extension Vercel.Team.Saml.Roles.TeamRoles {
    public enum TeamRolesValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension Vercel.Team.Saml.Roles.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BILLING": .billing
            case "CONTRIBUTOR": .contributor
            case "DEVELOPER": .developer
            case "MEMBER": .member
            case "OWNER": .owner
            case "SECURITY": .security
            case "VIEWER": .viewer
            case "VIEWER_FOR_PLUS": .viewerForPlus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .billing: "BILLING"
        case .contributor: "CONTRIBUTOR"
        case .developer: "DEVELOPER"
        case .member: "MEMBER"
        case .owner: "OWNER"
        case .security: "SECURITY"
        case .viewer: "VIEWER"
        case .viewerForPlus: "VIEWER_FOR_PLUS"
        case .other(let value): value
        }
    }
}

extension Vercel.Team.Saml.Roles {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["accessGroupId"]) { return .accessGroupId(try Vercel.Team.Saml.Roles.AccessGroupId.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["teamRoles"]) { return .teamRoles(try Vercel.Team.Saml.Roles.TeamRoles.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("BILLING"),
                        .string("CONTRIBUTOR"),
                        .string("DEVELOPER"),
                        .string("MEMBER"),
                        .string("OWNER"),
                        .string("SECURITY"),
                        .string("VIEWER"),
                        .string("VIEWER_FOR_PLUS"),
                    ].contains(json)
                {
                    return .choice(try Vercel.Team.Saml.Roles.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessGroupId(let value): try Vercel.Team.Saml.Roles.AccessGroupId.coder.json(value)
                case .teamRoles(let value): try Vercel.Team.Saml.Roles.TeamRoles.coder.json(value)
                case .choice(let value): try Vercel.Team.Saml.Roles.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Team.Saml.Roles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGroupId: Hashable, Sendable, JSON.Coded {
        @Named("accessGroupId")
        public var accessGroupId: String

        public init(accessGroupId: String) {
            self.accessGroupId = accessGroupId
        }
    }
}

extension Vercel.Team.Saml.Roles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRoles: Hashable, Sendable, JSON.Coded {
        @Named("teamRoles")
        public var teamRoles: [Vercel.Team.Saml.Roles.TeamRoles.TeamRolesValue]
        @Named("teamPermissions")
        public var teamPermissions: [Vercel.Team.Saml.Roles.TeamRoles.TeamPermissions]?

        public init(teamRoles: [Vercel.Team.Saml.Roles.TeamRoles.TeamRolesValue], teamPermissions: [Vercel.Team.Saml.Roles.TeamRoles.TeamPermissions]? = nil) {
            self.teamRoles = teamRoles
            self.teamPermissions = teamPermissions
        }
    }
}

extension Vercel.Team.Saml.Roles {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case billing
        case contributor
        case developer
        case member
        case owner
        case security
        case viewer
        case viewerForPlus
        case other(String)
    }
}

extension Vercel.Team.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        @Named("connectedAt")
        public var connectedAt: Double
        public var state: String
        public var type: String
        public var status: String
        @Named("lastReceivedWebhookEvent")
        public var lastReceivedWebhookEvent: Double?
        @Named("lastSyncedAt")
        public var lastSyncedAt: Double?
        @Named("syncState")
        public var syncState: Vercel.Team.Saml.Connection.SyncState?

        public init(
            connectedAt: Double,
            state: String,
            type: String,
            status: String,
            lastReceivedWebhookEvent: Double? = nil,
            lastSyncedAt: Double? = nil,
            syncState: Vercel.Team.Saml.Connection.SyncState? = nil
        ) {
            self.connectedAt = connectedAt
            self.state = state
            self.type = type
            self.status = status
            self.lastReceivedWebhookEvent = lastReceivedWebhookEvent
            self.lastSyncedAt = lastSyncedAt
            self.syncState = syncState
        }
    }
}

extension Vercel.Team.Saml {
    public enum DefaultRedirectUri: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v0App
        case v0Dev
        case vercelCom
        case other(String)
    }
}

extension Vercel.Team.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Directory: Hashable, Sendable, JSON.Coded {
        @Named("connectedAt")
        public var connectedAt: Double
        public var state: String
        public var type: String
        @Named("lastReceivedWebhookEvent")
        public var lastReceivedWebhookEvent: Double?
        @Named("lastSyncedAt")
        public var lastSyncedAt: Double?
        @Named("syncState")
        public var syncState: Vercel.Team.Saml.Directory.SyncState?

        public init(connectedAt: Double, state: String, type: String, lastReceivedWebhookEvent: Double? = nil, lastSyncedAt: Double? = nil, syncState: Vercel.Team.Saml.Directory.SyncState? = nil) {
            self.connectedAt = connectedAt
            self.state = state
            self.type = type
            self.lastReceivedWebhookEvent = lastReceivedWebhookEvent
            self.lastSyncedAt = lastSyncedAt
            self.syncState = syncState
        }
    }
}

extension Vercel.Team.Saml {
    public enum Roles: Hashable, Sendable, JSON.Coded {
        indirect case accessGroupId(Vercel.Team.Saml.Roles.AccessGroupId)
        indirect case teamRoles(Vercel.Team.Saml.Roles.TeamRoles)
        indirect case choice(Vercel.Team.Saml.Roles.Choice)
        case other(JSON)
    }
}

extension Vercel.Team.SensitiveEnvironmentVariablePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        public var plan: Vercel.Team.Billing.Plan

        public init(plan: Vercel.Team.Billing.Plan) {
            self.plan = plan
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connect: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Vercel.Team {
    public enum DefaultContinuousUsageKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metered
        case unmetered
        case other(String)
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultDeploymentProtection: Hashable, Sendable, JSON.Coded {
        @Named("passwordProtection")
        public var passwordProtection: Vercel.Team.DefaultDeploymentProtection.PasswordProtection?
        @Named("ssoProtection")
        public var ssoProtection: Vercel.Team.DefaultDeploymentProtection.SsoProtection?

        public init(passwordProtection: Vercel.Team.DefaultDeploymentProtection.PasswordProtection? = nil, ssoProtection: Vercel.Team.DefaultDeploymentProtection.SsoProtection? = nil) {
            self.passwordProtection = passwordProtection
            self.ssoProtection = ssoProtection
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultExpirationSettings: Hashable, Sendable, JSON.Coded {
        @Named("deploymentsToKeep")
        public var deploymentsToKeep: Double?
        @Named("expirationDays")
        public var expirationDays: Double?
        @Named("expirationDaysCanceled")
        public var expirationDaysCanceled: Double?
        @Named("expirationDaysErrored")
        public var expirationDaysErrored: Double?
        @Named("expirationDaysProduction")
        public var expirationDaysProduction: Double?

        public init(
            deploymentsToKeep: Double? = nil,
            expirationDays: Double? = nil,
            expirationDaysCanceled: Double? = nil,
            expirationDaysErrored: Double? = nil,
            expirationDaysProduction: Double? = nil
        ) {
            self.deploymentsToKeep = deploymentsToKeep
            self.expirationDays = expirationDays
            self.expirationDaysCanceled = expirationDaysCanceled
            self.expirationDaysErrored = expirationDaysErrored
            self.expirationDaysProduction = expirationDaysProduction
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultPassport: Hashable, Sendable, JSON.Coded {
        @Named("connectorId")
        public var connectorId: String
        @Named("deploymentType")
        public var deploymentType: Vercel.Team.DefaultPassport.DeploymentType

        public init(connectorId: String, deploymentType: Vercel.Team.DefaultPassport.DeploymentType) {
            self.connectorId = connectorId
            self.deploymentType = deploymentType
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultProjectJobs: Hashable, Sendable, JSON.Coded {
        @Named("flag-definitions-present")
        public var flagDefinitionsPresent: Vercel.Team.DefaultProjectJobs.FlagDefinitionsPresent?
        @Named("health-check")
        public var healthCheck: Vercel.Team.DefaultProjectJobs.HealthCheck?
        public var lint: Vercel.Team.DefaultProjectJobs.Lint?
        @Named("mfe-config-present")
        public var mfeConfigPresent: Vercel.Team.DefaultProjectJobs.MfeConfigPresent?
        public var typecheck: Vercel.Team.DefaultProjectJobs.Typecheck?

        public init(
            flagDefinitionsPresent: Vercel.Team.DefaultProjectJobs.FlagDefinitionsPresent? = nil,
            healthCheck: Vercel.Team.DefaultProjectJobs.HealthCheck? = nil,
            lint: Vercel.Team.DefaultProjectJobs.Lint? = nil,
            mfeConfigPresent: Vercel.Team.DefaultProjectJobs.MfeConfigPresent? = nil,
            typecheck: Vercel.Team.DefaultProjectJobs.Typecheck? = nil
        ) {
            self.flagDefinitionsPresent = flagDefinitionsPresent
            self.healthCheck = healthCheck
            self.lint = lint
            self.mfeConfigPresent = mfeConfigPresent
            self.typecheck = typecheck
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultRoles: Hashable, Sendable, JSON.Coded {
        @Named("teamPermissions")
        public var teamPermissions: [Vercel.Team.DefaultRoles.TeamPermissions]?
        @Named("teamRoles")
        public var teamRoles: [Vercel.Team.DefaultRoles.TeamRoles]?

        public init(teamPermissions: [Vercel.Team.DefaultRoles.TeamPermissions]? = nil, teamRoles: [Vercel.Team.DefaultRoles.TeamRoles]? = nil) {
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deploymentSources")
        public var deploymentSources: [Vercel.Team.DeploymentPolicy.DeploymentSources]?
        @Named("gitSources")
        public var gitSources: [Vercel.Team.DeploymentPolicy.GitSources]?

        public init(deploymentSources: [Vercel.Team.DeploymentPolicy.DeploymentSources]? = nil, gitSources: [Vercel.Team.DeploymentPolicy.GitSources]? = nil) {
            self.deploymentSources = deploymentSources
            self.gitSources = gitSources
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentStorageRollout: Hashable, Sendable, JSON.Coded {
        public var cohort: Vercel.Team.DeploymentStorageRollout.Cohort
        @Named("discountAppliedAt")
        public var discountAppliedAt: Double?
        @Named("discountDays")
        public var discountDays: Double?
        @Named("meteredAt")
        public var meteredAt: Double?
        @Named("meterReason")
        public var meterReason: Vercel.Team.DeploymentStorageRollout.MeterReason?
        @Named("retentionAppliedAt")
        public var retentionAppliedAt: Double?
        @Named("retentionOptOutAt")
        public var retentionOptOutAt: Double?

        public init(
            cohort: Vercel.Team.DeploymentStorageRollout.Cohort,
            discountAppliedAt: Double? = nil,
            discountDays: Double? = nil,
            meteredAt: Double? = nil,
            meterReason: Vercel.Team.DeploymentStorageRollout.MeterReason? = nil,
            retentionAppliedAt: Double? = nil,
            retentionOptOutAt: Double? = nil
        ) {
            self.cohort = cohort
            self.discountAppliedAt = discountAppliedAt
            self.discountDays = discountDays
            self.meteredAt = meteredAt
            self.meterReason = meterReason
            self.retentionAppliedAt = retentionAppliedAt
            self.retentionOptOutAt = retentionOptOutAt
        }
    }
}

extension Vercel.Team {
    public enum DirectorySyncSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case organization
        case team
        case other(String)
    }
}

extension Vercel.Team {
    public enum DisjunctiveProductionSecretPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case off
        case on
        case other(String)
    }
}

extension Vercel.Team {
    public enum DpAccessRequestsMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case emailDomain
        case none
        case other(String)
    }
}

extension Vercel.Team {
    public enum EnablePreviewFeedback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case defaultForce
        case off
        case offForce
        case on
        case onForce
        case other(String)
    }
}

extension Vercel.Team {
    public enum EnableProductionFeedback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case defaultForce
        case off
        case offForce
        case on
        case onForce
        case other(String)
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpBuckets: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var `default`: Bool?
        @Named("supportUntil")
        public var supportUntil: Double?

        public init(bucket: String, default: Bool? = nil, supportUntil: Double? = nil) {
            self.bucket = bucket
            self.`default` = `default`
            self.supportUntil = supportUntil
        }
    }
}

extension Vercel.Team {
    public enum Limited: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Membership: Hashable, Sendable, JSON.Coded {
        public let confirmed: Vercel.Team.Membership.Confirmed
        public var created: Double
        @Named("createdAt")
        public var createdAt: Double
        public var role: Vercel.Team.Membership.Role
        @Named("accessRequestedAt")
        public var accessRequestedAt: Double?
        public var entitlements: [Vercel.Team.Membership.Entitlements]?
        @Named("isOrgBackingTeamMembership")
        public var isOrgBackingTeamMembership: Bool?
        @Named("joinedFrom")
        public var joinedFrom: Vercel.Team.Membership.JoinedFrom?
        @Named("organizationId")
        public var organizationId: String?
        @Named("teamId")
        public var teamId: String?
        @Named("teamPermissions")
        public var teamPermissions: [Vercel.Team.Membership.TeamPermissions]?
        @Named("teamRoles")
        public var teamRoles: [Vercel.Team.Membership.TeamRoles]?
        public var uid: String?

        public init(
            created: Double,
            createdAt: Double,
            role: Vercel.Team.Membership.Role,
            accessRequestedAt: Double? = nil,
            entitlements: [Vercel.Team.Membership.Entitlements]? = nil,
            isOrgBackingTeamMembership: Bool? = nil,
            joinedFrom: Vercel.Team.Membership.JoinedFrom? = nil,
            organizationId: String? = nil,
            teamId: String? = nil,
            teamPermissions: [Vercel.Team.Membership.TeamPermissions]? = nil,
            teamRoles: [Vercel.Team.Membership.TeamRoles]? = nil,
            uid: String? = nil
        ) {
            self.created = created
            self.createdAt = createdAt
            self.role = role
            self.accessRequestedAt = accessRequestedAt
            self.entitlements = entitlements
            self.isOrgBackingTeamMembership = isOrgBackingTeamMembership
            self.joinedFrom = joinedFrom
            self.organizationId = organizationId
            self.teamId = teamId
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
            self.uid = uid
            self.confirmed = .`true`
        }

        private init(
            confirmed: Vercel.Team.Membership.Confirmed,
            created: Double,
            createdAt: Double,
            role: Vercel.Team.Membership.Role,
            accessRequestedAt: Double?,
            entitlements: [Vercel.Team.Membership.Entitlements]?,
            isOrgBackingTeamMembership: Bool?,
            joinedFrom: Vercel.Team.Membership.JoinedFrom?,
            organizationId: String?,
            teamId: String?,
            teamPermissions: [Vercel.Team.Membership.TeamPermissions]?,
            teamRoles: [Vercel.Team.Membership.TeamRoles]?,
            uid: String?
        ) {
            self.confirmed = confirmed
            self.created = created
            self.createdAt = createdAt
            self.role = role
            self.accessRequestedAt = accessRequestedAt
            self.entitlements = entitlements
            self.isOrgBackingTeamMembership = isOrgBackingTeamMembership
            self.joinedFrom = joinedFrom
            self.organizationId = organizationId
            self.teamId = teamId
            self.teamPermissions = teamPermissions
            self.teamRoles = teamRoles
            self.uid = uid
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NsnbConfig: Hashable, Sendable, JSON.Coded {
        public var preference: Vercel.Team.NsnbConfig.Preference

        public init(preference: Vercel.Team.NsnbConfig.Preference) {
            self.preference = preference
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteCaching: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("blobStores")
        public var blobStores: Double?
        @Named("buildEntitlements")
        public var buildEntitlements: Vercel.Team.ResourceConfig.BuildEntitlements?
        @Named("buildMachine")
        public var buildMachine: Vercel.Team.ResourceConfig.BuildMachine?
        @Named("concurrentBuilds")
        public var concurrentBuilds: Double?
        @Named("customEnvironmentsPerProject")
        public var customEnvironmentsPerProject: Double?
        @Named("edgeConfigs")
        public var edgeConfigs: Double?
        @Named("edgeConfigSize")
        public var edgeConfigSize: Double?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("kvDatabases")
        public var kvDatabases: Double?
        @Named("postgresDatabases")
        public var postgresDatabases: Double?
        @Named("serverlessFunctionMaxMemorySize")
        public var serverlessFunctionMaxMemorySize: Double?

        public init(
            blobStores: Double? = nil,
            buildEntitlements: Vercel.Team.ResourceConfig.BuildEntitlements? = nil,
            buildMachine: Vercel.Team.ResourceConfig.BuildMachine? = nil,
            concurrentBuilds: Double? = nil,
            customEnvironmentsPerProject: Double? = nil,
            edgeConfigs: Double? = nil,
            edgeConfigSize: Double? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            kvDatabases: Double? = nil,
            postgresDatabases: Double? = nil,
            serverlessFunctionMaxMemorySize: Double? = nil
        ) {
            self.blobStores = blobStores
            self.buildEntitlements = buildEntitlements
            self.buildMachine = buildMachine
            self.concurrentBuilds = concurrentBuilds
            self.customEnvironmentsPerProject = customEnvironmentsPerProject
            self.edgeConfigs = edgeConfigs
            self.edgeConfigSize = edgeConfigSize
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.kvDatabases = kvDatabases
            self.postgresDatabases = postgresDatabases
            self.serverlessFunctionMaxMemorySize = serverlessFunctionMaxMemorySize
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool
        public var connection: Vercel.Team.Saml.Connection?
        @Named("defaultRedirectUri")
        public var defaultRedirectUri: Vercel.Team.Saml.DefaultRedirectUri?
        public var directory: Vercel.Team.Saml.Directory?
        public var roles: [String: Vercel.Team.Saml.Roles]?

        public init(
            enforced: Bool,
            connection: Vercel.Team.Saml.Connection? = nil,
            defaultRedirectUri: Vercel.Team.Saml.DefaultRedirectUri? = nil,
            directory: Vercel.Team.Saml.Directory? = nil,
            roles: [String: Vercel.Team.Saml.Roles]? = nil
        ) {
            self.enforced = enforced
            self.connection = connection
            self.defaultRedirectUri = defaultRedirectUri
            self.directory = directory
            self.roles = roles
        }
    }
}

extension Vercel.Team {
    public enum SensitiveEnvironmentVariablePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case off
        case on
        case other(String)
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictConnectors: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("updatedAt")
        public var updatedAt: Double

        public init(enabled: Bool, updatedAt: Double) {
            self.enabled = enabled
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictDeploymentProtectionSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("updatedAt")
        public var updatedAt: Double

        public init(enabled: Bool, updatedAt: Double) {
            self.enabled = enabled
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictPasswordProtectionSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("updatedAt")
        public var updatedAt: Double

        public init(enabled: Bool, updatedAt: Double) {
            self.enabled = enabled
            self.updatedAt = updatedAt
        }
    }
}

extension Vercel.Team {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictShareableLinks: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("updatedAt")
        public var updatedAt: Double

        public init(enabled: Bool, updatedAt: Double) {
            self.enabled = enabled
            self.updatedAt = updatedAt
        }
    }
}
