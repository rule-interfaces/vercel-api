import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3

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
        public var connect: Vercel.RemoteCaching?
        @Named("defaultContinuousUsageKind")
        public var defaultContinuousUsageKind: Vercel.Team.DefaultContinuousUsageKind?
        @Named("defaultExpirationSettings")
        public var defaultExpirationSettings: Vercel.DefaultExpirationSettings?
        @Named("defaultPassport")
        public var defaultPassport: Vercel.Passport?
        @Named("defaultProjectJobs")
        public var defaultProjectJobs: Vercel.DefaultProjectJobs?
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
        public var ipBuckets: [Vercel.IpBuckets]?
        public var membership: Vercel.Membership?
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
        public var remoteCaching: Vercel.RemoteCaching?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?
        @Named("resourceConfig")
        public var resourceConfig: Vercel.Team.ResourceConfig?
        public var saml: Vercel.Team.Saml?
        @Named("sensitiveEnvironmentVariablePolicy")
        public var sensitiveEnvironmentVariablePolicy: Vercel.Team.SensitiveEnvironmentVariablePolicy?
        @Named("strictConnectors")
        public var strictConnectors: Vercel.StrictConnectors?
        @Named("strictDeploymentProtectionSettings")
        public var strictDeploymentProtectionSettings: Vercel.StrictConnectors?
        @Named("strictPasswordProtectionSettings")
        public var strictPasswordProtectionSettings: Vercel.StrictConnectors?
        @Named("strictShareableLinks")
        public var strictShareableLinks: Vercel.StrictConnectors?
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
            connect: Vercel.RemoteCaching? = nil,
            defaultContinuousUsageKind: Vercel.Team.DefaultContinuousUsageKind? = nil,
            defaultExpirationSettings: Vercel.DefaultExpirationSettings? = nil,
            defaultPassport: Vercel.Passport? = nil,
            defaultProjectJobs: Vercel.DefaultProjectJobs? = nil,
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
            ipBuckets: [Vercel.IpBuckets]? = nil,
            membership: Vercel.Membership? = nil,
            name: String? = nil,
            nsnbConfig: Vercel.Team.NsnbConfig? = nil,
            orgRootTeamId: String? = nil,
            parentId: String? = nil,
            personalAccessTokensInvalidatedAt: Double? = nil,
            platform: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            remoteCaching: Vercel.RemoteCaching? = nil,
            requireVerifiedCommits: Bool? = nil,
            resourceConfig: Vercel.Team.ResourceConfig? = nil,
            saml: Vercel.Team.Saml? = nil,
            sensitiveEnvironmentVariablePolicy: Vercel.Team.SensitiveEnvironmentVariablePolicy? = nil,
            strictConnectors: Vercel.StrictConnectors? = nil,
            strictDeploymentProtectionSettings: Vercel.StrictConnectors? = nil,
            strictPasswordProtectionSettings: Vercel.StrictConnectors? = nil,
            strictShareableLinks: Vercel.StrictConnectors? = nil,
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
            connect: Vercel.RemoteCaching?,
            defaultContinuousUsageKind: Vercel.Team.DefaultContinuousUsageKind?,
            defaultExpirationSettings: Vercel.DefaultExpirationSettings?,
            defaultPassport: Vercel.Passport?,
            defaultProjectJobs: Vercel.DefaultProjectJobs?,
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
            ipBuckets: [Vercel.IpBuckets]?,
            membership: Vercel.Membership?,
            name: String?,
            nsnbConfig: Vercel.Team.NsnbConfig?,
            orgRootTeamId: String?,
            parentId: String?,
            personalAccessTokensInvalidatedAt: Double?,
            platform: Bool?,
            previewDeploymentSuffix: String?,
            remoteCaching: Vercel.RemoteCaching?,
            requireVerifiedCommits: Bool?,
            resourceConfig: Vercel.Team.ResourceConfig?,
            saml: Vercel.Team.Saml?,
            sensitiveEnvironmentVariablePolicy: Vercel.Team.SensitiveEnvironmentVariablePolicy?,
            strictConnectors: Vercel.StrictConnectors?,
            strictDeploymentProtectionSettings: Vercel.StrictConnectors?,
            strictPasswordProtectionSettings: Vercel.StrictConnectors?,
            strictShareableLinks: Vercel.StrictConnectors?,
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
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var `default`: Vercel.Team.ResourceConfig.BuildMachine.Default?

        public init(default: Vercel.Team.ResourceConfig.BuildMachine.Default? = nil) {
            self.`default` = `default`
        }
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

extension Vercel.Team.Saml {
    public enum DefaultRedirectUri: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v0App
        case v0Dev
        case vercelCom
        case other(String)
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
        public var passwordProtection: Vercel.PasswordProtection?
        @Named("ssoProtection")
        public var ssoProtection: Vercel.PasswordProtection?

        public init(passwordProtection: Vercel.PasswordProtection? = nil, ssoProtection: Vercel.PasswordProtection? = nil) {
            self.passwordProtection = passwordProtection
            self.ssoProtection = ssoProtection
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
        public var deploymentSources: [Vercel.DeploymentSources]?
        @Named("gitSources")
        public var gitSources: [Vercel.GitSources]?

        public init(deploymentSources: [Vercel.DeploymentSources]? = nil, gitSources: [Vercel.GitSources]? = nil) {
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
    public enum Limited: Hashable, Sendable, JSON.Coded {
        case `false`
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
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("blobStores")
        public var blobStores: Double?
        @Named("buildEntitlements")
        public var buildEntitlements: Vercel.BuildEntitlements?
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
            buildEntitlements: Vercel.BuildEntitlements? = nil,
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
        public var connection: Vercel.Connection?
        @Named("defaultRedirectUri")
        public var defaultRedirectUri: Vercel.Team.Saml.DefaultRedirectUri?
        public var directory: Vercel.Directory?
        public var roles: [String: Vercel.Next10]?

        public init(
            enforced: Bool,
            connection: Vercel.Connection? = nil,
            defaultRedirectUri: Vercel.Team.Saml.DefaultRedirectUri? = nil,
            directory: Vercel.Directory? = nil,
            roles: [String: Vercel.Next10]? = nil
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
