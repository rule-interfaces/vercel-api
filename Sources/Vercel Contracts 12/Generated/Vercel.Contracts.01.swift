import Coder_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts12.V11 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts12.V11.Projects.Request.CreateQuery,
                _ request: VercelContracts12.V11.Projects.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts12.V11.Projects.Reply.Create
        }
    }
}

extension VercelContracts12.V11.Projects: HTTP.Interface {}

extension VercelContracts12.V11.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v11/projects"
        HTTP.Query.form(VercelContracts12.V11.Projects.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts12.V11.Projects.Request.Create.self)
    }
}

extension VercelContracts12.V11.Projects {
    public enum Reply {}
}

extension VercelContracts12.V11.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var alias: [VercelContracts12.V11.Projects.Reply.Create.Alias]
        @Named("defaultResourceConfig")
        public var defaultResourceConfig: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig
        @Named("deploymentExpiration")
        public var deploymentExpiration: VercelContracts12.V11.Projects.Reply.Create.DeploymentExpiration
        @Named("directoryListing")
        public var directoryListing: Bool
        public var id: String
        public var name: String
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts12.V11.Projects.Reply.Create.NodeVersion
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig
        public var analytics: VercelContracts12.V11.Projects.Reply.Create.Analytics?
        @Named("appliedCve55182Migration")
        public var appliedCve55182Migration: Bool?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("autoAssignCustomDomainsUpdatedBy")
        public var autoAssignCustomDomainsUpdatedBy: String?
        @Named("autoExposeSystemEnvs")
        public var autoExposeSystemEnvs: Bool?
        public var avatar: String?
        @Named("avatarDarkMode")
        public var avatarDarkMode: String?
        public var blobs: VercelContracts12.V11.Projects.Reply.Create.Blobs?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("concurrencyBucketName")
        public var concurrencyBucketName: String?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        @Named("connectConfigurations")
        public var connectConfigurations: [VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations]?
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: VercelContracts12.V11.Projects.Reply.Create.Creator?
        public var crons: VercelContracts12.V11.Projects.Reply.Create.Crons?
        @Named("customEnvironments")
        public var customEnvironments: [VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments]?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("dataCache")
        public var dataCache: VercelContracts12.V11.Projects.Reply.Create.DataCache?
        @Named("deploymentPolicy")
        public var deploymentPolicy: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy?
        @Named("devCommand")
        public var devCommand: String?
        @Named("dismissedToasts")
        public var dismissedToasts: [VercelContracts12.V11.Projects.Reply.Create.DismissedToasts]?
        @Named("enableAffectedProjectsDeployments")
        public var enableAffectedProjectsDeployments: Bool?
        @Named("enableExternalRewriteCaching")
        public var enableExternalRewriteCaching: Bool?
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Bool?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Bool?
        public var env: [VercelContracts12.V11.Projects.Reply.Create.Env]?
        public var expiration: VercelContracts12.V11.Projects.Reply.Create.Expiration?
        public var features: VercelContracts12.V11.Projects.Reply.Create.Features?
        public var framework: VercelContracts12.V11.Projects.Reply.Create.Framework?
        @Named("gitComments")
        public var gitComments: VercelContracts12.V11.Projects.Reply.Create.GitComments?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitLFS")
        public var gitLfs: Bool?
        @Named("gitProviderOptions")
        public var gitProviderOptions: VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions?
        @Named("hasActiveBranches")
        public var hasActiveBranches: Bool?
        @Named("hasDeployments")
        public var hasDeployments: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("internalRoutes")
        public var internalRoutes: [VercelContracts12.V11.Projects.Reply.Create.InternalRoutes]?
        @Named("ipBuckets")
        public var ipBuckets: [VercelContracts12.V11.Projects.Reply.Create.IpBuckets]?
        public var jobs: VercelContracts12.V11.Projects.Reply.Create.Jobs?
        @Named("lastAliasRequest")
        public var lastAliasRequest: VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest?
        @Named("lastRollbackTarget")
        public var lastRollbackTarget: JSON?
        @Named("latestDeployments")
        public var latestDeployments: [VercelContracts12.V11.Projects.Reply.Create.LatestDeployments]?
        public var link: VercelContracts12.V11.Projects.Reply.Create.Link?
        public var live: Bool?
        public var microfrontends: VercelContracts12.V11.Projects.Reply.Create.Microfrontends?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: VercelContracts12.V11.Projects.Reply.Create.OidcTokenConfig?
        @Named("optionsAllowlist")
        public var optionsAllowlist: VercelContracts12.V11.Projects.Reply.Create.OptionsAllowlist?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        public var passport: VercelContracts12.V11.Projects.Reply.Create.Passport?
        @Named("passwordProtection")
        public var passwordProtection: VercelContracts12.V11.Projects.Reply.Create.PasswordProtection?
        public var paused: Bool?
        public var permissions: Vercel.Indirect<VercelContracts12.V11.Projects.Reply.Create.Permissions>?
        @Named("previewDeploymentsDisabled")
        public var previewDeploymentsDisabled: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("productionDeploymentsFastLane")
        public var productionDeploymentsFastLane: Bool?
        @Named("protectedSourcemaps")
        public var protectedSourcemaps: Bool?
        @Named("protectionBypass")
        public var protectionBypass: [String: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass]?
        @Named("protectionConfig")
        public var protectionConfig: VercelContracts12.V11.Projects.Reply.Create.ProtectionConfig?
        @Named("rollbackDescription")
        public var rollbackDescription: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription?
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts12.V11.Projects.Reply.Create.RollingRelease?
        @Named("rootDirectory")
        public var rootDirectory: String?
        public var sandbox: VercelContracts12.V11.Projects.Reply.Create.Sandbox?
        public var security: VercelContracts12.V11.Projects.Reply.Create.Security?
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String?
        @Named("serverlessFunctionZeroConfigFailover")
        public var serverlessFunctionZeroConfigFailover: Bool?
        public var services: [VercelContracts12.V11.Projects.Reply.Create.Services]?
        @Named("skewProtectionAllowedDomains")
        public var skewProtectionAllowedDomains: [String]?
        @Named("skewProtectionBoundaryAt")
        public var skewProtectionBoundaryAt: Double?
        @Named("skewProtectionMaxAge")
        public var skewProtectionMaxAge: Double?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("speedInsights")
        public var speedInsights: VercelContracts12.V11.Projects.Reply.Create.SpeedInsights?
        @Named("ssoProtection")
        public var ssoProtection: VercelContracts12.V11.Projects.Reply.Create.SsoProtection?
        @Named("staticIps")
        public var staticIps: VercelContracts12.V11.Projects.Reply.Create.StaticIps?
        public var targets: [String: VercelContracts12.V11.Projects.Reply.Create.Targets]?
        public var tier: VercelContracts12.V11.Projects.Reply.Create.Tier?
        public var tracing: VercelContracts12.V11.Projects.Reply.Create.Tracing?
        @Named("transferCompletedAt")
        public var transferCompletedAt: Double?
        @Named("transferredFromAccountId")
        public var transferredFromAccountId: String?
        @Named("transferStartedAt")
        public var transferStartedAt: Double?
        @Named("transferToAccountId")
        public var transferToAccountId: String?
        @Named("trustedIps")
        public var trustedIps: VercelContracts12.V11.Projects.Reply.Create.TrustedIps?
        @Named("trustedSources")
        public var trustedSources: VercelContracts12.V11.Projects.Reply.Create.TrustedSources?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("usageStatus")
        public var usageStatus: VercelContracts12.V11.Projects.Reply.Create.UsageStatus?
        public var v0: Bool?
        @Named("v0Created")
        public var v0Created: Bool?
        @Named("vercelFlags")
        public var vercelFlags: VercelContracts12.V11.Projects.Reply.Create.VercelFlags?
        @Named("webAnalytics")
        public var webAnalytics: VercelContracts12.V11.Projects.Reply.Create.WebAnalytics?

        @inline(never)
        public init(
            accountId: String,
            alias: [VercelContracts12.V11.Projects.Reply.Create.Alias],
            defaultResourceConfig: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig,
            deploymentExpiration: VercelContracts12.V11.Projects.Reply.Create.DeploymentExpiration,
            directoryListing: Bool,
            id: String,
            name: String,
            nodeVersion: VercelContracts12.V11.Projects.Reply.Create.NodeVersion,
            resourceConfig: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig,
            analytics: VercelContracts12.V11.Projects.Reply.Create.Analytics? = nil,
            appliedCve55182Migration: Bool? = nil,
            autoAssignCustomDomains: Bool? = nil,
            autoAssignCustomDomainsUpdatedBy: String? = nil,
            autoExposeSystemEnvs: Bool? = nil,
            avatar: String? = nil,
            avatarDarkMode: String? = nil,
            blobs: VercelContracts12.V11.Projects.Reply.Create.Blobs? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            concurrencyBucketName: String? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            connectConfigurations: [VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations]? = nil,
            createdAt: Double? = nil,
            creator: VercelContracts12.V11.Projects.Reply.Create.Creator? = nil,
            crons: VercelContracts12.V11.Projects.Reply.Create.Crons? = nil,
            customEnvironments: [VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments]? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            dataCache: VercelContracts12.V11.Projects.Reply.Create.DataCache? = nil,
            deploymentPolicy: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy? = nil,
            devCommand: String? = nil,
            dismissedToasts: [VercelContracts12.V11.Projects.Reply.Create.DismissedToasts]? = nil,
            enableAffectedProjectsDeployments: Bool? = nil,
            enableExternalRewriteCaching: Bool? = nil,
            enablePreviewFeedback: Bool? = nil,
            enableProductionFeedback: Bool? = nil,
            env: [VercelContracts12.V11.Projects.Reply.Create.Env]? = nil,
            expiration: VercelContracts12.V11.Projects.Reply.Create.Expiration? = nil,
            features: VercelContracts12.V11.Projects.Reply.Create.Features? = nil,
            framework: VercelContracts12.V11.Projects.Reply.Create.Framework? = nil,
            gitComments: VercelContracts12.V11.Projects.Reply.Create.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            gitProviderOptions: VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions? = nil,
            hasActiveBranches: Bool? = nil,
            hasDeployments: Bool? = nil,
            installCommand: String? = nil,
            internalRoutes: [VercelContracts12.V11.Projects.Reply.Create.InternalRoutes]? = nil,
            ipBuckets: [VercelContracts12.V11.Projects.Reply.Create.IpBuckets]? = nil,
            jobs: VercelContracts12.V11.Projects.Reply.Create.Jobs? = nil,
            lastAliasRequest: VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest? = nil,
            lastRollbackTarget: JSON? = nil,
            latestDeployments: [VercelContracts12.V11.Projects.Reply.Create.LatestDeployments]? = nil,
            link: VercelContracts12.V11.Projects.Reply.Create.Link? = nil,
            live: Bool? = nil,
            microfrontends: VercelContracts12.V11.Projects.Reply.Create.Microfrontends? = nil,
            oidcTokenConfig: VercelContracts12.V11.Projects.Reply.Create.OidcTokenConfig? = nil,
            optionsAllowlist: VercelContracts12.V11.Projects.Reply.Create.OptionsAllowlist? = nil,
            outputDirectory: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passport: VercelContracts12.V11.Projects.Reply.Create.Passport? = nil,
            passwordProtection: VercelContracts12.V11.Projects.Reply.Create.PasswordProtection? = nil,
            paused: Bool? = nil,
            permissions: Vercel.Indirect<VercelContracts12.V11.Projects.Reply.Create.Permissions>? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            productionDeploymentsFastLane: Bool? = nil,
            protectedSourcemaps: Bool? = nil,
            protectionBypass: [String: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass]? = nil,
            protectionConfig: VercelContracts12.V11.Projects.Reply.Create.ProtectionConfig? = nil,
            rollbackDescription: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription? = nil,
            rollingRelease: VercelContracts12.V11.Projects.Reply.Create.RollingRelease? = nil,
            rootDirectory: String? = nil,
            sandbox: VercelContracts12.V11.Projects.Reply.Create.Sandbox? = nil,
            security: VercelContracts12.V11.Projects.Reply.Create.Security? = nil,
            serverlessFunctionRegion: String? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            services: [VercelContracts12.V11.Projects.Reply.Create.Services]? = nil,
            skewProtectionAllowedDomains: [String]? = nil,
            skewProtectionBoundaryAt: Double? = nil,
            skewProtectionMaxAge: Double? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            speedInsights: VercelContracts12.V11.Projects.Reply.Create.SpeedInsights? = nil,
            ssoProtection: VercelContracts12.V11.Projects.Reply.Create.SsoProtection? = nil,
            staticIps: VercelContracts12.V11.Projects.Reply.Create.StaticIps? = nil,
            targets: [String: VercelContracts12.V11.Projects.Reply.Create.Targets]? = nil,
            tier: VercelContracts12.V11.Projects.Reply.Create.Tier? = nil,
            tracing: VercelContracts12.V11.Projects.Reply.Create.Tracing? = nil,
            transferCompletedAt: Double? = nil,
            transferredFromAccountId: String? = nil,
            transferStartedAt: Double? = nil,
            transferToAccountId: String? = nil,
            trustedIps: VercelContracts12.V11.Projects.Reply.Create.TrustedIps? = nil,
            trustedSources: VercelContracts12.V11.Projects.Reply.Create.TrustedSources? = nil,
            updatedAt: Double? = nil,
            usageStatus: VercelContracts12.V11.Projects.Reply.Create.UsageStatus? = nil,
            v0: Bool? = nil,
            v0Created: Bool? = nil,
            vercelFlags: VercelContracts12.V11.Projects.Reply.Create.VercelFlags? = nil,
            webAnalytics: VercelContracts12.V11.Projects.Reply.Create.WebAnalytics? = nil
        ) {
            self.accountId = accountId
            self.alias = alias
            self.defaultResourceConfig = defaultResourceConfig
            self.deploymentExpiration = deploymentExpiration
            self.directoryListing = directoryListing
            self.id = id
            self.name = name
            self.nodeVersion = nodeVersion
            self.resourceConfig = resourceConfig
            self.analytics = analytics
            self.appliedCve55182Migration = appliedCve55182Migration
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.autoAssignCustomDomainsUpdatedBy = autoAssignCustomDomainsUpdatedBy
            self.autoExposeSystemEnvs = autoExposeSystemEnvs
            self.avatar = avatar
            self.avatarDarkMode = avatarDarkMode
            self.blobs = blobs
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.concurrencyBucketName = concurrencyBucketName
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.connectConfigurations = connectConfigurations
            self.createdAt = createdAt
            self.creator = creator
            self.crons = crons
            self.customEnvironments = customEnvironments
            self.customerSupportCodeVisibility = customerSupportCodeVisibility
            self.dataCache = dataCache
            self.deploymentPolicy = deploymentPolicy
            self.devCommand = devCommand
            self.dismissedToasts = dismissedToasts
            self.enableAffectedProjectsDeployments = enableAffectedProjectsDeployments
            self.enableExternalRewriteCaching = enableExternalRewriteCaching
            self.enablePreviewFeedback = enablePreviewFeedback
            self.enableProductionFeedback = enableProductionFeedback
            self.env = env
            self.expiration = expiration
            self.features = features
            self.framework = framework
            self.gitComments = gitComments
            self.gitForkProtection = gitForkProtection
            self.gitLfs = gitLfs
            self.gitProviderOptions = gitProviderOptions
            self.hasActiveBranches = hasActiveBranches
            self.hasDeployments = hasDeployments
            self.installCommand = installCommand
            self.internalRoutes = internalRoutes
            self.ipBuckets = ipBuckets
            self.jobs = jobs
            self.lastAliasRequest = lastAliasRequest
            self.lastRollbackTarget = lastRollbackTarget
            self.latestDeployments = latestDeployments
            self.link = link
            self.live = live
            self.microfrontends = microfrontends
            self.oidcTokenConfig = oidcTokenConfig
            self.optionsAllowlist = optionsAllowlist
            self.outputDirectory = outputDirectory
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.passport = passport
            self.passwordProtection = passwordProtection
            self.paused = paused
            self.permissions = permissions
            self.previewDeploymentsDisabled = previewDeploymentsDisabled
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.productionDeploymentsFastLane = productionDeploymentsFastLane
            self.protectedSourcemaps = protectedSourcemaps
            self.protectionBypass = protectionBypass
            self.protectionConfig = protectionConfig
            self.rollbackDescription = rollbackDescription
            self.rollingRelease = rollingRelease
            self.rootDirectory = rootDirectory
            self.sandbox = sandbox
            self.security = security
            self.serverlessFunctionRegion = serverlessFunctionRegion
            self.serverlessFunctionZeroConfigFailover = serverlessFunctionZeroConfigFailover
            self.services = services
            self.skewProtectionAllowedDomains = skewProtectionAllowedDomains
            self.skewProtectionBoundaryAt = skewProtectionBoundaryAt
            self.skewProtectionMaxAge = skewProtectionMaxAge
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.speedInsights = speedInsights
            self.ssoProtection = ssoProtection
            self.staticIps = staticIps
            self.targets = targets
            self.tier = tier
            self.tracing = tracing
            self.transferCompletedAt = transferCompletedAt
            self.transferredFromAccountId = transferredFromAccountId
            self.transferStartedAt = transferStartedAt
            self.transferToAccountId = transferToAccountId
            self.trustedIps = trustedIps
            self.trustedSources = trustedSources
            self.updatedAt = updatedAt
            self.usageStatus = usageStatus
            self.v0 = v0
            self.v0Created = v0Created
            self.vercelFlags = vercelFlags
            self.webAnalytics = webAnalytics
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.ConfiguredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "CNAME": .cname
            case "dns-01": .dns01
            case "http": .http
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .cname: "CNAME"
        case .dns01: "dns-01"
        case .http: "http"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.AliasAssigned {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksConclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Plan {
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

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadySubstate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTED": .promoted
            case "ROLLING": .rolling
            case "STAGED": .staged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promoted: "PROMOTED"
        case .rolling: "ROLLING"
        case .staged: "STAGED"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var dest: String?
        public var src: String?

        public init(use: String, dest: String? = nil, src: String? = nil) {
            self.use = use
            self.dest = dest
            self.src = src
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var uid: String
        public var username: String
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?

        public init(email: String, uid: String, username: String, githubLogin: String? = nil, gitlabLogin: String? = nil) {
            self.email = email
            self.uid = uid
            self.username = username
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenClaims: Hashable, Sendable, JSON.Coded {
        public var aud: String
        public var environment: String
        public var iss: String
        public var owner: String
        public var ownerId: String
        public var project: String
        public var projectId: String
        public var scope: String
        public var sub: String
        public var customEnvironmentId: String?
        public var deploymentId: String?
        public var mfeGroupIds: [String]?
        public var plan: String?
        public var projectTier: String?

        public init(
            aud: String,
            environment: String,
            iss: String,
            owner: String,
            ownerId: String,
            project: String,
            projectId: String,
            scope: String,
            sub: String,
            customEnvironmentId: String? = nil,
            deploymentId: String? = nil,
            mfeGroupIds: [String]? = nil,
            plan: String? = nil,
            projectTier: String? = nil
        ) {
            self.aud = aud
            self.environment = environment
            self.iss = iss
            self.owner = owner
            self.ownerId = ownerId
            self.project = project
            self.projectId = projectId
            self.scope = scope
            self.sub = sub
            self.customEnvironmentId = customEnvironmentId
            self.deploymentId = deploymentId
            self.mfeGroupIds = mfeGroupIds
            self.plan = plan
            self.projectTier = projectTier
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Environment {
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

extension VercelContracts12.V11.Projects.Reply.Create.Alias.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREVIEW": .preview
            case "PRODUCTION": .production
            case "STAGING": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preview: "PREVIEW"
        case .production: "PRODUCTION"
        case .staging: "STAGING"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias {
    public enum ConfiguredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case cname
        case dns01
        case http
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        @Named("deploymentHostname")
        public var deploymentHostname: String
        public var id: String
        public var name: String
        public var plan: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadyState
        public let type: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadySubstate?
        @Named("requestedAt")
        public var requestedAt: Double?
        public var target: String?
        @Named("teamId")
        public var teamId: String?
        @Named("userId")
        public var userId: String?
        @Named("withCache")
        public var withCache: Bool?

        @inline(never)
        public init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Plan,
            private: Bool,
            readyState: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.AliasAssigned? = nil,
            aliasError: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Builds]? = nil,
            checksConclusion: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksConclusion? = nil,
            checksState: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadySubstate? = nil,
            requestedAt: Double? = nil,
            target: String? = nil,
            teamId: String? = nil,
            userId: String? = nil,
            withCache: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
            self.type = .lambdas
        }

        private init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Plan,
            private: Bool,
            readyState: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadyState,
            type: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.AliasAssigned?,
            aliasError: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Builds]?,
            checksConclusion: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksConclusion?,
            checksState: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment.ReadySubstate?,
            requestedAt: Double?,
            target: String?,
            teamId: String?,
            userId: String?,
            withCache: Bool?
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.type = type
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Alias {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId.Choice {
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

extension VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aws: Hashable, Sendable, JSON.Coded {
        @Named("subnetIds")
        public var subnetIds: [String]
        @Named("securityGroupId")
        public var securityGroupId: String?

        public init(subnetIds: [String], securityGroupId: String? = nil) {
            self.subnetIds = subnetIds
            self.securityGroupId = securityGroupId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations {
    public enum EnvId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId.Choice)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.coder.json(value)
                case .integration(let value): try VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.AppValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.TypeValue

        public init(app: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(app: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.AppValue, type: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App.TypeValue) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.IntegrationValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.TypeValue

        public init(integration: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.IntegrationValue,
            type: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User {
    public enum Via: Hashable, Sendable, JSON.Coded {
        indirect case app(VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.App)
        indirect case integration(VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via.Integration)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.Project.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts12.V11.Projects.Reply.Create.Creator.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") { return .project(try VercelContracts12.V11.Projects.Reply.Create.Creator.Project.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts12.V11.Projects.Reply.Create.Creator.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") { return .integration(try VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("system") { return .system(try VercelContracts12.V11.Projects.Reply.Create.Creator.System.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts12.V11.Projects.Reply.Create.Creator.User.coder.json(value)
                case .project(let value): try VercelContracts12.V11.Projects.Reply.Create.Creator.Project.coder.json(value)
                case .app(let value): try VercelContracts12.V11.Projects.Reply.Create.Creator.App.coder.json(value)
                case .integration(let value): try VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.coder.json(value)
                case .system(let value): try VercelContracts12.V11.Projects.Reply.Create.Creator.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator {
    @Coded(keys: .snake)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts12.V11.Projects.Reply.Create.Creator.User.TypeValue
        public var user: VercelContracts12.V11.Projects.Reply.Create.Creator.User.UserValue
        public var via: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via?

        public init(user: VercelContracts12.V11.Projects.Reply.Create.Creator.User.UserValue, via: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via? = nil) {
            self.user = user
            self.via = via
            self.type = .user
        }

        private init(
            type: VercelContracts12.V11.Projects.Reply.Create.Creator.User.TypeValue,
            user: VercelContracts12.V11.Projects.Reply.Create.Creator.User.UserValue,
            via: VercelContracts12.V11.Projects.Reply.Create.Creator.User.Via?
        ) {
            self.type = type
            self.user = user
            self.via = via
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var project: VercelContracts12.V11.Projects.Reply.Create.Creator.Project.ProjectValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.Creator.Project.TypeValue

        public init(project: VercelContracts12.V11.Projects.Reply.Create.Creator.Project.ProjectValue) {
            self.project = project
            self.type = .project
        }

        private init(project: VercelContracts12.V11.Projects.Reply.Create.Creator.Project.ProjectValue, type: VercelContracts12.V11.Projects.Reply.Create.Creator.Project.TypeValue) {
            self.project = project
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts12.V11.Projects.Reply.Create.Creator.App.AppValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.Creator.App.TypeValue

        public init(app: VercelContracts12.V11.Projects.Reply.Create.Creator.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(app: VercelContracts12.V11.Projects.Reply.Create.Creator.App.AppValue, type: VercelContracts12.V11.Projects.Reply.Create.Creator.App.TypeValue) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.IntegrationValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.TypeValue

        public init(integration: VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(integration: VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.IntegrationValue, type: VercelContracts12.V11.Projects.Reply.Create.Creator.Integration.TypeValue) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts12.V11.Projects.Reply.Create.Creator.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: VercelContracts12.V11.Projects.Reply.Create.Creator.System.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Crons {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Definitions: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var path: String
        public var schedule: String
        public var description: String?
        @Named("hostInferred")
        public var hostInferred: Bool?
        public var source: String?

        public init(host: String, path: String, schedule: String, description: String? = nil, hostInferred: Bool? = nil, source: String? = nil) {
            self.host = host
            self.path = path
            self.schedule = schedule
            self.description = description
            self.hostInferred = hostInferred
            self.source = source
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.Domains {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var reason: String
        public var type: String
        public var value: String

        public init(domain: String, reason: String, type: String, value: String) {
            self.domain = domain
            self.reason = reason
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.TypeValue {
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

extension VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        @Named("apexName")
        public var apexName: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var verified: Bool
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customEnvironmentId")
        public var customEnvironmentId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?
        @Named("updatedAt")
        public var updatedAt: Double?
        public var verification: [VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.Domains.Verification]?

        public init(
            apexName: String,
            name: String,
            projectId: String,
            verified: Bool,
            createdAt: Double? = nil,
            customEnvironmentId: String? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil,
            updatedAt: Double? = nil,
            verification: [VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.Domains.Verification]? = nil
        ) {
            self.apexName = apexName
            self.name = name
            self.projectId = projectId
            self.verified = verified
            self.createdAt = createdAt
            self.customEnvironmentId = customEnvironmentId
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
            self.updatedAt = updatedAt
            self.verification = verification
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachine.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arm64": .arm64
            case "x86_64": .x8664
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arm64: "arm64"
        case .x8664: "x86_64"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic-floor": .basicFloor
            case "build-timeout-failure": .buildTimeoutFailure
            case "enospc-failure": .enospcFailure
            case "enterprise-floor": .enterpriseFloor
            case "high-peak-disk": .highPeakDisk
            case "high-peak-memory": .highPeakMemory
            case "long-build-duration": .longBuildDuration
            case "low-utilization": .lowUtilization
            case "oom-failure": .oomFailure
            case "short-build-duration": .shortBuildDuration
            case "sustained-high-cpu": .sustainedHighCpu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicFloor: "basic-floor"
        case .buildTimeoutFailure: "build-timeout-failure"
        case .enospcFailure: "enospc-failure"
        case .enterpriseFloor: "enterprise-floor"
        case .highPeakDisk: "high-peak-disk"
        case .highPeakMemory: "high-peak-memory"
        case .longBuildDuration: "long-build-duration"
        case .lowUtilization: "low-utilization"
        case .oomFailure: "oom-failure"
        case .shortBuildDuration: "short-build-duration"
        case .sustainedHighCpu: "sustained-high-cpu"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "downgrade": .downgrade
            case "upgrade": .upgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .downgrade: "downgrade"
        case .upgrade: "upgrade"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case upgrade
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineSelection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elastic": .elastic
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elastic: "elastic"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildQueue.Configuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP_NAMESPACE_QUEUE": .skipNamespaceQueue
            case "WAIT_FOR_NAMESPACE_QUEUE": .waitForNamespaceQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skipNamespaceQueue: "SKIP_NAMESPACE_QUEUE"
        case .waitForNamespaceQueue: "WAIT_FOR_NAMESPACE_QUEUE"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Standard.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Standard {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Enhanced {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enhanced
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2 {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _14Cpu28Gb = "14cpu-28gb"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Turbo {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turbo
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["label"] == .string("standard") {
                    return .standard(try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("enhanced") {
                    return .enhanced(try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("14cpu-28gb") {
                    return ._14Cpu28Gb(try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("turbo") {
                    return .turbo(try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standard(let value): try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.json(value)
                case .enhanced(let value): try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.json(value)
                case ._14Cpu28Gb(let value): try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.json(value)
                case .turbo(let value): try VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standard: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Standard.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .standard
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Standard.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enhanced: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .enhanced
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _14Cpu28Gb2: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = ._14Cpu28Gb
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turbo: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .turbo
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.FunctionDefaultMemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "performance": .performance
            case "performance_xl": .performanceXl
            case "standard": .standard
            case "standard_legacy": .standardLegacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .performance: "performance"
        case .performanceXl: "performance_xl"
        case .standard: "standard"
        case .standardLegacy: "standard_legacy"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineType {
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

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    public enum BuildMachineElasticReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicFloor
        case buildTimeoutFailure
        case enospcFailure
        case enterpriseFloor
        case highPeakDisk
        case highPeakMemory
        case longBuildDuration
        case lowUtilization
        case oomFailure
        case shortBuildDuration
        case sustainedHighCpu
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        @Named("algorithmVersion")
        public var algorithmVersion: String
        public var at: Double
        public var direction: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticTransition.Direction

        public init(algorithmVersion: String, at: Double, direction: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticTransition.Direction) {
            self.algorithmVersion = algorithmVersion
            self.at = at
            self.direction = direction
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    public enum ElasticBuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case standard(VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Standard)
        indirect case enhanced(VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Enhanced)
        indirect case _14Cpu28Gb(VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2)
        indirect case turbo(VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine.Turbo)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.Target {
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

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.Target
        public let type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue

        public init(target: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            target: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.Target,
            type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Sources {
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

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.System)
        indirect case custom(VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources {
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

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.Target {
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

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.Target
        public let type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.TypeValue

        public init(target: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            target: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.Target,
            type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Org.Provider {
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

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Org {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Gitlab.Provider {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Gitlab {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gitlab") {
                    return .gitlab(try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Gitlab.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["org", "provider"]) {
                    return .org(try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Org.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Org.coder.json(value)
                case .gitlab(let value): try VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Gitlab.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var provider: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Org.Provider
        public var repo: String?

        public init(org: String, provider: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Org.Provider, repo: String? = nil) {
            self.org = org
            self.provider = provider
            self.repo = repo
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public let provider: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Gitlab.Provider
        public var project: String?

        public init(namespace: String, project: String? = nil) {
            self.namespace = namespace
            self.project = project
            self.provider = .gitlab
        }

        private init(namespace: String, provider: VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Gitlab.Provider, project: String?) {
            self.namespace = namespace
            self.provider = provider
            self.project = project
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.System)
        indirect case custom(VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources {
    public enum Sources: Hashable, Sendable, JSON.Coded {
        indirect case org(VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Org)
        indirect case gitlab(VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources.Gitlab)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments]
        public var sources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Environments],
            sources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments]
        public var sources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Environments],
            sources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accept": .accept
            case "cancel": .cancel
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accept: "accept"
        case .cancel: "cancel"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.CurrentValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.PreviousValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object {
    public enum CurrentValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object {
    public enum PreviousValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["currentValue", "previousValue"]) {
                    return .object(try VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("currentValue")
        public var currentValue: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.CurrentValue
        @Named("previousValue")
        public var previousValue: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.PreviousValue

        public init(
            currentValue: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.CurrentValue,
            previousValue: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object.PreviousValue
        ) {
            self.currentValue = currentValue
            self.previousValue = previousValue
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case cancel
        case delete
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.DismissedToasts {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") { return .redisUrl(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationStoreSecret: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        @Named("integrationProductId")
        public var integrationProductId: String
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.IntegrationStoreSecret.TypeValue

        public init(integrationConfigurationId: String, integrationId: String, integrationProductId: String, storeId: String) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = .integrationStoreSecret
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            integrationProductId: String,
            storeId: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.Target.List {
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

extension VercelContracts12.V11.Projects.Reply.Create.Env.Target.Choice {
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

extension VercelContracts12.V11.Projects.Reply.Create.Env.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts12.V11.Projects.Reply.Create.Env.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts12.V11.Projects.Reply.Create.Env.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts12.V11.Projects.Reply.Create.Env.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts12.V11.Projects.Reply.Create.Env.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "encrypted": .encrypted
            case "plain": .plain
            case "secret": .secret
            case "sensitive": .sensitive
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encrypted: "encrypted"
        case .plain: "plain"
        case .secret: "secret"
        case .sensitive: "sensitive"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "config": .config
            case "secret": .secret
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .config: "config"
        case .secret: "secret"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Env.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts12.V11.Projects.Reply.Create.Env.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts12.V11.Projects.Reply.Create.Env.Target.List])
        indirect case choice(VercelContracts12.V11.Projects.Reply.Create.Env.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Env {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Expiration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["lockedAt", "lockedBy"]) { return .lockedAt(try VercelContracts12.V11.Projects.Reply.Create.Expiration.LockedAt.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["expiresAt"]) { return .expiresAt(try VercelContracts12.V11.Projects.Reply.Create.Expiration.ExpiresAt.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .expiresAt(let value): try VercelContracts12.V11.Projects.Reply.Create.Expiration.ExpiresAt.coder.json(value)
                case .lockedAt(let value): try VercelContracts12.V11.Projects.Reply.Create.Expiration.LockedAt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Expiration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAt: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Double

        public init(expiresAt: Double) {
            self.expiresAt = expiresAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Expiration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockedAt: Hashable, Sendable, JSON.Coded {
        @Named("lockedAt")
        public var lockedAt: Double
        @Named("lockedBy")
        public var lockedBy: String

        public init(lockedAt: Double, lockedBy: String) {
            self.lockedAt = lockedAt
            self.lockedBy = lockedBy
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Framework {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actix-web": .actixWeb
            case "adonisjs": .adonisjs
            case "angular": .angular
            case "ash": .ash
            case "astro": .astro
            case "axum": .axum
            case "blitzjs": .blitzjs
            case "brunch": .brunch
            case "bun": .bun
            case "container": .container
            case "create-react-app": .createReactApp
            case "django": .django
            case "docusaurus": .docusaurus
            case "docusaurus-2": .docusaurus2
            case "dojo": .dojo
            case "eleventy": .eleventy
            case "elysia": .elysia
            case "ember": .ember
            case "eve": .eve
            case "express": .express
            case "factory-eve": .factoryEve
            case "fastapi": .fastapi
            case "fasthtml": .fasthtml
            case "fastify": .fastify
            case "flask": .flask
            case "gatsby": .gatsby
            case "go": .go
            case "gridsome": .gridsome
            case "h3": .h3
            case "hexo": .hexo
            case "hono": .hono
            case "hugo": .hugo
            case "hydrogen": .hydrogen
            case "ionic-angular": .ionicAngular
            case "ionic-react": .ionicReact
            case "jekyll": .jekyll
            case "koa": .koa
            case "mastra": .mastra
            case "middleman": .middleman
            case "nestjs": .nestjs
            case "nextjs": .nextjs
            case "nitro": .nitro
            case "node": .node
            case "nuxtjs": .nuxtjs
            case "parcel": .parcel
            case "polymer": .polymer
            case "preact": .preact
            case "python": .python
            case "react-router": .reactRouter
            case "redwoodjs": .redwoodjs
            case "remix": .remix
            case "ruby": .ruby
            case "rust": .rust
            case "saber": .saber
            case "sanity": .sanity
            case "sanity-v2": .sanityV2
            case "sapper": .sapper
            case "scully": .scully
            case "services": .services
            case "solidstart": .solidstart
            case "solidstart-1": .solidstart1
            case "stencil": .stencil
            case "storybook": .storybook
            case "svelte": .svelte
            case "sveltekit": .sveltekit
            case "sveltekit-1": .sveltekit1
            case "tanstack-start": .tanstackStart
            case "tanstack-start-lovable": .tanstackStartLovable
            case "umijs": .umijs
            case "vite": .vite
            case "vitepress": .vitepress
            case "vue": .vue
            case "vuepress": .vuepress
            case "xmcp": .xmcp
            case "zola": .zola
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actixWeb: "actix-web"
        case .adonisjs: "adonisjs"
        case .angular: "angular"
        case .ash: "ash"
        case .astro: "astro"
        case .axum: "axum"
        case .blitzjs: "blitzjs"
        case .brunch: "brunch"
        case .bun: "bun"
        case .container: "container"
        case .createReactApp: "create-react-app"
        case .django: "django"
        case .docusaurus: "docusaurus"
        case .docusaurus2: "docusaurus-2"
        case .dojo: "dojo"
        case .eleventy: "eleventy"
        case .elysia: "elysia"
        case .ember: "ember"
        case .eve: "eve"
        case .express: "express"
        case .factoryEve: "factory-eve"
        case .fastapi: "fastapi"
        case .fasthtml: "fasthtml"
        case .fastify: "fastify"
        case .flask: "flask"
        case .gatsby: "gatsby"
        case .go: "go"
        case .gridsome: "gridsome"
        case .h3: "h3"
        case .hexo: "hexo"
        case .hono: "hono"
        case .hugo: "hugo"
        case .hydrogen: "hydrogen"
        case .ionicAngular: "ionic-angular"
        case .ionicReact: "ionic-react"
        case .jekyll: "jekyll"
        case .koa: "koa"
        case .mastra: "mastra"
        case .middleman: "middleman"
        case .nestjs: "nestjs"
        case .nextjs: "nextjs"
        case .nitro: "nitro"
        case .node: "node"
        case .nuxtjs: "nuxtjs"
        case .parcel: "parcel"
        case .polymer: "polymer"
        case .preact: "preact"
        case .python: "python"
        case .reactRouter: "react-router"
        case .redwoodjs: "redwoodjs"
        case .remix: "remix"
        case .ruby: "ruby"
        case .rust: "rust"
        case .saber: "saber"
        case .sanity: "sanity"
        case .sanityV2: "sanity-v2"
        case .sapper: "sapper"
        case .scully: "scully"
        case .services: "services"
        case .solidstart: "solidstart"
        case .solidstart1: "solidstart-1"
        case .stencil: "stencil"
        case .storybook: "storybook"
        case .svelte: "svelte"
        case .sveltekit: "sveltekit"
        case .sveltekit1: "sveltekit-1"
        case .tanstackStart: "tanstack-start"
        case .tanstackStartLovable: "tanstack-start-lovable"
        case .umijs: "umijs"
        case .vite: "vite"
        case .vitepress: "vitepress"
        case .vue: "vue"
        case .vuepress: "vuepress"
        case .xmcp: "xmcp"
        case .zola: "zola"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions.CreateDeployments {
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

extension VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsolidatedGitCommitStatus: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("propagateFailures")
        public var propagateFailures: Bool

        public init(enabled: Bool, propagateFailures: Bool) {
            self.enabled = enabled
            self.propagateFailures = propagateFailures
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions {
    public enum CreateDeployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.Key {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header {
    public enum Key: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case xVercelIpCountry = "x-vercel-ip-country"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var eq: String

        public init(eq: String) {
            self.eq = eq
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var eq: String

        public init(eq: String) {
            self.eq = eq
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["key"] == .string("x-vercel-ip-country") && json["type"] == .string("header") {
                    return .header(try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("host") { return .host(try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .header(let value): try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.coder.json(value)
                case .host(let value): try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let key: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.Key
        public let type: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.TypeValue
        public var value: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.Value

        public init(value: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.Value) {
            self.value = value
            self.key = .xVercelIpCountry
            self.type = .header
        }

        private init(
            key: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.Key,
            type: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.TypeValue,
            value: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header.Value
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.TypeValue
        public var value: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.Value

        public init(value: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.TypeValue,
            value: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.Mitigate.Action {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.Mitigate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blockLegalCwc = "block_legal_cwc"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has {
    public enum HasValue: Hashable, Sendable, JSON.Coded {
        indirect case header(VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Header)
        indirect case host(VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue.Host)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.Mitigate.Action

        public init() {
            self.action = .blockLegalCwc
        }

        private init(action: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["src", "status"]) { return .status(try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Status.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["has", "mitigate"]) { return .has(try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .status(let value): try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Status.coder.json(value)
                case .has(let value): try VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var src: String
        public var status: Double
        public var expiry: Double?

        public init(src: String, status: Double, expiry: Double? = nil) {
            self.src = src
            self.status = status
            self.expiry = expiry
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.InternalRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var has: [VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue]
        public var mitigate: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.Mitigate
        public var src: String?

        public init(
            has: [VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.HasValue],
            mitigate: VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has.Mitigate,
            src: String? = nil
        ) {
            self.has = has
            self.mitigate = mitigate
            self.src = src
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagDefinitionsPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthCheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lint: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MfeConfigPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Typecheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest.JobStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "in-progress": .inProgress
            case "pending": .pending
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .inProgress: "in-progress"
        case .pending: "pending"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "promote": .promote
            case "rollback": .rollback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promote: "promote"
        case .rollback: "rollback"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case inProgress
        case pending
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promote
        case rollback
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.AliasAssigned {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksConclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Plan {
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

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadySubstate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTED": .promoted
            case "ROLLING": .rolling
            case "STAGED": .staged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promoted: "PROMOTED"
        case .rolling: "ROLLING"
        case .staged: "STAGED"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var dest: String?
        public var src: String?

        public init(use: String, dest: String? = nil, src: String? = nil) {
            self.use = use
            self.dest = dest
            self.src = src
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var uid: String
        public var username: String
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?

        public init(email: String, uid: String, username: String, githubLogin: String? = nil, gitlabLogin: String? = nil) {
            self.email = email
            self.uid = uid
            self.username = username
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenClaims: Hashable, Sendable, JSON.Coded {
        public var aud: String
        public var environment: String
        public var iss: String
        public var owner: String
        public var ownerId: String
        public var project: String
        public var projectId: String
        public var scope: String
        public var sub: String
        public var customEnvironmentId: String?
        public var deploymentId: String?
        public var mfeGroupIds: [String]?
        public var plan: String?
        public var projectTier: String?

        public init(
            aud: String,
            environment: String,
            iss: String,
            owner: String,
            ownerId: String,
            project: String,
            projectId: String,
            scope: String,
            sub: String,
            customEnvironmentId: String? = nil,
            deploymentId: String? = nil,
            mfeGroupIds: [String]? = nil,
            plan: String? = nil,
            projectTier: String? = nil
        ) {
            self.aud = aud
            self.environment = environment
            self.iss = iss
            self.owner = owner
            self.ownerId = ownerId
            self.project = project
            self.projectId = projectId
            self.scope = scope
            self.sub = sub
            self.customEnvironmentId = customEnvironmentId
            self.deploymentId = deploymentId
            self.mfeGroupIds = mfeGroupIds
            self.plan = plan
            self.projectTier = projectTier
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.LatestDeployments {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Github {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.V0.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.V0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.V0 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v0
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Entire {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var ref: String
        public var url: String
        @Named("createdAt")
        public var createdAt: Double?

        public init(id: String, name: String, ref: String, url: String, createdAt: Double? = nil) {
            self.id = id
            self.name = name
            self.ref = ref
            self.url = url
            self.createdAt = createdAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") { return .cursorOrigin(try VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts12.V11.Projects.Reply.Create.Link.Entire.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("v0") { return .v0(try VercelContracts12.V11.Projects.Reply.Create.Link.V0.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    return .githubCustomHost(try VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts12.V11.Projects.Reply.Create.Link.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") { return .githubLimited(try VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.Github.coder.json(value)
                case .githubLimited(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.coder.json(value)
                case .githubCustomHost(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.coder.json(value)
                case .gitlab(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.coder.json(value)
                case .bitbucket(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.coder.json(value)
                case .vercel(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.coder.json(value)
                case .v0(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.V0.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts12.V11.Projects.Reply.Create.Link.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Github.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.Github.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Github.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .github
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Github.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.Github.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubLimited
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var host: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.DeployHooks],
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubCustomHost
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.DeployHooks],
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost.TypeValue,
            createdAt: Double?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        @Named("productionBranch")
        public var productionBranch: String
        @Named("projectId")
        public var projectId: String
        @Named("projectName")
        public var projectName: String
        @Named("projectNamespace")
        public var projectNamespace: String
        @Named("projectNameWithNamespace")
        public var projectNameWithNamespace: String
        @Named("projectUrl")
        public var projectUrl: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("projectOwnerId")
        public var projectOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.DeployHooks],
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            createdAt: Double? = nil,
            projectOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.createdAt = createdAt
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .gitlab
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.DeployHooks],
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab.TypeValue,
            createdAt: Double?,
            projectOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.type = type
            self.createdAt = createdAt
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var name: String
        public var owner: String
        @Named("productionBranch")
        public var productionBranch: String
        public var slug: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.TypeValue
        public var uuid: String
        @Named("workspaceUuid")
        public var workspaceUuid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.DeployHooks],
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .bitbucket
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.DeployHooks],
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket.TypeValue,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.type = type
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .vercel
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V0: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.V0.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.V0.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.V0.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .v0
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.V0.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.V0.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var owner: String
        @Named("ownerId")
        public var ownerId: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .cursorOrigin
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin.TypeValue,
            createdAt: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Entire.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var owner: String
        @Named("ownerId")
        public var ownerId: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts12.V11.Projects.Reply.Create.Link.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var path: String?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Entire.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            createdAt: Double? = nil,
            entireCloneUrl: String? = nil,
            path: String? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.createdAt = createdAt
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .entire
        }

        private init(
            deployHooks: [VercelContracts12.V11.Projects.Reply.Create.Link.Entire.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Link.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            createdAt: Double?,
            entireCloneUrl: String?,
            path: String?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.deployHooks = deployHooks
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.createdAt = createdAt
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.Enabled {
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

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.IsDefaultApp {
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

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object {
    public enum IsDefaultApp: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled {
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

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.DoNotInheritDefaultAppManagedRules {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object2.Enabled {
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

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object2 {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) && json["isDefaultApp"] == .bool(true) {
                    return .object(try VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.coder.parse(json: json))
                }
                if json.isObject && json["enabled"] == .bool(true) {
                    return .doNotInheritDefaultAppManagedRules(try VercelContracts12.V11.Projects.Reply.Create.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.parse(json: json))
                }
                if json.isObject && json["enabled"] == .bool(false) { return .object2(try VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.coder.json(value)
                case .doNotInheritDefaultAppManagedRules(let value): try VercelContracts12.V11.Projects.Reply.Create.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.json(value)
                case .object2(let value): try VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("isDefaultApp")
        public let isDefaultApp: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.IsDefaultApp
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?

        public init(groupIds: [String], updatedAt: Double, defaultRoute: String? = nil, freeProjectForLegacyLimits: Bool? = nil) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.enabled = .`true`
            self.isDefaultApp = .`true`
        }

        private init(
            enabled: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.Enabled,
            groupIds: [String],
            isDefaultApp: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object.IsDefaultApp,
            updatedAt: Double,
            defaultRoute: String?,
            freeProjectForLegacyLimits: Bool?
        ) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.isDefaultApp = isDefaultApp
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoNotInheritDefaultAppManagedRules: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("defaultRoute")
        public var defaultRoute: String?
        @Named("doNotInheritDefaultAppManagedRules")
        public var doNotInheritDefaultAppManagedRules: Bool?
        @Named("doNotRouteWithMicrofrontendsRouting")
        public var doNotRouteWithMicrofrontendsRouting: Bool?
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?
        @Named("inheritStandardProtectionAsAll")
        public var inheritStandardProtectionAsAll: Bool?
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?
        @Named("routeObservabilityToThisProject")
        public var routeObservabilityToThisProject: Bool?

        public init(
            groupIds: [String],
            updatedAt: Double,
            defaultRoute: String? = nil,
            doNotInheritDefaultAppManagedRules: Bool? = nil,
            doNotRouteWithMicrofrontendsRouting: Bool? = nil,
            freeProjectForLegacyLimits: Bool? = nil,
            inheritStandardProtectionAsAll: Bool? = nil,
            isDefaultApp: Bool? = nil,
            routeObservabilityToThisProject: Bool? = nil
        ) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.doNotInheritDefaultAppManagedRules = doNotInheritDefaultAppManagedRules
            self.doNotRouteWithMicrofrontendsRouting = doNotRouteWithMicrofrontendsRouting
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
            self.isDefaultApp = isDefaultApp
            self.routeObservabilityToThisProject = routeObservabilityToThisProject
            self.enabled = .`true`
        }

        private init(
            enabled: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled,
            groupIds: [String],
            updatedAt: Double,
            defaultRoute: String?,
            doNotInheritDefaultAppManagedRules: Bool?,
            doNotRouteWithMicrofrontendsRouting: Bool?,
            freeProjectForLegacyLimits: Bool?,
            inheritStandardProtectionAsAll: Bool?,
            isDefaultApp: Bool?,
            routeObservabilityToThisProject: Bool?
        ) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.defaultRoute = defaultRoute
            self.doNotInheritDefaultAppManagedRules = doNotInheritDefaultAppManagedRules
            self.doNotRouteWithMicrofrontendsRouting = doNotRouteWithMicrofrontendsRouting
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.inheritStandardProtectionAsAll = inheritStandardProtectionAsAll
            self.isDefaultApp = isDefaultApp
            self.routeObservabilityToThisProject = routeObservabilityToThisProject
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object2.Enabled
        @Named("groupIds")
        public var groupIds: [JSON]
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("freeProjectForLegacyLimits")
        public var freeProjectForLegacyLimits: Bool?

        public init(groupIds: [JSON], updatedAt: Double, freeProjectForLegacyLimits: Bool? = nil) {
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
            self.enabled = .`false`
        }

        private init(enabled: VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object2.Enabled, groupIds: [JSON], updatedAt: Double, freeProjectForLegacyLimits: Bool?) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.NodeVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "10.x": ._10X
            case "12.x": ._12X
            case "14.x": ._14X
            case "16.x": ._16X
            case "18.x": ._18X
            case "20.x": ._20X
            case "22.x": ._22X
            case "24.x": ._24X
            case "26.x": ._26X
            case "8.10.x": ._810X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10X: "10.x"
        case ._12X: "12.x"
        case ._14X: "14.x"
        case ._16X: "16.x"
        case ._18X: "18.x"
        case ._20X: "20.x"
        case ._22X: "22.x"
        case ._24X: "24.x"
        case ._26X: "26.x"
        case ._810X: "8.10.x"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.OidcTokenConfig.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "team": .team
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .team: "team"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.OidcTokenConfig {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case team
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.OptionsAllowlist {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paths: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Passport.DeploymentType {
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

extension VercelContracts12.V11.Projects.Reply.Create.Passport {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.PasswordProtection.DeploymentType {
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

extension VercelContracts12.V11.Projects.Reply.Create.PasswordProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Agent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyBypassAll {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeySpendAttribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyZdrExemption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayBudgetOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayByokCredentials {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayCredits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayGuardrails {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayInferenceHooks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayPrivateModels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewaySettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayTranscripts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayTranscriptsSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayVirtualModelConfigs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiTranscriptsFromSelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AiTranscriptsFromTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AlertRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Alerts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Analytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKeyAiGateway {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.AuditLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Automation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingAddress {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInformation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoiceEmailRecipient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoiceLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingPurchaseOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingRefund {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingTaxId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Blob {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BlobStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Budget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BuildMachine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BuildMachineDefault {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.BulkRedirects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CacheArtifact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CacheArtifactUsageEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CiInvocations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CiLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CiRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CodeChecks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CodeOwners {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConcurrentBuilds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Connect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectConfigurationLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClientAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClientProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexContact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.CursorOriginInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DataCacheBillingSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DataCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DefaultDeploymentProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Deployment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentBuildLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheckPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheckReRunFromProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPrivate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentProductionGit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPromote {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentProtectionException {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentRollback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DesktopDevice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Domain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainAcceptDelegation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainAuthCodes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainCertificate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainRecord {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Drain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Drive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigSchema {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.EmaSetup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.EndpointVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.FileUpload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.FlagsExplorerSubscription {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.GitCredentialGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.GithubUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.GitRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ImageOptimizationNewPrice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Integration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationProjects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationDeploymentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationPullRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceReplCommand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceSecrets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationSSOSession {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationVercelConfigurationOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.IpBlocking {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Job {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.JobGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsIssuer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsProjectGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsSignature {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.LogDrain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Logs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.LogsPreset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceBillingData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceExperimentationEdgeConfigData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceExperimentationItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceFlexCommit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceInstallationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Messageboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardMessage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardModeration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardReaction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardTask {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Monitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringChart {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationCustomerBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDeploymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainExpire {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainMoved {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainRenewal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainUnverified {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationMonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationPaymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationPreferences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationStatementOfReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationUsageAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Oauth2Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Oauth2Connection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityFunnel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityNotebook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OidcFederationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OnDemandBuild {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OnDemandConcurrency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OpenTelemetryEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OptionsAllowlist {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Organization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationAdmin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.OwnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PageIntegrity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PasswordProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PasswordProtectionInvoiceItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Perimeter {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PerimeterLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PermissionsValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Postgres {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresDatabase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresDatabasePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PreviewDeploymentSuffix {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateCloudAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateLinkEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateNpmUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProductionAliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProductionShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Project {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectCheckRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentExpiration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentHook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentProtectionStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainVerify {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVarsUnownedByIntegration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsOverrideProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsSdkKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFromV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectIntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectMonitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectOIDCToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectRollingRelease {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectRoutes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferOut {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ProTrialOnboarding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.RateLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Redis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.RedisStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.RemoteCaching {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Repository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SamlConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Schedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePayload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePayloadPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SeawallConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Secret {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SecurityConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SecurityPlusConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SensitiveEnvironmentVariablePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Setting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ShareableLinkStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVarConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SkewProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Space {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SpaceRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreIsLocked {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreTokenSetSensitive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.SupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Team {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamAccessRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamFellowMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamGitExclusivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInvite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInviteCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInviteLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamJoin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamMemberMfaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamMicrofrontends {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamOwnMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamOwnMembershipDisconnectSAML {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamTokenInvalidation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Token {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.ToolbarComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TrustedIps {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.TrustedSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.UsageCycle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.User {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.UserConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.UserMfaConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.UserPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.UserSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.V0Chat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.VcrRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAppInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAppInstallationRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAuth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.VpcPeeringConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAnalytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAnalyticsPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAuthn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.Webhook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.WebhookEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions.WorkflowRunData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Agent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayApiKeyBypassAll: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayApiKeySpendAttribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayApiKeyZdrExemption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayBudgetOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayByokCredentials: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayCredits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayGuardrails: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayInferenceHooks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayPrivateModels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewaySettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayTranscripts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayTranscriptsSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiGatewayVirtualModelConfigs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiTranscriptsFromSelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AiTranscriptsFromTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AlertRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Alerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AliasGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AliasProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Analytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ApiKeyAiGateway: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum AuditLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Automation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingAddress: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingInformation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingInvoiceEmailRecipient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingInvoiceLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingPurchaseOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingRefund: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BillingTaxId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Blob: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BlobStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Budget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BuildMachine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BuildMachineDefault: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum BulkRedirects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CacheArtifact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CacheArtifactUsageEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CiInvocations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CiLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CiRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CodeChecks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CodeOwners: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConcurrentBuilds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Connect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnectConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnectConfigurationLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnectLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnexClient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnexClientAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnexClientProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnexContact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnexInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ConnexToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum CursorOriginInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DataCacheBillingSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DataCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DefaultDeploymentProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Deployment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentBuildLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentCheckPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentCheckReRunFromProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentPrivate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentProductionGit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentPromote: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentProtectionException: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentRollback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DeploymentV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DesktopDevice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Domain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainAcceptDelegation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainAuthCodes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainCertificate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainRecord: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum DomainTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Drain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Drive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum EdgeCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum EdgeConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum EdgeConfigItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum EdgeConfigSchema: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum EdgeConfigToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum EmaSetup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum EndpointVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum FileUpload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum FlagsExplorerSubscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum GitCredentialGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum GithubUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum GitRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ImageOptimizationNewPrice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Integration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationConfigurationProjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationConfigurationRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationConfigurationTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationDeploymentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationPullRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationResourceData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationResourceReplCommand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationResourceSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationSSOSession: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IntegrationVercelConfigurationOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum IpBlocking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Job: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum JobGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum KmsIssuer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum KmsProjectGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum KmsSignature: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum LogDrain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Logs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum LogsPreset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MarketplaceBillingData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MarketplaceExperimentationEdgeConfigData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MarketplaceExperimentationItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MarketplaceFlexCommit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MarketplaceInstallationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MarketplaceInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MarketplaceSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Messageboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MessageboardChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MessageboardMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MessageboardModeration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MessageboardReaction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MessageboardTask: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Monitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MonitoringChart: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MonitoringQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum MonitoringSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationCustomerBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDeploymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDomainConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDomainExpire: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDomainMoved: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDomainRenewal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDomainTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationDomainUnverified: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationMonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationPaymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationPreferences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationStatementOfReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum NotificationUsageAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Oauth2Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Oauth2Connection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ObservabilityConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ObservabilityData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ObservabilityFunnel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ObservabilityNotebook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OidcFederationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OnDemandBuild: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OnDemandConcurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OpenTelemetryEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OptionsAllowlist: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Organization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OrganizationAdmin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OrganizationDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OrganizationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OrganizationTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum OwnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PageIntegrity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PasswordProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PasswordProtectionInvoiceItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Perimeter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PerimeterLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PermissionsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Postgres: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PostgresDatabase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PostgresDatabasePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PostgresStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PreviewDeploymentSuffix: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PrivateCloudAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PrivateLinkEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum PrivateNpmUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProductionAliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProductionShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Project: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectAccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectAnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectAnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectCheckRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectDeploymentExpiration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectDeploymentHook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectDeploymentProtectionStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectDomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectDomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectDomainVerify: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectEnvVarsUnownedByIntegration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectFlags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectFlagsOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectFlagsOverrideProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectFlagsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectFlagsSdkKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectFromV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectIntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectMonitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectOIDCToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectRollingRelease: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectRoutes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectSupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectSupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectTransferOut: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectTransferRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProjectUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ProTrialOnboarding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum RateLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Redis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum RedisStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum RemoteCaching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Repository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SamlConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Schedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SchedulePayload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SchedulePayloadPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SchedulePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SeawallConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Secret: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SecurityConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SecurityPlusConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SensitiveEnvironmentVariablePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ShareableLinkStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SharedEnvVarConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SharedEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SharedEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SkewProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SpaceRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum StoreIsLocked: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum StoreTokenSetSensitive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum StoreTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum SupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Team: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamAccessRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamFellowMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamGitExclusivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamInvite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamInviteCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamInviteLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamMemberMfaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamMicrofrontends: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamOwnMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamOwnMembershipDisconnectSAML: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TeamTokenInvalidation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Token: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum ToolbarComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum TrustedSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum UsageCycle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum User: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum UserConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum UserMfaConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum UserPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum UserSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum V0Chat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum VcrRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum VercelAppInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum VercelAppInstallationRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum VercelAuth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum VercelRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum VpcPeeringConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum WebAnalytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum WebAnalyticsPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum WebAuthn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum Webhook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum WebhookEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Permissions {
    public enum WorkflowRunData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.IntegrationAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.IntegrationAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAutomationBypass = "integration-automation-bypass"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AppAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AppAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appAutomationBypass = "app-automation-bypass"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automationBypass = "automation-bypass"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("integration-automation-bypass") {
                    return .integrationAutomationBypass(try VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.IntegrationAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("app-automation-bypass") {
                    return .appAutomationBypass(try VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AppAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("automation-bypass") {
                    return .automationBypass(try VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AutomationBypass.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationAutomationBypass(let value): try VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.IntegrationAutomationBypass.coder.json(value)
                case .appAutomationBypass(let value): try VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AppAutomationBypass.coder.json(value)
                case .automationBypass(let value): try VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AutomationBypass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        @Named("integrationId")
        public var integrationId: String
        public let scope: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.IntegrationAutomationBypass.Scope

        public init(configurationId: String, createdAt: Double, createdBy: String, integrationId: String) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = .integrationAutomationBypass
        }

        private init(
            configurationId: String,
            createdAt: Double,
            createdBy: String,
            integrationId: String,
            scope: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.IntegrationAutomationBypass.Scope
        ) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = scope
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AppAutomationBypass.Scope

        public init(appId: String, createdAt: Double, createdBy: String) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .appAutomationBypass
        }

        private init(appId: String, createdAt: Double, createdBy: String, scope: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AppAutomationBypass.Scope) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AutomationBypass.Scope
        @Named("isEnvVar")
        public var isEnvVar: Bool?
        public var note: String?

        public init(createdAt: Double, createdBy: String, isEnvVar: Bool? = nil, note: String? = nil) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.isEnvVar = isEnvVar
            self.note = note
            self.scope = .automationBypass
        }

        private init(createdAt: Double, createdBy: String, scope: VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AutomationBypass.Scope, isEnvVar: Bool?, note: String?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.isEnvVar = isEnvVar
            self.note = note
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ProtectionConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxUrls: Hashable, Sendable, JSON.Coded {
        @Named("inheritDeploymentProtection")
        public var inheritDeploymentProtection: Bool?

        public init(inheritDeploymentProtection: Bool? = nil) {
            self.inheritDeploymentProtection = inheritDeploymentProtection
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachine.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arm64": .arm64
            case "x86_64": .x8664
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arm64: "arm64"
        case .x8664: "x86_64"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "basic-floor": .basicFloor
            case "build-timeout-failure": .buildTimeoutFailure
            case "enospc-failure": .enospcFailure
            case "enterprise-floor": .enterpriseFloor
            case "high-peak-disk": .highPeakDisk
            case "high-peak-memory": .highPeakMemory
            case "long-build-duration": .longBuildDuration
            case "low-utilization": .lowUtilization
            case "oom-failure": .oomFailure
            case "short-build-duration": .shortBuildDuration
            case "sustained-high-cpu": .sustainedHighCpu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicFloor: "basic-floor"
        case .buildTimeoutFailure: "build-timeout-failure"
        case .enospcFailure: "enospc-failure"
        case .enterpriseFloor: "enterprise-floor"
        case .highPeakDisk: "high-peak-disk"
        case .highPeakMemory: "high-peak-memory"
        case .longBuildDuration: "long-build-duration"
        case .lowUtilization: "low-utilization"
        case .oomFailure: "oom-failure"
        case .shortBuildDuration: "short-build-duration"
        case .sustainedHighCpu: "sustained-high-cpu"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "downgrade": .downgrade
            case "upgrade": .upgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .downgrade: "downgrade"
        case .upgrade: "upgrade"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case upgrade
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineSelection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elastic": .elastic
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elastic: "elastic"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildQueue.Configuration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP_NAMESPACE_QUEUE": .skipNamespaceQueue
            case "WAIT_FOR_NAMESPACE_QUEUE": .waitForNamespaceQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skipNamespaceQueue: "SKIP_NAMESPACE_QUEUE"
        case .waitForNamespaceQueue: "WAIT_FOR_NAMESPACE_QUEUE"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Standard.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Standard {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Enhanced.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Enhanced {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enhanced
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2 {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _14Cpu28Gb = "14cpu-28gb"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Turbo.Label {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Turbo {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turbo
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["label"] == .string("standard") {
                    return .standard(try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Standard.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("enhanced") {
                    return .enhanced(try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Enhanced.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("14cpu-28gb") {
                    return ._14Cpu28Gb(try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("turbo") {
                    return .turbo(try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Turbo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standard(let value): try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Standard.coder.json(value)
                case .enhanced(let value): try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Enhanced.coder.json(value)
                case ._14Cpu28Gb(let value): try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.json(value)
                case .turbo(let value): try VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Turbo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standard: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Standard.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .standard
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Standard.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enhanced: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Enhanced.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .enhanced
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Enhanced.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _14Cpu28Gb2: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = ._14Cpu28Gb
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turbo: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Turbo.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .turbo
        }

        private init(cores: Double, label: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Turbo.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.FunctionDefaultMemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "performance": .performance
            case "performance_xl": .performanceXl
            case "standard": .standard
            case "standard_legacy": .standardLegacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .performance: "performance"
        case .performanceXl: "performance_xl"
        case .standard: "standard"
        case .standardLegacy: "standard_legacy"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineType {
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

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    public enum BuildMachineElasticReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicFloor
        case buildTimeoutFailure
        case enospcFailure
        case enterpriseFloor
        case highPeakDisk
        case highPeakMemory
        case longBuildDuration
        case lowUtilization
        case oomFailure
        case shortBuildDuration
        case sustainedHighCpu
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        @Named("algorithmVersion")
        public var algorithmVersion: String
        public var at: Double
        public var direction: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticTransition.Direction

        public init(algorithmVersion: String, at: Double, direction: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticTransition.Direction) {
            self.algorithmVersion = algorithmVersion
            self.at = at
            self.direction = direction
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    public enum ElasticBuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case standard(VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Standard)
        indirect case enhanced(VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Enhanced)
        indirect case _14Cpu28Gb(VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2)
        indirect case turbo(VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine.Turbo)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.ResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.coder.json(value)
                case .integration(let value): try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.AppValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.TypeValue

        public init(app: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.AppValue,
            type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.IntegrationValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.TypeValue

        public init(integration: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.IntegrationValue,
            type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User {
    public enum Via: Hashable, Sendable, JSON.Coded {
        indirect case app(VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.App)
        indirect case integration(VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via.Integration)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("clientId")
        public var clientId: String?

        public init(id: String, clientId: String? = nil) {
            self.id = id
            self.clientId = clientId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationValue: Hashable, Sendable, JSON.Coded {
        @Named("configurationId")
        public var configurationId: String
        @Named("integrationId")
        public var integrationId: String

        public init(configurationId: String, integrationId: String) {
            self.configurationId = configurationId
            self.integrationId = integrationId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") {
                    return .project(try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("system") { return .system(try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.System.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.coder.json(value)
                case .project(let value): try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.coder.json(value)
                case .app(let value): try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.coder.json(value)
                case .integration(let value): try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.coder.json(value)
                case .system(let value): try VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal {
    @Coded(keys: .snake)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.TypeValue
        public var user: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.UserValue
        public var via: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via?

        public init(
            user: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.UserValue,
            via: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via? = nil
        ) {
            self.user = user
            self.via = via
            self.type = .user
        }

        private init(
            type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.TypeValue,
            user: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.UserValue,
            via: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User.Via?
        ) {
            self.type = type
            self.user = user
            self.via = via
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var project: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.ProjectValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.TypeValue

        public init(project: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.ProjectValue) {
            self.project = project
            self.type = .project
        }

        private init(
            project: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.ProjectValue,
            type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project.TypeValue
        ) {
            self.project = project
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.AppValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.TypeValue

        public init(app: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.AppValue,
            type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.IntegrationValue
        public let type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.TypeValue

        public init(integration: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.IntegrationValue,
            type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.System.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollbackDescription {
    public enum Principal: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.User)
        indirect case project(VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Project)
        indirect case app(VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.App)
        indirect case integration(VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.Integration)
        indirect case system(VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal.System)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.RollingRelease {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stages: Hashable, Sendable, JSON.Coded {
        @Named("targetPercentage")
        public var targetPercentage: Double
        public var duration: Double?
        @Named("linearShift")
        public var linearShift: Bool?
        @Named("requireApproval")
        public var requireApproval: Bool?

        public init(targetPercentage: Double, duration: Double? = nil, linearShift: Bool? = nil, requireApproval: Bool? = nil) {
            self.targetPercentage = targetPercentage
            self.duration = duration
            self.linearShift = linearShift
            self.requireApproval = requireApproval
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Sandbox.FailoverRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arn1": .arn1
            case "bom1": .bom1
            case "cdg1": .cdg1
            case "cle1": .cle1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "fra1": .fra1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "hnd1": .hnd1
            case "iad1": .iad1
            case "icn1": .icn1
            case "kix1": .kix1
            case "lhr1": .lhr1
            case "pdx1": .pdx1
            case "sfo1": .sfo1
            case "sin1": .sin1
            case "syd1": .syd1
            case "yul1": .yul1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arn1: "arn1"
        case .bom1: "bom1"
        case .cdg1: "cdg1"
        case .cle1: "cle1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .fra1: "fra1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .hnd1: "hnd1"
        case .iad1: "iad1"
        case .icn1: "icn1"
        case .kix1: "kix1"
        case .lhr1: "lhr1"
        case .pdx1: "pdx1"
        case .sfo1: "sfo1"
        case .sin1: "sin1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Sandbox.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arn1": .arn1
            case "bom1": .bom1
            case "cdg1": .cdg1
            case "cle1": .cle1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "fra1": .fra1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "hnd1": .hnd1
            case "iad1": .iad1
            case "icn1": .icn1
            case "kix1": .kix1
            case "lhr1": .lhr1
            case "pdx1": .pdx1
            case "sfo1": .sfo1
            case "sin1": .sin1
            case "syd1": .syd1
            case "yul1": .yul1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arn1: "arn1"
        case .bom1: "bom1"
        case .cdg1: "cdg1"
        case .cle1: "cle1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .fra1: "fra1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .hnd1: "hnd1"
        case .iad1: "iad1"
        case .icn1: "icn1"
        case .kix1: "kix1"
        case .lhr1: "lhr1"
        case .pdx1: "pdx1"
        case .sfo1: "sfo1"
        case .sin1: "sin1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Sandbox {
    public enum FailoverRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arn1
        case bom1
        case cdg1
        case cle1
        case cpt1
        case dub1
        case fra1
        case gru1
        case hkg1
        case hnd1
        case iad1
        case icn1
        case kix1
        case lhr1
        case pdx1
        case sfo1
        case sin1
        case syd1
        case yul1
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Sandbox {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arn1
        case bom1
        case cdg1
        case cle1
        case cpt1
        case dub1
        case fra1
        case gru1
        case hkg1
        case hnd1
        case iad1
        case icn1
        case kix1
        case lhr1
        case pdx1
        case sfo1
        case sin1
        case syd1
        case yul1
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.AiBots.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.BotFilter.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.BotFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.Owasp.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.TrafficSources.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.VercelRuleset.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.AiBots.Action?

        public init(active: Bool, action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.AiBots.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotFilter: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.BotFilter.Action?

        public init(active: Bool, action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.BotFilter.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.Owasp.Action?

        public init(active: Bool, action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.Owasp.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.TrafficSources.Action?

        public init(active: Bool, action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.TrafficSources.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.VercelRuleset.Action?

        public init(active: Bool, action: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.VercelRuleset.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "bypass": .bypass
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            case "redirect": .redirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .bypass: "bypass"
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .redirect: "redirect"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.LogHeaders {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "challenge": .challenge
            case "deny": .deny
            case "log": .log
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .challenge: "challenge"
        case .deny: "deny"
        case .log: "log"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit.Algo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_window": .fixedWindow
            case "token_bucket": .tokenBucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedWindow: "fixed_window"
        case .tokenBucket: "token_bucket"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit.Action?

        public init(
            algo: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var permanent: Bool

        public init(location: String, permanent: Bool) {
            self.location = location
            self.permanent = permanent
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotIdRoutes: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var path: String

        public init(method: String, path: String) {
            self.method = method
            self.path = path
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.AiBots
        public var botFilter: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.BotFilter
        public var owasp: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.Owasp
        public var trafficSources: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.TrafficSources
        public var vercelRuleset: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.VercelRuleset

        public init(
            aiBots: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.AiBots,
            botFilter: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.BotFilter,
            owasp: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.Owasp,
            trafficSources: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.TrafficSources,
            vercelRuleset: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules.VercelRuleset
        ) {
            self.aiBots = aiBots
            self.botFilter = botFilter
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rulesets: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit?
        public var redirect: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.Redirect?

        public init(
            action: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.LogHeaders? = nil,
            rateLimit: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.RateLimit? = nil,
            redirect: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets.Redirect? = nil
        ) {
            self.action = action
            self.actionDuration = actionDuration
            self.bypassSystem = bypassSystem
            self.logHeaders = logHeaders
            self.rateLimit = rateLimit
            self.redirect = redirect
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Services.Framework {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "actix-web": .actixWeb
            case "adonisjs": .adonisjs
            case "angular": .angular
            case "ash": .ash
            case "astro": .astro
            case "axum": .axum
            case "blitzjs": .blitzjs
            case "brunch": .brunch
            case "bun": .bun
            case "container": .container
            case "create-react-app": .createReactApp
            case "django": .django
            case "docusaurus": .docusaurus
            case "docusaurus-2": .docusaurus2
            case "dojo": .dojo
            case "eleventy": .eleventy
            case "elysia": .elysia
            case "ember": .ember
            case "eve": .eve
            case "express": .express
            case "factory-eve": .factoryEve
            case "fastapi": .fastapi
            case "fasthtml": .fasthtml
            case "fastify": .fastify
            case "flask": .flask
            case "gatsby": .gatsby
            case "go": .go
            case "gridsome": .gridsome
            case "h3": .h3
            case "hexo": .hexo
            case "hono": .hono
            case "hugo": .hugo
            case "hydrogen": .hydrogen
            case "ionic-angular": .ionicAngular
            case "ionic-react": .ionicReact
            case "jekyll": .jekyll
            case "koa": .koa
            case "mastra": .mastra
            case "middleman": .middleman
            case "nestjs": .nestjs
            case "nextjs": .nextjs
            case "nitro": .nitro
            case "node": .node
            case "nuxtjs": .nuxtjs
            case "parcel": .parcel
            case "polymer": .polymer
            case "preact": .preact
            case "python": .python
            case "react-router": .reactRouter
            case "redwoodjs": .redwoodjs
            case "remix": .remix
            case "ruby": .ruby
            case "rust": .rust
            case "saber": .saber
            case "sanity": .sanity
            case "sanity-v2": .sanityV2
            case "sapper": .sapper
            case "scully": .scully
            case "services": .services
            case "solidstart": .solidstart
            case "solidstart-1": .solidstart1
            case "stencil": .stencil
            case "storybook": .storybook
            case "svelte": .svelte
            case "sveltekit": .sveltekit
            case "sveltekit-1": .sveltekit1
            case "tanstack-start": .tanstackStart
            case "tanstack-start-lovable": .tanstackStartLovable
            case "umijs": .umijs
            case "vite": .vite
            case "vitepress": .vitepress
            case "vue": .vue
            case "vuepress": .vuepress
            case "xmcp": .xmcp
            case "zola": .zola
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actixWeb: "actix-web"
        case .adonisjs: "adonisjs"
        case .angular: "angular"
        case .ash: "ash"
        case .astro: "astro"
        case .axum: "axum"
        case .blitzjs: "blitzjs"
        case .brunch: "brunch"
        case .bun: "bun"
        case .container: "container"
        case .createReactApp: "create-react-app"
        case .django: "django"
        case .docusaurus: "docusaurus"
        case .docusaurus2: "docusaurus-2"
        case .dojo: "dojo"
        case .eleventy: "eleventy"
        case .elysia: "elysia"
        case .ember: "ember"
        case .eve: "eve"
        case .express: "express"
        case .factoryEve: "factory-eve"
        case .fastapi: "fastapi"
        case .fasthtml: "fasthtml"
        case .fastify: "fastify"
        case .flask: "flask"
        case .gatsby: "gatsby"
        case .go: "go"
        case .gridsome: "gridsome"
        case .h3: "h3"
        case .hexo: "hexo"
        case .hono: "hono"
        case .hugo: "hugo"
        case .hydrogen: "hydrogen"
        case .ionicAngular: "ionic-angular"
        case .ionicReact: "ionic-react"
        case .jekyll: "jekyll"
        case .koa: "koa"
        case .mastra: "mastra"
        case .middleman: "middleman"
        case .nestjs: "nestjs"
        case .nextjs: "nextjs"
        case .nitro: "nitro"
        case .node: "node"
        case .nuxtjs: "nuxtjs"
        case .parcel: "parcel"
        case .polymer: "polymer"
        case .preact: "preact"
        case .python: "python"
        case .reactRouter: "react-router"
        case .redwoodjs: "redwoodjs"
        case .remix: "remix"
        case .ruby: "ruby"
        case .rust: "rust"
        case .saber: "saber"
        case .sanity: "sanity"
        case .sanityV2: "sanity-v2"
        case .sapper: "sapper"
        case .scully: "scully"
        case .services: "services"
        case .solidstart: "solidstart"
        case .solidstart1: "solidstart-1"
        case .stencil: "stencil"
        case .storybook: "storybook"
        case .svelte: "svelte"
        case .sveltekit: "sveltekit"
        case .sveltekit1: "sveltekit-1"
        case .tanstackStart: "tanstack-start"
        case .tanstackStartLovable: "tanstack-start-lovable"
        case .umijs: "umijs"
        case .vite: "vite"
        case .vitepress: "vitepress"
        case .vue: "vue"
        case .vuepress: "vuepress"
        case .xmcp: "xmcp"
        case .zola: "zola"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Services.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cron": .cron
            case "job": .job
            case "web": .web
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cron: "cron"
        case .job: "job"
        case .web: "web"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Services {
    public enum Framework: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actixWeb
        case adonisjs
        case angular
        case ash
        case astro
        case axum
        case blitzjs
        case brunch
        case bun
        case container
        case createReactApp
        case django
        case docusaurus
        case docusaurus2
        case dojo
        case eleventy
        case elysia
        case ember
        case eve
        case express
        case factoryEve
        case fastapi
        case fasthtml
        case fastify
        case flask
        case gatsby
        case go
        case gridsome
        case h3
        case hexo
        case hono
        case hugo
        case hydrogen
        case ionicAngular
        case ionicReact
        case jekyll
        case koa
        case mastra
        case middleman
        case nestjs
        case nextjs
        case nitro
        case node
        case nuxtjs
        case parcel
        case polymer
        case preact
        case python
        case reactRouter
        case redwoodjs
        case remix
        case ruby
        case rust
        case saber
        case sanity
        case sanityV2
        case sapper
        case scully
        case services
        case solidstart
        case solidstart1
        case stencil
        case storybook
        case svelte
        case sveltekit
        case sveltekit1
        case tanstackStart
        case tanstackStartLovable
        case umijs
        case vite
        case vitepress
        case vue
        case vuepress
        case xmcp
        case zola
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Services {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cron
        case job
        case web
        case worker
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom {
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

extension VercelContracts12.V11.Projects.Reply.Create.SsoProtection.Cve55182MigrationAppliedFrom {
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

extension VercelContracts12.V11.Projects.Reply.Create.SsoProtection.DeploymentType {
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

extension VercelContracts12.V11.Projects.Reply.Create.SsoProtection {
    public enum April2026SecurityIncidentMigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.SsoProtection {
    public enum Cve55182MigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.SsoProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.AliasAssigned {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.BranchMatcher.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "endsWith": .endsWith
            case "equals": .equals
            case "startsWith": .startsWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endsWith: "endsWith"
        case .equals: "equals"
        case .startsWith: "startsWith"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksConclusion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "registered": .registered
            case "running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .registered: "registered"
        case .running: "running"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.Plan {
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

extension VercelContracts12.V11.Projects.Reply.Create.Targets.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "ERROR": .error
            case "INITIALIZING": .initializing
            case "QUEUED": .queued
            case "READY": .ready
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "BLOCKED"
        case .building: "BUILDING"
        case .canceled: "CANCELED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.ReadySubstate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMOTED": .promoted
            case "ROLLING": .rolling
            case "STAGED": .staged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promoted: "PROMOTED"
        case .rolling: "ROLLING"
        case .staged: "STAGED"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts12.V11.Projects.Reply.Create.Targets.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts12.V11.Projects.Reply.Create.Targets.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builds: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var dest: String?
        public var src: String?

        public init(use: String, dest: String? = nil, src: String? = nil) {
            self.use = use
            self.dest = dest
            self.src = src
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var uid: String
        public var username: String
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?

        public init(email: String, uid: String, username: String, githubLogin: String? = nil, gitlabLogin: String? = nil) {
            self.email = email
            self.uid = uid
            self.username = username
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenClaims: Hashable, Sendable, JSON.Coded {
        public var aud: String
        public var environment: String
        public var iss: String
        public var owner: String
        public var ownerId: String
        public var project: String
        public var projectId: String
        public var scope: String
        public var sub: String
        public var customEnvironmentId: String?
        public var deploymentId: String?
        public var mfeGroupIds: [String]?
        public var plan: String?
        public var projectTier: String?

        public init(
            aud: String,
            environment: String,
            iss: String,
            owner: String,
            ownerId: String,
            project: String,
            projectId: String,
            scope: String,
            sub: String,
            customEnvironmentId: String? = nil,
            deploymentId: String? = nil,
            mfeGroupIds: [String]? = nil,
            plan: String? = nil,
            projectTier: String? = nil
        ) {
            self.aud = aud
            self.environment = environment
            self.iss = iss
            self.owner = owner
            self.ownerId = ownerId
            self.project = project
            self.projectId = projectId
            self.scope = scope
            self.sub = sub
            self.customEnvironmentId = customEnvironmentId
            self.deploymentId = deploymentId
            self.mfeGroupIds = mfeGroupIds
            self.plan = plan
            self.projectTier = projectTier
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Targets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "critical": .critical
            case "priority": .priority
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "critical"
        case .priority: "priority"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external": .external
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .external: "external"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules.Env {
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

extension VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case `internal`
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingRules: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var destination: VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules.Destination?
        public var env: VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(
            rate: Double,
            destination: VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules.Destination? = nil,
            env: VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules.Env? = nil,
            requestPath: String? = nil
        ) {
            self.rate = rate
            self.destination = destination
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "production": .production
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
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.ProtectionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "additional": .additional
            case "exclusive": .exclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .additional: "additional"
        case .exclusive: "exclusive"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressesValue: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses {
    public enum ProtectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case additional
        case exclusive
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Object.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "all_except_custom_domains": .allExceptCustomDomains
            case "preview": .preview
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "production": .production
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
        case .production: "production"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Object {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["addresses", "deploymentType", "protectionMode"]) {
                    return .addresses(try VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["deploymentType"]) { return .object(try VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addresses(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.coder.json(value)
                case .object(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var addresses: [VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.AddressesValue]
        @Named("deploymentType")
        public var deploymentType: VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.DeploymentType
        @Named("protectionMode")
        public var protectionMode: VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.ProtectionMode

        public init(
            addresses: [VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.AddressesValue],
            deploymentType: VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.DeploymentType,
            protectionMode: VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses.ProtectionMode
        ) {
            self.addresses = addresses
            self.deploymentType = deploymentType
            self.protectionMode = protectionMode
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Object.DeploymentType

        public init(deploymentType: VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Object.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom)
        indirect case allCustom2(VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]
        public var preset: String?

        public init(slugs: [String], preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom)
        indirect case allCustom2(VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom)
        indirect case allCustom2(VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var from: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From
        public var to: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To

        public init(
            from: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.From,
            to: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow.To
        ) {
            self.from = from
            self.to = to
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("customAllow")
        public var customAllow: [VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow]?
        public var label: String?

        public init(customAllow: [VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects.CustomAllow]? = nil, label: String? = nil) {
            self.customAllow = customAllow
            self.label = label
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create.UsageStatus.Kind {
    public var description: String { rawValue }
}

extension VercelContracts12.V11.Projects.Reply.Create.UsageStatus {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flat
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alias: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var environment: VercelContracts12.V11.Projects.Reply.Create.Alias.Environment
        public var target: VercelContracts12.V11.Projects.Reply.Create.Alias.Target
        @Named("configuredBy")
        public var configuredBy: VercelContracts12.V11.Projects.Reply.Create.Alias.ConfiguredBy?
        @Named("configuredChangedAt")
        public var configuredChangedAt: Double?
        @Named("createdAt")
        public var createdAt: Double?
        public var deployment: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?

        @inline(never)
        public init(
            domain: String,
            environment: VercelContracts12.V11.Projects.Reply.Create.Alias.Environment,
            target: VercelContracts12.V11.Projects.Reply.Create.Alias.Target,
            configuredBy: VercelContracts12.V11.Projects.Reply.Create.Alias.ConfiguredBy? = nil,
            configuredChangedAt: Double? = nil,
            createdAt: Double? = nil,
            deployment: VercelContracts12.V11.Projects.Reply.Create.Alias.Deployment? = nil,
            gitBranch: String? = nil,
            redirect: String? = nil,
            redirectStatusCode: Double? = nil
        ) {
            self.domain = domain
            self.environment = environment
            self.target = target
            self.configuredBy = configuredBy
            self.configuredChangedAt = configuredChangedAt
            self.createdAt = createdAt
            self.deployment = deployment
            self.gitBranch = gitBranch
            self.redirect = redirect
            self.redirectStatusCode = redirectStatusCode
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Analytics: Hashable, Sendable, JSON.Coded {
        @Named("disabledAt")
        public var disabledAt: Double
        @Named("enabledAt")
        public var enabledAt: Double
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("paidAt")
        public var paidAt: Double?
        @Named("sampleRatePercent")
        public var sampleRatePercent: Double?
        @Named("spendLimitInDollars")
        public var spendLimitInDollars: Double?

        public init(disabledAt: Double, enabledAt: Double, id: String, canceledAt: Double? = nil, paidAt: Double? = nil, sampleRatePercent: Double? = nil, spendLimitInDollars: Double? = nil) {
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.id = id
            self.canceledAt = canceledAt
            self.paidAt = paidAt
            self.sampleRatePercent = sampleRatePercent
            self.spendLimitInDollars = spendLimitInDollars
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blobs: Hashable, Sendable, JSON.Coded {
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?

        public init(isDefaultApp: Bool? = nil) {
            self.isDefaultApp = isDefaultApp
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("buildsEnabled")
        public var buildsEnabled: Bool
        @Named("connectConfigurationId")
        public var connectConfigurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("envId")
        public var envId: VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId
        public var passive: Bool
        @Named("updatedAt")
        public var updatedAt: Double
        public var aws: VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.Aws?
        public var dc: String?

        public init(
            buildsEnabled: Bool,
            connectConfigurationId: String,
            createdAt: Double,
            envId: VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.EnvId,
            passive: Bool,
            updatedAt: Double,
            aws: VercelContracts12.V11.Projects.Reply.Create.ConnectConfigurations.Aws? = nil,
            dc: String? = nil
        ) {
            self.buildsEnabled = buildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.createdAt = createdAt
            self.envId = envId
            self.passive = passive
            self.updatedAt = updatedAt
            self.aws = aws
            self.dc = dc
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum Creator: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts12.V11.Projects.Reply.Create.Creator.User)
        indirect case project(VercelContracts12.V11.Projects.Reply.Create.Creator.Project)
        indirect case app(VercelContracts12.V11.Projects.Reply.Create.Creator.App)
        indirect case integration(VercelContracts12.V11.Projects.Reply.Create.Creator.Integration)
        indirect case system(VercelContracts12.V11.Projects.Reply.Create.Creator.System)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake)
    public struct Crons: Hashable, Sendable, JSON.Coded {
        public var definitions: [VercelContracts12.V11.Projects.Reply.Create.Crons.Definitions]
        @Named("enabledAt")
        public var enabledAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("disabledAt")
        public var disabledAt: Double?

        public init(definitions: [VercelContracts12.V11.Projects.Reply.Create.Crons.Definitions], enabledAt: Double, updatedAt: Double, deploymentId: String? = nil, disabledAt: Double? = nil) {
            self.definitions = definitions
            self.enabledAt = enabledAt
            self.updatedAt = updatedAt
            self.deploymentId = deploymentId
            self.disabledAt = disabledAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironments: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts12.V11.Projects.Reply.Create.CustomEnvironments.Domains]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.slug = slug
            self.type = type
            self.updatedAt = updatedAt
            self.branchMatcher = branchMatcher
            self.currentDeploymentAliases = currentDeploymentAliases
            self.description = description
            self.domains = domains
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCache: Hashable, Sendable, JSON.Coded {
        @Named("userDisabled")
        public var userDisabled: Bool
        @Named("storageSizeBytes")
        public var storageSizeBytes: Double?
        public var unlimited: Bool?

        public init(userDisabled: Bool, storageSizeBytes: Double? = nil, unlimited: Bool? = nil) {
            self.userDisabled = userDisabled
            self.storageSizeBytes = storageSizeBytes
            self.unlimited = unlimited
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]
        @Named("buildMachine")
        public var buildMachine: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachine?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticTransition?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildQueue?
        @Named("elasticBuildMachine")
        public var elasticBuildMachine: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        public var fluid: Bool?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.FunctionDefaultMemoryType?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineType?

        public init(
            functionDefaultRegions: [String],
            buildMachine: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachine? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineElasticTransition? = nil,
            buildMachineSelection: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineSelection? = nil,
            buildQueue: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildQueue? = nil,
            elasticBuildMachine: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.ElasticBuildMachine? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            fluid: Bool? = nil,
            functionDefaultMemoryType: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.FunctionDefaultMemoryType? = nil,
            functionDefaultTimeout: Double? = nil,
            functionZeroConfigFailover: Bool? = nil,
            isNsnbDisabled: Bool? = nil,
            buildMachineType: VercelContracts12.V11.Projects.Reply.Create.DefaultResourceConfig.BuildMachineType? = nil
        ) {
            self.functionDefaultRegions = functionDefaultRegions
            self.buildMachine = buildMachine
            self.buildMachineElasticLastUpdated = buildMachineElasticLastUpdated
            self.buildMachineElasticReason = buildMachineElasticReason
            self.buildMachineElasticTransition = buildMachineElasticTransition
            self.buildMachineSelection = buildMachineSelection
            self.buildQueue = buildQueue
            self.elasticBuildMachine = elasticBuildMachine
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.enableFunctionsBeta = enableFunctionsBeta
            self.fluid = fluid
            self.functionDefaultMemoryType = functionDefaultMemoryType
            self.functionDefaultTimeout = functionDefaultTimeout
            self.functionZeroConfigFailover = functionZeroConfigFailover
            self.isNsnbDisabled = isNsnbDisabled
            self.buildMachineType = buildMachineType
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentExpiration: Hashable, Sendable, JSON.Coded {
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

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deploymentSources")
        public var deploymentSources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources]?
        @Named("gitSources")
        public var gitSources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources]?

        public init(
            deploymentSources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.DeploymentSources]? = nil,
            gitSources: [VercelContracts12.V11.Projects.Reply.Create.DeploymentPolicy.GitSources]? = nil
        ) {
            self.deploymentSources = deploymentSources
            self.gitSources = gitSources
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake)
    public struct DismissedToasts: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Action
        @Named("dismissedAt")
        public var dismissedAt: Double
        public var key: String
        public var value: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value?

        public init(
            action: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Action,
            dismissedAt: Double,
            key: String,
            value: VercelContracts12.V11.Projects.Reply.Create.DismissedToasts.Value? = nil
        ) {
            self.action = action
            self.dismissedAt = dismissedAt
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Env: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts12.V11.Projects.Reply.Create.Env.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("createdBy")
        public var createdBy: String?
        @Named("customEnvironmentIds")
        public var customEnvironmentIds: [String]?
        public var decrypted: Bool?
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("gitBranch")
        public var gitBranch: String?
        public var id: String?
        @Named("internalContentHint")
        public var internalContentHint: VercelContracts12.V11.Projects.Reply.Create.Env.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts12.V11.Projects.Reply.Create.Env.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts12.V11.Projects.Reply.Create.Env.Visibility?
        @Named("vsmValue")
        public var vsmValue: String?

        public init(
            key: String,
            type: VercelContracts12.V11.Projects.Reply.Create.Env.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts12.V11.Projects.Reply.Create.Env.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts12.V11.Projects.Reply.Create.Env.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts12.V11.Projects.Reply.Create.Env.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts12.V11.Projects.Reply.Create.Env.Visibility? = nil,
            vsmValue: String? = nil
        ) {
            self.key = key
            self.type = type
            self.value = value
            self.comment = comment
            self.configurationId = configurationId
            self.contentHint = contentHint
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.customEnvironmentIds = customEnvironmentIds
            self.decrypted = decrypted
            self.edgeConfigId = edgeConfigId
            self.edgeConfigTokenId = edgeConfigTokenId
            self.gitBranch = gitBranch
            self.id = id
            self.internalContentHint = internalContentHint
            self.legacyValue = legacyValue
            self.sunsetSecretId = sunsetSecretId
            self.target = target
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.visibility = visibility
            self.vsmValue = vsmValue
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum Expiration: Hashable, Sendable, JSON.Coded {
        indirect case expiresAt(VercelContracts12.V11.Projects.Reply.Create.Expiration.ExpiresAt)
        indirect case lockedAt(VercelContracts12.V11.Projects.Reply.Create.Expiration.LockedAt)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        @Named("webAnalytics")
        public var webAnalytics: Bool?

        public init(webAnalytics: Bool? = nil) {
            self.webAnalytics = webAnalytics
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum Framework: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actixWeb
        case adonisjs
        case angular
        case ash
        case astro
        case axum
        case blitzjs
        case brunch
        case bun
        case container
        case createReactApp
        case django
        case docusaurus
        case docusaurus2
        case dojo
        case eleventy
        case elysia
        case ember
        case eve
        case express
        case factoryEve
        case fastapi
        case fasthtml
        case fastify
        case flask
        case gatsby
        case go
        case gridsome
        case h3
        case hexo
        case hono
        case hugo
        case hydrogen
        case ionicAngular
        case ionicReact
        case jekyll
        case koa
        case mastra
        case middleman
        case nestjs
        case nextjs
        case nitro
        case node
        case nuxtjs
        case parcel
        case polymer
        case preact
        case python
        case reactRouter
        case redwoodjs
        case remix
        case ruby
        case rust
        case saber
        case sanity
        case sanityV2
        case sapper
        case scully
        case services
        case solidstart
        case solidstart1
        case stencil
        case storybook
        case svelte
        case sveltekit
        case sveltekit1
        case tanstackStart
        case tanstackStartLovable
        case umijs
        case vite
        case vitepress
        case vue
        case vuepress
        case xmcp
        case zola
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitComments: Hashable, Sendable, JSON.Coded {
        @Named("onCommit")
        public var onCommit: Bool
        @Named("onPullRequest")
        public var onPullRequest: Bool

        public init(onCommit: Bool, onPullRequest: Bool) {
            self.onCommit = onCommit
            self.onPullRequest = onPullRequest
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("createDeployments")
        public var createDeployments: VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions.CreateDeployments
        @Named("consolidatedGitCommitStatus")
        public var consolidatedGitCommitStatus: VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions.ConsolidatedGitCommitStatus?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("gitCommitStatus")
        public var gitCommitStatus: Bool?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?

        public init(
            createDeployments: VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions.CreateDeployments,
            consolidatedGitCommitStatus: VercelContracts12.V11.Projects.Reply.Create.GitProviderOptions.ConsolidatedGitCommitStatus? = nil,
            disableRepositoryDispatchEvents: Bool? = nil,
            gitCommitStatus: Bool? = nil,
            requireVerifiedCommits: Bool? = nil
        ) {
            self.createDeployments = createDeployments
            self.consolidatedGitCommitStatus = consolidatedGitCommitStatus
            self.disableRepositoryDispatchEvents = disableRepositoryDispatchEvents
            self.gitCommitStatus = gitCommitStatus
            self.requireVerifiedCommits = requireVerifiedCommits
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum InternalRoutes: Hashable, Sendable, JSON.Coded {
        indirect case status(VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Status)
        indirect case has(VercelContracts12.V11.Projects.Reply.Create.InternalRoutes.Has)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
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

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jobs: Hashable, Sendable, JSON.Coded {
        @Named("flag-definitions-present")
        public var flagDefinitionsPresent: VercelContracts12.V11.Projects.Reply.Create.Jobs.FlagDefinitionsPresent?
        @Named("health-check")
        public var healthCheck: VercelContracts12.V11.Projects.Reply.Create.Jobs.HealthCheck?
        public var lint: VercelContracts12.V11.Projects.Reply.Create.Jobs.Lint?
        @Named("mfe-config-present")
        public var mfeConfigPresent: VercelContracts12.V11.Projects.Reply.Create.Jobs.MfeConfigPresent?
        public var typecheck: VercelContracts12.V11.Projects.Reply.Create.Jobs.Typecheck?

        public init(
            flagDefinitionsPresent: VercelContracts12.V11.Projects.Reply.Create.Jobs.FlagDefinitionsPresent? = nil,
            healthCheck: VercelContracts12.V11.Projects.Reply.Create.Jobs.HealthCheck? = nil,
            lint: VercelContracts12.V11.Projects.Reply.Create.Jobs.Lint? = nil,
            mfeConfigPresent: VercelContracts12.V11.Projects.Reply.Create.Jobs.MfeConfigPresent? = nil,
            typecheck: VercelContracts12.V11.Projects.Reply.Create.Jobs.Typecheck? = nil
        ) {
            self.flagDefinitionsPresent = flagDefinitionsPresent
            self.healthCheck = healthCheck
            self.lint = lint
            self.mfeConfigPresent = mfeConfigPresent
            self.typecheck = typecheck
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastAliasRequest: Hashable, Sendable, JSON.Coded {
        @Named("jobStatus")
        public var jobStatus: VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest.JobStatus
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("toDeploymentId")
        public var toDeploymentId: String
        public var type: VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest.TypeValue
        @Named("fromDeploymentId")
        public var fromDeploymentId: String?
        @Named("fromRollingReleaseId")
        public var fromRollingReleaseId: String?

        public init(
            jobStatus: VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest.JobStatus,
            requestedAt: Double,
            toDeploymentId: String,
            type: VercelContracts12.V11.Projects.Reply.Create.LastAliasRequest.TypeValue,
            fromDeploymentId: String? = nil,
            fromRollingReleaseId: String? = nil
        ) {
            self.jobStatus = jobStatus
            self.requestedAt = requestedAt
            self.toDeploymentId = toDeploymentId
            self.type = type
            self.fromDeploymentId = fromDeploymentId
            self.fromRollingReleaseId = fromRollingReleaseId
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatestDeployments: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        @Named("deploymentHostname")
        public var deploymentHostname: String
        public var id: String
        public var name: String
        public var plan: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadyState
        public let type: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadySubstate?
        @Named("requestedAt")
        public var requestedAt: Double?
        public var target: String?
        @Named("teamId")
        public var teamId: String?
        @Named("userId")
        public var userId: String?
        @Named("withCache")
        public var withCache: Bool?

        @inline(never)
        public init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Plan,
            private: Bool,
            readyState: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.AliasAssigned? = nil,
            aliasError: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Builds]? = nil,
            checksConclusion: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksConclusion? = nil,
            checksState: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadySubstate? = nil,
            requestedAt: Double? = nil,
            target: String? = nil,
            teamId: String? = nil,
            userId: String? = nil,
            withCache: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
            self.type = .lambdas
        }

        private init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Plan,
            private: Bool,
            readyState: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadyState,
            type: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.AliasAssigned?,
            aliasError: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Builds]?,
            checksConclusion: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksConclusion?,
            checksState: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts12.V11.Projects.Reply.Create.LatestDeployments.ReadySubstate?,
            requestedAt: Double?,
            target: String?,
            teamId: String?,
            userId: String?,
            withCache: Bool?
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.type = type
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum Link: Hashable, Sendable, JSON.Coded {
        indirect case github(VercelContracts12.V11.Projects.Reply.Create.Link.Github)
        indirect case githubLimited(VercelContracts12.V11.Projects.Reply.Create.Link.GithubLimited)
        indirect case githubCustomHost(VercelContracts12.V11.Projects.Reply.Create.Link.GithubCustomHost)
        indirect case gitlab(VercelContracts12.V11.Projects.Reply.Create.Link.Gitlab)
        indirect case bitbucket(VercelContracts12.V11.Projects.Reply.Create.Link.Bitbucket)
        indirect case vercel(VercelContracts12.V11.Projects.Reply.Create.Link.VercelValue)
        indirect case v0(VercelContracts12.V11.Projects.Reply.Create.Link.V0)
        indirect case cursorOrigin(VercelContracts12.V11.Projects.Reply.Create.Link.CursorOrigin)
        indirect case entire(VercelContracts12.V11.Projects.Reply.Create.Link.Entire)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum Microfrontends: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object)
        indirect case doNotInheritDefaultAppManagedRules(VercelContracts12.V11.Projects.Reply.Create.Microfrontends.DoNotInheritDefaultAppManagedRules)
        indirect case object2(VercelContracts12.V11.Projects.Reply.Create.Microfrontends.Object2)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum NodeVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10X
        case _12X
        case _14X
        case _16X
        case _18X
        case _20X
        case _22X
        case _24X
        case _26X
        case _810X
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("issuerMode")
        public var issuerMode: VercelContracts12.V11.Projects.Reply.Create.OidcTokenConfig.IssuerMode?

        public init(enabled: Bool? = nil, issuerMode: VercelContracts12.V11.Projects.Reply.Create.OidcTokenConfig.IssuerMode? = nil) {
            self.enabled = enabled
            self.issuerMode = issuerMode
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionsAllowlist: Hashable, Sendable, JSON.Coded {
        public var paths: [VercelContracts12.V11.Projects.Reply.Create.OptionsAllowlist.Paths]

        public init(paths: [VercelContracts12.V11.Projects.Reply.Create.OptionsAllowlist.Paths]) {
            self.paths = paths
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        @Named("connectorId")
        public var connectorId: String
        @Named("deploymentType")
        public var deploymentType: VercelContracts12.V11.Projects.Reply.Create.Passport.DeploymentType

        public init(connectorId: String, deploymentType: VercelContracts12.V11.Projects.Reply.Create.Passport.DeploymentType) {
            self.connectorId = connectorId
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts12.V11.Projects.Reply.Create.PasswordProtection.DeploymentType

        public init(deploymentType: VercelContracts12.V11.Projects.Reply.Create.PasswordProtection.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        @Named("accessGroup")
        public var accessGroup: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AccessGroup]?
        public var agent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Agent]?
        @Named("aiGatewayApiKey")
        public var aiGatewayApiKey: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKey]?
        @Named("aiGatewayApiKeyBypassAll")
        public var aiGatewayApiKeyBypassAll: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyBypassAll]?
        @Named("aiGatewayApiKeyOwnedBySelf")
        public var aiGatewayApiKeyOwnedBySelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyOwnedBySelf]?
        @Named("aiGatewayApiKeySpendAttribution")
        public var aiGatewayApiKeySpendAttribution: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeySpendAttribution]?
        @Named("aiGatewayApiKeyZdrExemption")
        public var aiGatewayApiKeyZdrExemption: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyZdrExemption]?
        @Named("aiGatewayBudget")
        public var aiGatewayBudget: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayBudget]?
        @Named("aiGatewayBudgetOwnedBySelf")
        public var aiGatewayBudgetOwnedBySelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayBudgetOwnedBySelf]?
        @Named("aiGatewayByokCredentials")
        public var aiGatewayByokCredentials: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayByokCredentials]?
        @Named("aiGatewayCredits")
        public var aiGatewayCredits: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayCredits]?
        @Named("aiGatewayGuardrails")
        public var aiGatewayGuardrails: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayGuardrails]?
        @Named("aiGatewayInferenceHooks")
        public var aiGatewayInferenceHooks: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayInferenceHooks]?
        @Named("aiGatewayPrivateModels")
        public var aiGatewayPrivateModels: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayPrivateModels]?
        @Named("aiGatewayRules")
        public var aiGatewayRules: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayRules]?
        @Named("aiGatewaySettings")
        public var aiGatewaySettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewaySettings]?
        @Named("aiGatewayTranscripts")
        public var aiGatewayTranscripts: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayTranscripts]?
        @Named("aiGatewayTranscriptsSettings")
        public var aiGatewayTranscriptsSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayTranscriptsSettings]?
        @Named("aiGatewayUsage")
        public var aiGatewayUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayUsage]?
        @Named("aiGatewayVirtualModelConfigs")
        public var aiGatewayVirtualModelConfigs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayVirtualModelConfigs]?
        @Named("aiTranscriptsFromSelf")
        public var aiTranscriptsFromSelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiTranscriptsFromSelf]?
        @Named("aiTranscriptsFromTeam")
        public var aiTranscriptsFromTeam: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiTranscriptsFromTeam]?
        @Named("alertRules")
        public var alertRules: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AlertRules]?
        public var alerts: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Alerts]?
        @Named("aliasGlobal")
        public var aliasGlobal: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasGlobal]?
        @Named("aliasProject")
        public var aliasProject: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasProject]?
        @Named("aliasProtectionBypass")
        public var aliasProtectionBypass: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasProtectionBypass]?
        public var analytics: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Analytics]?
        @Named("analyticsSampling")
        public var analyticsSampling: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AnalyticsSampling]?
        @Named("analyticsUsage")
        public var analyticsUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AnalyticsUsage]?
        @Named("apiKey")
        public var apiKey: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKey]?
        @Named("apiKeyAiGateway")
        public var apiKeyAiGateway: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKeyAiGateway]?
        @Named("apiKeyOwnedBySelf")
        public var apiKeyOwnedBySelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKeyOwnedBySelf]?
        @Named("auditLog")
        public var auditLog: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AuditLog]?
        public var automation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Automation]?
        @Named("billingAddress")
        public var billingAddress: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingAddress]?
        @Named("billingInformation")
        public var billingInformation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInformation]?
        @Named("billingInvoice")
        public var billingInvoice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoice]?
        @Named("billingInvoiceEmailRecipient")
        public var billingInvoiceEmailRecipient: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoiceEmailRecipient]?
        @Named("billingInvoiceLanguage")
        public var billingInvoiceLanguage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoiceLanguage]?
        @Named("billingPlan")
        public var billingPlan: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingPlan]?
        @Named("billingPurchaseOrder")
        public var billingPurchaseOrder: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingPurchaseOrder]?
        @Named("billingRefund")
        public var billingRefund: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingRefund]?
        @Named("billingTaxId")
        public var billingTaxId: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingTaxId]?
        public var blob: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Blob]?
        @Named("blobStoreTokenSet")
        public var blobStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BlobStoreTokenSet]?
        public var budget: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Budget]?
        @Named("buildMachine")
        public var buildMachine: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BuildMachine]?
        @Named("buildMachineDefault")
        public var buildMachineDefault: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BuildMachineDefault]?
        @Named("bulkRedirects")
        public var bulkRedirects: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BulkRedirects]?
        @Named("cacheArtifact")
        public var cacheArtifact: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CacheArtifact]?
        @Named("cacheArtifactUsageEvent")
        public var cacheArtifactUsageEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CacheArtifactUsageEvent]?
        @Named("ciInvocations")
        public var ciInvocations: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CiInvocations]?
        @Named("ciLogs")
        public var ciLogs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CiLogs]?
        @Named("ciRepository")
        public var ciRepository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CiRepository]?
        @Named("codeChecks")
        public var codeChecks: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CodeChecks]?
        @Named("codeOwners")
        public var codeOwners: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CodeOwners]?
        @Named("concurrentBuilds")
        public var concurrentBuilds: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConcurrentBuilds]?
        public var connect: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Connect]?
        @Named("connectConfiguration")
        public var connectConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectConfiguration]?
        @Named("connectConfigurationLink")
        public var connectConfigurationLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectConfigurationLink]?
        @Named("connectLogs")
        public var connectLogs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectLogs]?
        @Named("connexClient")
        public var connexClient: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClient]?
        @Named("connexClientAccess")
        public var connexClientAccess: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClientAccess]?
        @Named("connexClientProject")
        public var connexClientProject: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClientProject]?
        @Named("connexContact")
        public var connexContact: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexContact]?
        @Named("connexInstallation")
        public var connexInstallation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexInstallation]?
        @Named("connexToken")
        public var connexToken: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexToken]?
        @Named("cursorOriginInstallation")
        public var cursorOriginInstallation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CursorOriginInstallation]?
        @Named("dataCacheBillingSettings")
        public var dataCacheBillingSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DataCacheBillingSettings]?
        @Named("dataCacheNamespace")
        public var dataCacheNamespace: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DataCacheNamespace]?
        @Named("defaultDeploymentProtection")
        public var defaultDeploymentProtection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DefaultDeploymentProtection]?
        public var deployment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Deployment]?
        @Named("deploymentBuildLogs")
        public var deploymentBuildLogs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentBuildLogs]?
        @Named("deploymentCheck")
        public var deploymentCheck: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheck]?
        @Named("deploymentCheckPreview")
        public var deploymentCheckPreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheckPreview]?
        @Named("deploymentCheckReRunFromProductionBranch")
        public var deploymentCheckReRunFromProductionBranch: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheckReRunFromProductionBranch]?
        @Named("deploymentPolicy")
        public var deploymentPolicy: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPolicy]?
        @Named("deploymentPreview")
        public var deploymentPreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPreview]?
        @Named("deploymentPrivate")
        public var deploymentPrivate: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPrivate]?
        @Named("deploymentProductionGit")
        public var deploymentProductionGit: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentProductionGit]?
        @Named("deploymentPromote")
        public var deploymentPromote: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPromote]?
        @Named("deploymentProtectionException")
        public var deploymentProtectionException: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentProtectionException]?
        @Named("deploymentRollback")
        public var deploymentRollback: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentRollback]?
        @Named("deploymentV0")
        public var deploymentV0: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentV0]?
        @Named("desktopDevice")
        public var desktopDevice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DesktopDevice]?
        public var domain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Domain]?
        @Named("domainAcceptDelegation")
        public var domainAcceptDelegation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainAcceptDelegation]?
        @Named("domainAuthCodes")
        public var domainAuthCodes: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainAuthCodes]?
        @Named("domainCertificate")
        public var domainCertificate: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainCertificate]?
        @Named("domainCheckConfig")
        public var domainCheckConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainCheckConfig]?
        @Named("domainMove")
        public var domainMove: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainMove]?
        @Named("domainPurchase")
        public var domainPurchase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainPurchase]?
        @Named("domainRecord")
        public var domainRecord: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainRecord]?
        @Named("domainTransferIn")
        public var domainTransferIn: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainTransferIn]?
        public var drain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Drain]?
        public var drive: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Drive]?
        @Named("edgeCacheNamespace")
        public var edgeCacheNamespace: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeCacheNamespace]?
        @Named("edgeConfig")
        public var edgeConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfig]?
        @Named("edgeConfigItem")
        public var edgeConfigItem: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigItem]?
        @Named("edgeConfigSchema")
        public var edgeConfigSchema: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigSchema]?
        @Named("edgeConfigToken")
        public var edgeConfigToken: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigToken]?
        @Named("emaSetup")
        public var emaSetup: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EmaSetup]?
        @Named("endpointVerification")
        public var endpointVerification: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EndpointVerification]?
        public var environments: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Environments]?
        public var event: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Event]?
        @Named("fileUpload")
        public var fileUpload: [VercelContracts12.V11.Projects.Reply.Create.Permissions.FileUpload]?
        @Named("flagsExplorerSubscription")
        public var flagsExplorerSubscription: [VercelContracts12.V11.Projects.Reply.Create.Permissions.FlagsExplorerSubscription]?
        @Named("gitCredentialGrant")
        public var gitCredentialGrant: [VercelContracts12.V11.Projects.Reply.Create.Permissions.GitCredentialGrant]?
        @Named("githubUsage")
        public var githubUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.GithubUsage]?
        @Named("gitRepository")
        public var gitRepository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.GitRepository]?
        @Named("imageOptimizationNewPrice")
        public var imageOptimizationNewPrice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ImageOptimizationNewPrice]?
        public var integration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Integration]?
        @Named("integrationAccount")
        public var integrationAccount: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationAccount]?
        @Named("integrationConfiguration")
        public var integrationConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfiguration]?
        @Named("integrationConfigurationProjects")
        public var integrationConfigurationProjects: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationProjects]?
        @Named("integrationConfigurationRole")
        public var integrationConfigurationRole: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationRole]?
        @Named("integrationConfigurationTransfer")
        public var integrationConfigurationTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationTransfer]?
        @Named("integrationDeploymentAction")
        public var integrationDeploymentAction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationDeploymentAction]?
        @Named("integrationEvent")
        public var integrationEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationEvent]?
        @Named("integrationLog")
        public var integrationLog: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationLog]?
        @Named("integrationPullRequest")
        public var integrationPullRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationPullRequest]?
        @Named("integrationResource")
        public var integrationResource: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResource]?
        @Named("integrationResourceData")
        public var integrationResourceData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceData]?
        @Named("integrationResourceReplCommand")
        public var integrationResourceReplCommand: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceReplCommand]?
        @Named("integrationResourceSecrets")
        public var integrationResourceSecrets: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceSecrets]?
        @Named("integrationSSOSession")
        public var integrationSsoSession: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationSSOSession]?
        @Named("integrationStoreTokenSet")
        public var integrationStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationStoreTokenSet]?
        @Named("integrationStrict")
        public var integrationStrict: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationStrict]?
        @Named("integrationVercelConfigurationOverride")
        public var integrationVercelConfigurationOverride: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationVercelConfigurationOverride]?
        @Named("ipBlocking")
        public var ipBlocking: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IpBlocking]?
        public var job: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Job]?
        @Named("jobGlobal")
        public var jobGlobal: [VercelContracts12.V11.Projects.Reply.Create.Permissions.JobGlobal]?
        @Named("kmsIssuer")
        public var kmsIssuer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsIssuer]?
        @Named("kmsProjectGrant")
        public var kmsProjectGrant: [VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsProjectGrant]?
        @Named("kmsSignature")
        public var kmsSignature: [VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsSignature]?
        @Named("logDrain")
        public var logDrain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.LogDrain]?
        public var logs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Logs]?
        @Named("logsPreset")
        public var logsPreset: [VercelContracts12.V11.Projects.Reply.Create.Permissions.LogsPreset]?
        @Named("marketplaceBillingData")
        public var marketplaceBillingData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceBillingData]?
        @Named("marketplaceExperimentationEdgeConfigData")
        public var marketplaceExperimentationEdgeConfigData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceExperimentationEdgeConfigData]?
        @Named("marketplaceExperimentationItem")
        public var marketplaceExperimentationItem: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceExperimentationItem]?
        @Named("marketplaceFlexCommit")
        public var marketplaceFlexCommit: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceFlexCommit]?
        @Named("marketplaceInstallationMember")
        public var marketplaceInstallationMember: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceInstallationMember]?
        @Named("marketplaceInvoice")
        public var marketplaceInvoice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceInvoice]?
        @Named("marketplaceSettings")
        public var marketplaceSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceSettings]?
        public var messageboard: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Messageboard]?
        @Named("messageboardChannel")
        public var messageboardChannel: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardChannel]?
        @Named("messageboardMessage")
        public var messageboardMessage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardMessage]?
        @Named("messageboardModeration")
        public var messageboardModeration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardModeration]?
        @Named("messageboardReaction")
        public var messageboardReaction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardReaction]?
        @Named("messageboardTask")
        public var messageboardTask: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardTask]?
        @Named("Monitoring")
        public var monitoring: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Monitoring]?
        @Named("monitoringAlert")
        public var monitoringAlert: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringAlert]?
        @Named("monitoringChart")
        public var monitoringChart: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringChart]?
        @Named("monitoringQuery")
        public var monitoringQuery: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringQuery]?
        @Named("monitoringSettings")
        public var monitoringSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringSettings]?
        @Named("notificationCustomerBudget")
        public var notificationCustomerBudget: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationCustomerBudget]?
        @Named("notificationDeploymentFailed")
        public var notificationDeploymentFailed: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDeploymentFailed]?
        @Named("notificationDomainConfiguration")
        public var notificationDomainConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainConfiguration]?
        @Named("notificationDomainExpire")
        public var notificationDomainExpire: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainExpire]?
        @Named("notificationDomainMoved")
        public var notificationDomainMoved: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainMoved]?
        @Named("notificationDomainPurchase")
        public var notificationDomainPurchase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainPurchase]?
        @Named("notificationDomainRenewal")
        public var notificationDomainRenewal: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainRenewal]?
        @Named("notificationDomainTransfer")
        public var notificationDomainTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainTransfer]?
        @Named("notificationDomainUnverified")
        public var notificationDomainUnverified: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainUnverified]?
        @Named("NotificationMonitoringAlert")
        public var notificationMonitoringAlert: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationMonitoringAlert]?
        @Named("notificationPaymentFailed")
        public var notificationPaymentFailed: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationPaymentFailed]?
        @Named("notificationPreferences")
        public var notificationPreferences: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationPreferences]?
        @Named("notificationStatementOfReasons")
        public var notificationStatementOfReasons: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationStatementOfReasons]?
        @Named("notificationUsageAlert")
        public var notificationUsageAlert: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationUsageAlert]?
        @Named("oauth2Application")
        public var oauth2Application: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Oauth2Application]?
        @Named("oauth2Connection")
        public var oauth2Connection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Oauth2Connection]?
        @Named("observabilityConfiguration")
        public var observabilityConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityConfiguration]?
        @Named("observabilityData")
        public var observabilityData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityData]?
        @Named("observabilityFunnel")
        public var observabilityFunnel: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityFunnel]?
        @Named("observabilityNotebook")
        public var observabilityNotebook: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityNotebook]?
        @Named("oidcFederationPolicy")
        public var oidcFederationPolicy: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OidcFederationPolicy]?
        @Named("onDemandBuild")
        public var onDemandBuild: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OnDemandBuild]?
        @Named("onDemandConcurrency")
        public var onDemandConcurrency: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OnDemandConcurrency]?
        @Named("openTelemetryEndpoint")
        public var openTelemetryEndpoint: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OpenTelemetryEndpoint]?
        @Named("optionsAllowlist")
        public var optionsAllowlist: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OptionsAllowlist]?
        public var organization: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Organization]?
        @Named("organizationAdmin")
        public var organizationAdmin: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationAdmin]?
        @Named("organizationDomain")
        public var organizationDomain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationDomain]?
        @Named("organizationMember")
        public var organizationMember: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationMember]?
        @Named("organizationTeam")
        public var organizationTeam: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationTeam]?
        @Named("ownEvent")
        public var ownEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OwnEvent]?
        @Named("pageIntegrity")
        public var pageIntegrity: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PageIntegrity]?
        @Named("passwordProtection")
        public var passwordProtection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PasswordProtection]?
        @Named("passwordProtectionInvoiceItem")
        public var passwordProtectionInvoiceItem: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PasswordProtectionInvoiceItem]?
        @Named("paymentMethod")
        public var paymentMethod: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PaymentMethod]?
        public var perimeter: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Perimeter]?
        @Named("perimeterLink")
        public var perimeterLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PerimeterLink]?
        public var permissions: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PermissionsValue]?
        public var postgres: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Postgres]?
        @Named("postgresDatabase")
        public var postgresDatabase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresDatabase]?
        @Named("postgresDatabasePreview")
        public var postgresDatabasePreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresDatabasePreview]?
        @Named("postgresStoreTokenSet")
        public var postgresStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresStoreTokenSet]?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PreviewDeploymentSuffix]?
        @Named("privateCloudAccount")
        public var privateCloudAccount: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateCloudAccount]?
        @Named("privateLinkEndpoint")
        public var privateLinkEndpoint: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateLinkEndpoint]?
        @Named("privateNpmUsage")
        public var privateNpmUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateNpmUsage]?
        @Named("productionAliasProtectionBypass")
        public var productionAliasProtectionBypass: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProductionAliasProtectionBypass]?
        @Named("productionShareableLink")
        public var productionShareableLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProductionShareableLink]?
        public var project: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Project]?
        @Named("projectAccessGroup")
        public var projectAccessGroup: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAccessGroup]?
        @Named("projectAnalyticsSampling")
        public var projectAnalyticsSampling: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAnalyticsSampling]?
        @Named("projectAnalyticsUsage")
        public var projectAnalyticsUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAnalyticsUsage]?
        @Named("projectCheck")
        public var projectCheck: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectCheck]?
        @Named("projectCheckRun")
        public var projectCheckRun: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectCheckRun]?
        @Named("projectDeploymentExpiration")
        public var projectDeploymentExpiration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentExpiration]?
        @Named("projectDeploymentHook")
        public var projectDeploymentHook: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentHook]?
        @Named("projectDeploymentProtectionStrict")
        public var projectDeploymentProtectionStrict: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentProtectionStrict]?
        @Named("projectDomain")
        public var projectDomain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomain]?
        @Named("projectDomainCheckConfig")
        public var projectDomainCheckConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainCheckConfig]?
        @Named("projectDomainMove")
        public var projectDomainMove: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainMove]?
        @Named("projectDomainVerify")
        public var projectDomainVerify: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainVerify]?
        @Named("projectEnvVars")
        public var projectEnvVars: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVars]?
        @Named("projectEnvVarsProduction")
        public var projectEnvVarsProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVarsProduction]?
        @Named("projectEnvVarsUnownedByIntegration")
        public var projectEnvVarsUnownedByIntegration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVarsUnownedByIntegration]?
        @Named("projectEvent")
        public var projectEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEvent]?
        @Named("projectFlags")
        public var projectFlags: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlags]?
        @Named("projectFlagsOverride")
        public var projectFlagsOverride: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsOverride]?
        @Named("projectFlagsOverrideProduction")
        public var projectFlagsOverrideProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsOverrideProduction]?
        @Named("projectFlagsProduction")
        public var projectFlagsProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsProduction]?
        @Named("projectFlagsSdkKey")
        public var projectFlagsSdkKey: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsSdkKey]?
        @Named("projectFromV0")
        public var projectFromV0: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFromV0]?
        @Named("projectId")
        public var projectId: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectId]?
        @Named("projectIntegrationConfiguration")
        public var projectIntegrationConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectIntegrationConfiguration]?
        @Named("projectLink")
        public var projectLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectLink]?
        @Named("projectMember")
        public var projectMember: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectMember]?
        @Named("projectMonitoring")
        public var projectMonitoring: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectMonitoring]?
        @Named("projectOIDCToken")
        public var projectOidcToken: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectOIDCToken]?
        @Named("projectPermissions")
        public var projectPermissions: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectPermissions]?
        @Named("projectProductionBranch")
        public var projectProductionBranch: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectProductionBranch]?
        @Named("projectProtectionBypass")
        public var projectProtectionBypass: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectProtectionBypass]?
        @Named("projectRollingRelease")
        public var projectRollingRelease: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectRollingRelease]?
        @Named("projectRoutes")
        public var projectRoutes: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectRoutes]?
        @Named("projectSetting")
        public var projectSetting: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSetting]?
        @Named("projectSupportCase")
        public var projectSupportCase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSupportCase]?
        @Named("projectSupportCaseComment")
        public var projectSupportCaseComment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSupportCaseComment]?
        @Named("projectTier")
        public var projectTier: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTier]?
        @Named("projectTransfer")
        public var projectTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransfer]?
        @Named("projectTransferIn")
        public var projectTransferIn: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferIn]?
        @Named("projectTransferOut")
        public var projectTransferOut: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferOut]?
        @Named("projectTransferRequest")
        public var projectTransferRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferRequest]?
        @Named("projectUsage")
        public var projectUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectUsage]?
        @Named("proTrialOnboarding")
        public var proTrialOnboarding: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProTrialOnboarding]?
        @Named("rateLimit")
        public var rateLimit: [VercelContracts12.V11.Projects.Reply.Create.Permissions.RateLimit]?
        public var redis: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Redis]?
        @Named("redisStoreTokenSet")
        public var redisStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.RedisStoreTokenSet]?
        @Named("remoteCaching")
        public var remoteCaching: [VercelContracts12.V11.Projects.Reply.Create.Permissions.RemoteCaching]?
        public var repository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Repository]?
        @Named("samlConfig")
        public var samlConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SamlConfig]?
        public var schedule: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Schedule]?
        @Named("schedulePayload")
        public var schedulePayload: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePayload]?
        @Named("schedulePayloadPreview")
        public var schedulePayloadPreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePayloadPreview]?
        @Named("schedulePreview")
        public var schedulePreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePreview]?
        @Named("seawallConfig")
        public var seawallConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SeawallConfig]?
        public var secret: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Secret]?
        @Named("securityConfig")
        public var securityConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SecurityConfig]?
        @Named("securityPlusConfiguration")
        public var securityPlusConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SecurityPlusConfiguration]?
        @Named("sensitiveEnvironmentVariablePolicy")
        public var sensitiveEnvironmentVariablePolicy: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SensitiveEnvironmentVariablePolicy]?
        public var setting: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Setting]?
        @Named("shareableLink")
        public var shareableLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ShareableLink]?
        @Named("shareableLinkStrict")
        public var shareableLinkStrict: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ShareableLinkStrict]?
        @Named("sharedEnvVarConnection")
        public var sharedEnvVarConnection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVarConnection]?
        @Named("sharedEnvVars")
        public var sharedEnvVars: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVars]?
        @Named("sharedEnvVarsProduction")
        public var sharedEnvVarsProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVarsProduction]?
        @Named("skewProtection")
        public var skewProtection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SkewProtection]?
        public var space: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Space]?
        @Named("spaceRun")
        public var spaceRun: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SpaceRun]?
        @Named("storeIsLocked")
        public var storeIsLocked: [VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreIsLocked]?
        @Named("storeTokenSetSensitive")
        public var storeTokenSetSensitive: [VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreTokenSetSensitive]?
        @Named("storeTransfer")
        public var storeTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreTransfer]?
        @Named("supportCase")
        public var supportCase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SupportCase]?
        @Named("supportCaseComment")
        public var supportCaseComment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SupportCaseComment]?
        public var team: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Team]?
        @Named("teamAccessRequest")
        public var teamAccessRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamAccessRequest]?
        @Named("teamFellowMembership")
        public var teamFellowMembership: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamFellowMembership]?
        @Named("teamGitExclusivity")
        public var teamGitExclusivity: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamGitExclusivity]?
        @Named("teamInvite")
        public var teamInvite: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInvite]?
        @Named("teamInviteCode")
        public var teamInviteCode: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInviteCode]?
        @Named("teamInviteLink")
        public var teamInviteLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInviteLink]?
        @Named("teamJoin")
        public var teamJoin: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamJoin]?
        @Named("teamMemberMfaStatus")
        public var teamMemberMfaStatus: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamMemberMfaStatus]?
        @Named("teamMicrofrontends")
        public var teamMicrofrontends: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamMicrofrontends]?
        @Named("teamOwnMembership")
        public var teamOwnMembership: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamOwnMembership]?
        @Named("teamOwnMembershipDisconnectSAML")
        public var teamOwnMembershipDisconnectSaml: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamOwnMembershipDisconnectSAML]?
        @Named("teamSudo")
        public var teamSudo: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamSudo]?
        @Named("teamTokenInvalidation")
        public var teamTokenInvalidation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamTokenInvalidation]?
        public var token: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Token]?
        @Named("toolbarComment")
        public var toolbarComment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ToolbarComment]?
        @Named("trustedIps")
        public var trustedIps: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TrustedIps]?
        @Named("trustedSources")
        public var trustedSources: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TrustedSources]?
        public var usage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Usage]?
        @Named("usageCycle")
        public var usageCycle: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UsageCycle]?
        public var user: [VercelContracts12.V11.Projects.Reply.Create.Permissions.User]?
        @Named("userConnection")
        public var userConnection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserConnection]?
        @Named("userMfaConfiguration")
        public var userMfaConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserMfaConfiguration]?
        @Named("userPreference")
        public var userPreference: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserPreference]?
        @Named("userSudo")
        public var userSudo: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserSudo]?
        @Named("v0Chat")
        public var v0Chat: [VercelContracts12.V11.Projects.Reply.Create.Permissions.V0Chat]?
        @Named("vcrRepository")
        public var vcrRepository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VcrRepository]?
        @Named("vercelAppInstallation")
        public var vercelAppInstallation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAppInstallation]?
        @Named("vercelAppInstallationRequest")
        public var vercelAppInstallationRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAppInstallationRequest]?
        @Named("vercelAuth")
        public var vercelAuth: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAuth]?
        @Named("vercelRun")
        public var vercelRun: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelRun]?
        @Named("vpcPeeringConnection")
        public var vpcPeeringConnection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VpcPeeringConnection]?
        @Named("webAnalytics")
        public var webAnalytics: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAnalytics]?
        @Named("webAnalyticsPlan")
        public var webAnalyticsPlan: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAnalyticsPlan]?
        @Named("webAuthn")
        public var webAuthn: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAuthn]?
        public var webhook: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Webhook]?
        @Named("webhook-event")
        public var webhookEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebhookEvent]?
        @Named("workflowRunData")
        public var workflowRunData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WorkflowRunData]?

        @inline(never)
        public init(
            accessGroup: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AccessGroup]? = nil,
            agent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Agent]? = nil,
            aiGatewayApiKey: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKey]? = nil,
            aiGatewayApiKeyBypassAll: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyBypassAll]? = nil,
            aiGatewayApiKeyOwnedBySelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyOwnedBySelf]? = nil,
            aiGatewayApiKeySpendAttribution: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeySpendAttribution]? = nil,
            aiGatewayApiKeyZdrExemption: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayApiKeyZdrExemption]? = nil,
            aiGatewayBudget: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayBudget]? = nil,
            aiGatewayBudgetOwnedBySelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayBudgetOwnedBySelf]? = nil,
            aiGatewayByokCredentials: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayByokCredentials]? = nil,
            aiGatewayCredits: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayCredits]? = nil,
            aiGatewayGuardrails: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayGuardrails]? = nil,
            aiGatewayInferenceHooks: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayInferenceHooks]? = nil,
            aiGatewayPrivateModels: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayPrivateModels]? = nil,
            aiGatewayRules: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayRules]? = nil,
            aiGatewaySettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewaySettings]? = nil,
            aiGatewayTranscripts: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayTranscripts]? = nil,
            aiGatewayTranscriptsSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayTranscriptsSettings]? = nil,
            aiGatewayUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayUsage]? = nil,
            aiGatewayVirtualModelConfigs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiGatewayVirtualModelConfigs]? = nil,
            aiTranscriptsFromSelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiTranscriptsFromSelf]? = nil,
            aiTranscriptsFromTeam: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AiTranscriptsFromTeam]? = nil,
            alertRules: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AlertRules]? = nil,
            alerts: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Alerts]? = nil,
            aliasGlobal: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasGlobal]? = nil,
            aliasProject: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasProject]? = nil,
            aliasProtectionBypass: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AliasProtectionBypass]? = nil,
            analytics: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Analytics]? = nil,
            analyticsSampling: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AnalyticsSampling]? = nil,
            analyticsUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AnalyticsUsage]? = nil,
            apiKey: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKey]? = nil,
            apiKeyAiGateway: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKeyAiGateway]? = nil,
            apiKeyOwnedBySelf: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ApiKeyOwnedBySelf]? = nil,
            auditLog: [VercelContracts12.V11.Projects.Reply.Create.Permissions.AuditLog]? = nil,
            automation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Automation]? = nil,
            billingAddress: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingAddress]? = nil,
            billingInformation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInformation]? = nil,
            billingInvoice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoice]? = nil,
            billingInvoiceEmailRecipient: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoiceEmailRecipient]? = nil,
            billingInvoiceLanguage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingInvoiceLanguage]? = nil,
            billingPlan: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingPlan]? = nil,
            billingPurchaseOrder: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingPurchaseOrder]? = nil,
            billingRefund: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingRefund]? = nil,
            billingTaxId: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BillingTaxId]? = nil,
            blob: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Blob]? = nil,
            blobStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BlobStoreTokenSet]? = nil,
            budget: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Budget]? = nil,
            buildMachine: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BuildMachine]? = nil,
            buildMachineDefault: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BuildMachineDefault]? = nil,
            bulkRedirects: [VercelContracts12.V11.Projects.Reply.Create.Permissions.BulkRedirects]? = nil,
            cacheArtifact: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CacheArtifact]? = nil,
            cacheArtifactUsageEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CacheArtifactUsageEvent]? = nil,
            ciInvocations: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CiInvocations]? = nil,
            ciLogs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CiLogs]? = nil,
            ciRepository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CiRepository]? = nil,
            codeChecks: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CodeChecks]? = nil,
            codeOwners: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CodeOwners]? = nil,
            concurrentBuilds: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConcurrentBuilds]? = nil,
            connect: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Connect]? = nil,
            connectConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectConfiguration]? = nil,
            connectConfigurationLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectConfigurationLink]? = nil,
            connectLogs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnectLogs]? = nil,
            connexClient: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClient]? = nil,
            connexClientAccess: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClientAccess]? = nil,
            connexClientProject: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexClientProject]? = nil,
            connexContact: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexContact]? = nil,
            connexInstallation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexInstallation]? = nil,
            connexToken: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ConnexToken]? = nil,
            cursorOriginInstallation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.CursorOriginInstallation]? = nil,
            dataCacheBillingSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DataCacheBillingSettings]? = nil,
            dataCacheNamespace: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DataCacheNamespace]? = nil,
            defaultDeploymentProtection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DefaultDeploymentProtection]? = nil,
            deployment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Deployment]? = nil,
            deploymentBuildLogs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentBuildLogs]? = nil,
            deploymentCheck: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheck]? = nil,
            deploymentCheckPreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheckPreview]? = nil,
            deploymentCheckReRunFromProductionBranch: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentCheckReRunFromProductionBranch]? = nil,
            deploymentPolicy: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPolicy]? = nil,
            deploymentPreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPreview]? = nil,
            deploymentPrivate: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPrivate]? = nil,
            deploymentProductionGit: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentProductionGit]? = nil,
            deploymentPromote: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentPromote]? = nil,
            deploymentProtectionException: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentProtectionException]? = nil,
            deploymentRollback: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentRollback]? = nil,
            deploymentV0: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DeploymentV0]? = nil,
            desktopDevice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DesktopDevice]? = nil,
            domain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Domain]? = nil,
            domainAcceptDelegation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainAcceptDelegation]? = nil,
            domainAuthCodes: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainAuthCodes]? = nil,
            domainCertificate: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainCertificate]? = nil,
            domainCheckConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainCheckConfig]? = nil,
            domainMove: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainMove]? = nil,
            domainPurchase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainPurchase]? = nil,
            domainRecord: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainRecord]? = nil,
            domainTransferIn: [VercelContracts12.V11.Projects.Reply.Create.Permissions.DomainTransferIn]? = nil,
            drain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Drain]? = nil,
            drive: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Drive]? = nil,
            edgeCacheNamespace: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeCacheNamespace]? = nil,
            edgeConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfig]? = nil,
            edgeConfigItem: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigItem]? = nil,
            edgeConfigSchema: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigSchema]? = nil,
            edgeConfigToken: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EdgeConfigToken]? = nil,
            emaSetup: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EmaSetup]? = nil,
            endpointVerification: [VercelContracts12.V11.Projects.Reply.Create.Permissions.EndpointVerification]? = nil,
            environments: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Environments]? = nil,
            event: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Event]? = nil,
            fileUpload: [VercelContracts12.V11.Projects.Reply.Create.Permissions.FileUpload]? = nil,
            flagsExplorerSubscription: [VercelContracts12.V11.Projects.Reply.Create.Permissions.FlagsExplorerSubscription]? = nil,
            gitCredentialGrant: [VercelContracts12.V11.Projects.Reply.Create.Permissions.GitCredentialGrant]? = nil,
            githubUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.GithubUsage]? = nil,
            gitRepository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.GitRepository]? = nil,
            imageOptimizationNewPrice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ImageOptimizationNewPrice]? = nil,
            integration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Integration]? = nil,
            integrationAccount: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationAccount]? = nil,
            integrationConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfiguration]? = nil,
            integrationConfigurationProjects: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationProjects]? = nil,
            integrationConfigurationRole: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationRole]? = nil,
            integrationConfigurationTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationConfigurationTransfer]? = nil,
            integrationDeploymentAction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationDeploymentAction]? = nil,
            integrationEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationEvent]? = nil,
            integrationLog: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationLog]? = nil,
            integrationPullRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationPullRequest]? = nil,
            integrationResource: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResource]? = nil,
            integrationResourceData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceData]? = nil,
            integrationResourceReplCommand: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceReplCommand]? = nil,
            integrationResourceSecrets: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationResourceSecrets]? = nil,
            integrationSsoSession: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationSSOSession]? = nil,
            integrationStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationStoreTokenSet]? = nil,
            integrationStrict: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationStrict]? = nil,
            integrationVercelConfigurationOverride: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IntegrationVercelConfigurationOverride]? = nil,
            ipBlocking: [VercelContracts12.V11.Projects.Reply.Create.Permissions.IpBlocking]? = nil,
            job: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Job]? = nil,
            jobGlobal: [VercelContracts12.V11.Projects.Reply.Create.Permissions.JobGlobal]? = nil,
            kmsIssuer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsIssuer]? = nil,
            kmsProjectGrant: [VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsProjectGrant]? = nil,
            kmsSignature: [VercelContracts12.V11.Projects.Reply.Create.Permissions.KmsSignature]? = nil,
            logDrain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.LogDrain]? = nil,
            logs: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Logs]? = nil,
            logsPreset: [VercelContracts12.V11.Projects.Reply.Create.Permissions.LogsPreset]? = nil,
            marketplaceBillingData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceBillingData]? = nil,
            marketplaceExperimentationEdgeConfigData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceExperimentationEdgeConfigData]? = nil,
            marketplaceExperimentationItem: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceExperimentationItem]? = nil,
            marketplaceFlexCommit: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceFlexCommit]? = nil,
            marketplaceInstallationMember: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceInstallationMember]? = nil,
            marketplaceInvoice: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceInvoice]? = nil,
            marketplaceSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MarketplaceSettings]? = nil,
            messageboard: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Messageboard]? = nil,
            messageboardChannel: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardChannel]? = nil,
            messageboardMessage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardMessage]? = nil,
            messageboardModeration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardModeration]? = nil,
            messageboardReaction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardReaction]? = nil,
            messageboardTask: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MessageboardTask]? = nil,
            monitoring: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Monitoring]? = nil,
            monitoringAlert: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringAlert]? = nil,
            monitoringChart: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringChart]? = nil,
            monitoringQuery: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringQuery]? = nil,
            monitoringSettings: [VercelContracts12.V11.Projects.Reply.Create.Permissions.MonitoringSettings]? = nil,
            notificationCustomerBudget: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationCustomerBudget]? = nil,
            notificationDeploymentFailed: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDeploymentFailed]? = nil,
            notificationDomainConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainConfiguration]? = nil,
            notificationDomainExpire: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainExpire]? = nil,
            notificationDomainMoved: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainMoved]? = nil,
            notificationDomainPurchase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainPurchase]? = nil,
            notificationDomainRenewal: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainRenewal]? = nil,
            notificationDomainTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainTransfer]? = nil,
            notificationDomainUnverified: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationDomainUnverified]? = nil,
            notificationMonitoringAlert: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationMonitoringAlert]? = nil,
            notificationPaymentFailed: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationPaymentFailed]? = nil,
            notificationPreferences: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationPreferences]? = nil,
            notificationStatementOfReasons: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationStatementOfReasons]? = nil,
            notificationUsageAlert: [VercelContracts12.V11.Projects.Reply.Create.Permissions.NotificationUsageAlert]? = nil,
            oauth2Application: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Oauth2Application]? = nil,
            oauth2Connection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Oauth2Connection]? = nil,
            observabilityConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityConfiguration]? = nil,
            observabilityData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityData]? = nil,
            observabilityFunnel: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityFunnel]? = nil,
            observabilityNotebook: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ObservabilityNotebook]? = nil,
            oidcFederationPolicy: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OidcFederationPolicy]? = nil,
            onDemandBuild: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OnDemandBuild]? = nil,
            onDemandConcurrency: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OnDemandConcurrency]? = nil,
            openTelemetryEndpoint: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OpenTelemetryEndpoint]? = nil,
            optionsAllowlist: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OptionsAllowlist]? = nil,
            organization: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Organization]? = nil,
            organizationAdmin: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationAdmin]? = nil,
            organizationDomain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationDomain]? = nil,
            organizationMember: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationMember]? = nil,
            organizationTeam: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OrganizationTeam]? = nil,
            ownEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.OwnEvent]? = nil,
            pageIntegrity: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PageIntegrity]? = nil,
            passwordProtection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PasswordProtection]? = nil,
            passwordProtectionInvoiceItem: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PasswordProtectionInvoiceItem]? = nil,
            paymentMethod: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PaymentMethod]? = nil,
            perimeter: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Perimeter]? = nil,
            perimeterLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PerimeterLink]? = nil,
            permissions: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PermissionsValue]? = nil,
            postgres: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Postgres]? = nil,
            postgresDatabase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresDatabase]? = nil,
            postgresDatabasePreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresDatabasePreview]? = nil,
            postgresStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PostgresStoreTokenSet]? = nil,
            previewDeploymentSuffix: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PreviewDeploymentSuffix]? = nil,
            privateCloudAccount: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateCloudAccount]? = nil,
            privateLinkEndpoint: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateLinkEndpoint]? = nil,
            privateNpmUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.PrivateNpmUsage]? = nil,
            productionAliasProtectionBypass: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProductionAliasProtectionBypass]? = nil,
            productionShareableLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProductionShareableLink]? = nil,
            project: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Project]? = nil,
            projectAccessGroup: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAccessGroup]? = nil,
            projectAnalyticsSampling: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAnalyticsSampling]? = nil,
            projectAnalyticsUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectAnalyticsUsage]? = nil,
            projectCheck: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectCheck]? = nil,
            projectCheckRun: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectCheckRun]? = nil,
            projectDeploymentExpiration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentExpiration]? = nil,
            projectDeploymentHook: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentHook]? = nil,
            projectDeploymentProtectionStrict: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDeploymentProtectionStrict]? = nil,
            projectDomain: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomain]? = nil,
            projectDomainCheckConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainCheckConfig]? = nil,
            projectDomainMove: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainMove]? = nil,
            projectDomainVerify: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectDomainVerify]? = nil,
            projectEnvVars: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVars]? = nil,
            projectEnvVarsProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVarsProduction]? = nil,
            projectEnvVarsUnownedByIntegration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEnvVarsUnownedByIntegration]? = nil,
            projectEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectEvent]? = nil,
            projectFlags: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlags]? = nil,
            projectFlagsOverride: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsOverride]? = nil,
            projectFlagsOverrideProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsOverrideProduction]? = nil,
            projectFlagsProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsProduction]? = nil,
            projectFlagsSdkKey: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFlagsSdkKey]? = nil,
            projectFromV0: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectFromV0]? = nil,
            projectId: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectId]? = nil,
            projectIntegrationConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectIntegrationConfiguration]? = nil,
            projectLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectLink]? = nil,
            projectMember: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectMember]? = nil,
            projectMonitoring: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectMonitoring]? = nil,
            projectOidcToken: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectOIDCToken]? = nil,
            projectPermissions: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectPermissions]? = nil,
            projectProductionBranch: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectProductionBranch]? = nil,
            projectProtectionBypass: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectProtectionBypass]? = nil,
            projectRollingRelease: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectRollingRelease]? = nil,
            projectRoutes: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectRoutes]? = nil,
            projectSetting: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSetting]? = nil,
            projectSupportCase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSupportCase]? = nil,
            projectSupportCaseComment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectSupportCaseComment]? = nil,
            projectTier: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTier]? = nil,
            projectTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransfer]? = nil,
            projectTransferIn: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferIn]? = nil,
            projectTransferOut: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferOut]? = nil,
            projectTransferRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectTransferRequest]? = nil,
            projectUsage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProjectUsage]? = nil,
            proTrialOnboarding: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ProTrialOnboarding]? = nil,
            rateLimit: [VercelContracts12.V11.Projects.Reply.Create.Permissions.RateLimit]? = nil,
            redis: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Redis]? = nil,
            redisStoreTokenSet: [VercelContracts12.V11.Projects.Reply.Create.Permissions.RedisStoreTokenSet]? = nil,
            remoteCaching: [VercelContracts12.V11.Projects.Reply.Create.Permissions.RemoteCaching]? = nil,
            repository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Repository]? = nil,
            samlConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SamlConfig]? = nil,
            schedule: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Schedule]? = nil,
            schedulePayload: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePayload]? = nil,
            schedulePayloadPreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePayloadPreview]? = nil,
            schedulePreview: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SchedulePreview]? = nil,
            seawallConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SeawallConfig]? = nil,
            secret: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Secret]? = nil,
            securityConfig: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SecurityConfig]? = nil,
            securityPlusConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SecurityPlusConfiguration]? = nil,
            sensitiveEnvironmentVariablePolicy: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SensitiveEnvironmentVariablePolicy]? = nil,
            setting: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Setting]? = nil,
            shareableLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ShareableLink]? = nil,
            shareableLinkStrict: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ShareableLinkStrict]? = nil,
            sharedEnvVarConnection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVarConnection]? = nil,
            sharedEnvVars: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVars]? = nil,
            sharedEnvVarsProduction: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SharedEnvVarsProduction]? = nil,
            skewProtection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SkewProtection]? = nil,
            space: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Space]? = nil,
            spaceRun: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SpaceRun]? = nil,
            storeIsLocked: [VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreIsLocked]? = nil,
            storeTokenSetSensitive: [VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreTokenSetSensitive]? = nil,
            storeTransfer: [VercelContracts12.V11.Projects.Reply.Create.Permissions.StoreTransfer]? = nil,
            supportCase: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SupportCase]? = nil,
            supportCaseComment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.SupportCaseComment]? = nil,
            team: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Team]? = nil,
            teamAccessRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamAccessRequest]? = nil,
            teamFellowMembership: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamFellowMembership]? = nil,
            teamGitExclusivity: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamGitExclusivity]? = nil,
            teamInvite: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInvite]? = nil,
            teamInviteCode: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInviteCode]? = nil,
            teamInviteLink: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamInviteLink]? = nil,
            teamJoin: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamJoin]? = nil,
            teamMemberMfaStatus: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamMemberMfaStatus]? = nil,
            teamMicrofrontends: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamMicrofrontends]? = nil,
            teamOwnMembership: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamOwnMembership]? = nil,
            teamOwnMembershipDisconnectSaml: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamOwnMembershipDisconnectSAML]? = nil,
            teamSudo: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamSudo]? = nil,
            teamTokenInvalidation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TeamTokenInvalidation]? = nil,
            token: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Token]? = nil,
            toolbarComment: [VercelContracts12.V11.Projects.Reply.Create.Permissions.ToolbarComment]? = nil,
            trustedIps: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TrustedIps]? = nil,
            trustedSources: [VercelContracts12.V11.Projects.Reply.Create.Permissions.TrustedSources]? = nil,
            usage: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Usage]? = nil,
            usageCycle: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UsageCycle]? = nil,
            user: [VercelContracts12.V11.Projects.Reply.Create.Permissions.User]? = nil,
            userConnection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserConnection]? = nil,
            userMfaConfiguration: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserMfaConfiguration]? = nil,
            userPreference: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserPreference]? = nil,
            userSudo: [VercelContracts12.V11.Projects.Reply.Create.Permissions.UserSudo]? = nil,
            v0Chat: [VercelContracts12.V11.Projects.Reply.Create.Permissions.V0Chat]? = nil,
            vcrRepository: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VcrRepository]? = nil,
            vercelAppInstallation: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAppInstallation]? = nil,
            vercelAppInstallationRequest: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAppInstallationRequest]? = nil,
            vercelAuth: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelAuth]? = nil,
            vercelRun: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VercelRun]? = nil,
            vpcPeeringConnection: [VercelContracts12.V11.Projects.Reply.Create.Permissions.VpcPeeringConnection]? = nil,
            webAnalytics: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAnalytics]? = nil,
            webAnalyticsPlan: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAnalyticsPlan]? = nil,
            webAuthn: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebAuthn]? = nil,
            webhook: [VercelContracts12.V11.Projects.Reply.Create.Permissions.Webhook]? = nil,
            webhookEvent: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WebhookEvent]? = nil,
            workflowRunData: [VercelContracts12.V11.Projects.Reply.Create.Permissions.WorkflowRunData]? = nil
        ) {
            self.accessGroup = accessGroup
            self.agent = agent
            self.aiGatewayApiKey = aiGatewayApiKey
            self.aiGatewayApiKeyBypassAll = aiGatewayApiKeyBypassAll
            self.aiGatewayApiKeyOwnedBySelf = aiGatewayApiKeyOwnedBySelf
            self.aiGatewayApiKeySpendAttribution = aiGatewayApiKeySpendAttribution
            self.aiGatewayApiKeyZdrExemption = aiGatewayApiKeyZdrExemption
            self.aiGatewayBudget = aiGatewayBudget
            self.aiGatewayBudgetOwnedBySelf = aiGatewayBudgetOwnedBySelf
            self.aiGatewayByokCredentials = aiGatewayByokCredentials
            self.aiGatewayCredits = aiGatewayCredits
            self.aiGatewayGuardrails = aiGatewayGuardrails
            self.aiGatewayInferenceHooks = aiGatewayInferenceHooks
            self.aiGatewayPrivateModels = aiGatewayPrivateModels
            self.aiGatewayRules = aiGatewayRules
            self.aiGatewaySettings = aiGatewaySettings
            self.aiGatewayTranscripts = aiGatewayTranscripts
            self.aiGatewayTranscriptsSettings = aiGatewayTranscriptsSettings
            self.aiGatewayUsage = aiGatewayUsage
            self.aiGatewayVirtualModelConfigs = aiGatewayVirtualModelConfigs
            self.aiTranscriptsFromSelf = aiTranscriptsFromSelf
            self.aiTranscriptsFromTeam = aiTranscriptsFromTeam
            self.alertRules = alertRules
            self.alerts = alerts
            self.aliasGlobal = aliasGlobal
            self.aliasProject = aliasProject
            self.aliasProtectionBypass = aliasProtectionBypass
            self.analytics = analytics
            self.analyticsSampling = analyticsSampling
            self.analyticsUsage = analyticsUsage
            self.apiKey = apiKey
            self.apiKeyAiGateway = apiKeyAiGateway
            self.apiKeyOwnedBySelf = apiKeyOwnedBySelf
            self.auditLog = auditLog
            self.automation = automation
            self.billingAddress = billingAddress
            self.billingInformation = billingInformation
            self.billingInvoice = billingInvoice
            self.billingInvoiceEmailRecipient = billingInvoiceEmailRecipient
            self.billingInvoiceLanguage = billingInvoiceLanguage
            self.billingPlan = billingPlan
            self.billingPurchaseOrder = billingPurchaseOrder
            self.billingRefund = billingRefund
            self.billingTaxId = billingTaxId
            self.blob = blob
            self.blobStoreTokenSet = blobStoreTokenSet
            self.budget = budget
            self.buildMachine = buildMachine
            self.buildMachineDefault = buildMachineDefault
            self.bulkRedirects = bulkRedirects
            self.cacheArtifact = cacheArtifact
            self.cacheArtifactUsageEvent = cacheArtifactUsageEvent
            self.ciInvocations = ciInvocations
            self.ciLogs = ciLogs
            self.ciRepository = ciRepository
            self.codeChecks = codeChecks
            self.codeOwners = codeOwners
            self.concurrentBuilds = concurrentBuilds
            self.connect = connect
            self.connectConfiguration = connectConfiguration
            self.connectConfigurationLink = connectConfigurationLink
            self.connectLogs = connectLogs
            self.connexClient = connexClient
            self.connexClientAccess = connexClientAccess
            self.connexClientProject = connexClientProject
            self.connexContact = connexContact
            self.connexInstallation = connexInstallation
            self.connexToken = connexToken
            self.cursorOriginInstallation = cursorOriginInstallation
            self.dataCacheBillingSettings = dataCacheBillingSettings
            self.dataCacheNamespace = dataCacheNamespace
            self.defaultDeploymentProtection = defaultDeploymentProtection
            self.deployment = deployment
            self.deploymentBuildLogs = deploymentBuildLogs
            self.deploymentCheck = deploymentCheck
            self.deploymentCheckPreview = deploymentCheckPreview
            self.deploymentCheckReRunFromProductionBranch = deploymentCheckReRunFromProductionBranch
            self.deploymentPolicy = deploymentPolicy
            self.deploymentPreview = deploymentPreview
            self.deploymentPrivate = deploymentPrivate
            self.deploymentProductionGit = deploymentProductionGit
            self.deploymentPromote = deploymentPromote
            self.deploymentProtectionException = deploymentProtectionException
            self.deploymentRollback = deploymentRollback
            self.deploymentV0 = deploymentV0
            self.desktopDevice = desktopDevice
            self.domain = domain
            self.domainAcceptDelegation = domainAcceptDelegation
            self.domainAuthCodes = domainAuthCodes
            self.domainCertificate = domainCertificate
            self.domainCheckConfig = domainCheckConfig
            self.domainMove = domainMove
            self.domainPurchase = domainPurchase
            self.domainRecord = domainRecord
            self.domainTransferIn = domainTransferIn
            self.drain = drain
            self.drive = drive
            self.edgeCacheNamespace = edgeCacheNamespace
            self.edgeConfig = edgeConfig
            self.edgeConfigItem = edgeConfigItem
            self.edgeConfigSchema = edgeConfigSchema
            self.edgeConfigToken = edgeConfigToken
            self.emaSetup = emaSetup
            self.endpointVerification = endpointVerification
            self.environments = environments
            self.event = event
            self.fileUpload = fileUpload
            self.flagsExplorerSubscription = flagsExplorerSubscription
            self.gitCredentialGrant = gitCredentialGrant
            self.githubUsage = githubUsage
            self.gitRepository = gitRepository
            self.imageOptimizationNewPrice = imageOptimizationNewPrice
            self.integration = integration
            self.integrationAccount = integrationAccount
            self.integrationConfiguration = integrationConfiguration
            self.integrationConfigurationProjects = integrationConfigurationProjects
            self.integrationConfigurationRole = integrationConfigurationRole
            self.integrationConfigurationTransfer = integrationConfigurationTransfer
            self.integrationDeploymentAction = integrationDeploymentAction
            self.integrationEvent = integrationEvent
            self.integrationLog = integrationLog
            self.integrationPullRequest = integrationPullRequest
            self.integrationResource = integrationResource
            self.integrationResourceData = integrationResourceData
            self.integrationResourceReplCommand = integrationResourceReplCommand
            self.integrationResourceSecrets = integrationResourceSecrets
            self.integrationSsoSession = integrationSsoSession
            self.integrationStoreTokenSet = integrationStoreTokenSet
            self.integrationStrict = integrationStrict
            self.integrationVercelConfigurationOverride = integrationVercelConfigurationOverride
            self.ipBlocking = ipBlocking
            self.job = job
            self.jobGlobal = jobGlobal
            self.kmsIssuer = kmsIssuer
            self.kmsProjectGrant = kmsProjectGrant
            self.kmsSignature = kmsSignature
            self.logDrain = logDrain
            self.logs = logs
            self.logsPreset = logsPreset
            self.marketplaceBillingData = marketplaceBillingData
            self.marketplaceExperimentationEdgeConfigData = marketplaceExperimentationEdgeConfigData
            self.marketplaceExperimentationItem = marketplaceExperimentationItem
            self.marketplaceFlexCommit = marketplaceFlexCommit
            self.marketplaceInstallationMember = marketplaceInstallationMember
            self.marketplaceInvoice = marketplaceInvoice
            self.marketplaceSettings = marketplaceSettings
            self.messageboard = messageboard
            self.messageboardChannel = messageboardChannel
            self.messageboardMessage = messageboardMessage
            self.messageboardModeration = messageboardModeration
            self.messageboardReaction = messageboardReaction
            self.messageboardTask = messageboardTask
            self.monitoring = monitoring
            self.monitoringAlert = monitoringAlert
            self.monitoringChart = monitoringChart
            self.monitoringQuery = monitoringQuery
            self.monitoringSettings = monitoringSettings
            self.notificationCustomerBudget = notificationCustomerBudget
            self.notificationDeploymentFailed = notificationDeploymentFailed
            self.notificationDomainConfiguration = notificationDomainConfiguration
            self.notificationDomainExpire = notificationDomainExpire
            self.notificationDomainMoved = notificationDomainMoved
            self.notificationDomainPurchase = notificationDomainPurchase
            self.notificationDomainRenewal = notificationDomainRenewal
            self.notificationDomainTransfer = notificationDomainTransfer
            self.notificationDomainUnverified = notificationDomainUnverified
            self.notificationMonitoringAlert = notificationMonitoringAlert
            self.notificationPaymentFailed = notificationPaymentFailed
            self.notificationPreferences = notificationPreferences
            self.notificationStatementOfReasons = notificationStatementOfReasons
            self.notificationUsageAlert = notificationUsageAlert
            self.oauth2Application = oauth2Application
            self.oauth2Connection = oauth2Connection
            self.observabilityConfiguration = observabilityConfiguration
            self.observabilityData = observabilityData
            self.observabilityFunnel = observabilityFunnel
            self.observabilityNotebook = observabilityNotebook
            self.oidcFederationPolicy = oidcFederationPolicy
            self.onDemandBuild = onDemandBuild
            self.onDemandConcurrency = onDemandConcurrency
            self.openTelemetryEndpoint = openTelemetryEndpoint
            self.optionsAllowlist = optionsAllowlist
            self.organization = organization
            self.organizationAdmin = organizationAdmin
            self.organizationDomain = organizationDomain
            self.organizationMember = organizationMember
            self.organizationTeam = organizationTeam
            self.ownEvent = ownEvent
            self.pageIntegrity = pageIntegrity
            self.passwordProtection = passwordProtection
            self.passwordProtectionInvoiceItem = passwordProtectionInvoiceItem
            self.paymentMethod = paymentMethod
            self.perimeter = perimeter
            self.perimeterLink = perimeterLink
            self.permissions = permissions
            self.postgres = postgres
            self.postgresDatabase = postgresDatabase
            self.postgresDatabasePreview = postgresDatabasePreview
            self.postgresStoreTokenSet = postgresStoreTokenSet
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.privateCloudAccount = privateCloudAccount
            self.privateLinkEndpoint = privateLinkEndpoint
            self.privateNpmUsage = privateNpmUsage
            self.productionAliasProtectionBypass = productionAliasProtectionBypass
            self.productionShareableLink = productionShareableLink
            self.project = project
            self.projectAccessGroup = projectAccessGroup
            self.projectAnalyticsSampling = projectAnalyticsSampling
            self.projectAnalyticsUsage = projectAnalyticsUsage
            self.projectCheck = projectCheck
            self.projectCheckRun = projectCheckRun
            self.projectDeploymentExpiration = projectDeploymentExpiration
            self.projectDeploymentHook = projectDeploymentHook
            self.projectDeploymentProtectionStrict = projectDeploymentProtectionStrict
            self.projectDomain = projectDomain
            self.projectDomainCheckConfig = projectDomainCheckConfig
            self.projectDomainMove = projectDomainMove
            self.projectDomainVerify = projectDomainVerify
            self.projectEnvVars = projectEnvVars
            self.projectEnvVarsProduction = projectEnvVarsProduction
            self.projectEnvVarsUnownedByIntegration = projectEnvVarsUnownedByIntegration
            self.projectEvent = projectEvent
            self.projectFlags = projectFlags
            self.projectFlagsOverride = projectFlagsOverride
            self.projectFlagsOverrideProduction = projectFlagsOverrideProduction
            self.projectFlagsProduction = projectFlagsProduction
            self.projectFlagsSdkKey = projectFlagsSdkKey
            self.projectFromV0 = projectFromV0
            self.projectId = projectId
            self.projectIntegrationConfiguration = projectIntegrationConfiguration
            self.projectLink = projectLink
            self.projectMember = projectMember
            self.projectMonitoring = projectMonitoring
            self.projectOidcToken = projectOidcToken
            self.projectPermissions = projectPermissions
            self.projectProductionBranch = projectProductionBranch
            self.projectProtectionBypass = projectProtectionBypass
            self.projectRollingRelease = projectRollingRelease
            self.projectRoutes = projectRoutes
            self.projectSetting = projectSetting
            self.projectSupportCase = projectSupportCase
            self.projectSupportCaseComment = projectSupportCaseComment
            self.projectTier = projectTier
            self.projectTransfer = projectTransfer
            self.projectTransferIn = projectTransferIn
            self.projectTransferOut = projectTransferOut
            self.projectTransferRequest = projectTransferRequest
            self.projectUsage = projectUsage
            self.proTrialOnboarding = proTrialOnboarding
            self.rateLimit = rateLimit
            self.redis = redis
            self.redisStoreTokenSet = redisStoreTokenSet
            self.remoteCaching = remoteCaching
            self.repository = repository
            self.samlConfig = samlConfig
            self.schedule = schedule
            self.schedulePayload = schedulePayload
            self.schedulePayloadPreview = schedulePayloadPreview
            self.schedulePreview = schedulePreview
            self.seawallConfig = seawallConfig
            self.secret = secret
            self.securityConfig = securityConfig
            self.securityPlusConfiguration = securityPlusConfiguration
            self.sensitiveEnvironmentVariablePolicy = sensitiveEnvironmentVariablePolicy
            self.setting = setting
            self.shareableLink = shareableLink
            self.shareableLinkStrict = shareableLinkStrict
            self.sharedEnvVarConnection = sharedEnvVarConnection
            self.sharedEnvVars = sharedEnvVars
            self.sharedEnvVarsProduction = sharedEnvVarsProduction
            self.skewProtection = skewProtection
            self.space = space
            self.spaceRun = spaceRun
            self.storeIsLocked = storeIsLocked
            self.storeTokenSetSensitive = storeTokenSetSensitive
            self.storeTransfer = storeTransfer
            self.supportCase = supportCase
            self.supportCaseComment = supportCaseComment
            self.team = team
            self.teamAccessRequest = teamAccessRequest
            self.teamFellowMembership = teamFellowMembership
            self.teamGitExclusivity = teamGitExclusivity
            self.teamInvite = teamInvite
            self.teamInviteCode = teamInviteCode
            self.teamInviteLink = teamInviteLink
            self.teamJoin = teamJoin
            self.teamMemberMfaStatus = teamMemberMfaStatus
            self.teamMicrofrontends = teamMicrofrontends
            self.teamOwnMembership = teamOwnMembership
            self.teamOwnMembershipDisconnectSaml = teamOwnMembershipDisconnectSaml
            self.teamSudo = teamSudo
            self.teamTokenInvalidation = teamTokenInvalidation
            self.token = token
            self.toolbarComment = toolbarComment
            self.trustedIps = trustedIps
            self.trustedSources = trustedSources
            self.usage = usage
            self.usageCycle = usageCycle
            self.user = user
            self.userConnection = userConnection
            self.userMfaConfiguration = userMfaConfiguration
            self.userPreference = userPreference
            self.userSudo = userSudo
            self.v0Chat = v0Chat
            self.vcrRepository = vcrRepository
            self.vercelAppInstallation = vercelAppInstallation
            self.vercelAppInstallationRequest = vercelAppInstallationRequest
            self.vercelAuth = vercelAuth
            self.vercelRun = vercelRun
            self.vpcPeeringConnection = vpcPeeringConnection
            self.webAnalytics = webAnalytics
            self.webAnalyticsPlan = webAnalyticsPlan
            self.webAuthn = webAuthn
            self.webhook = webhook
            self.webhookEvent = webhookEvent
            self.workflowRunData = workflowRunData
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case integrationAutomationBypass(VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.IntegrationAutomationBypass)
        indirect case appAutomationBypass(VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AppAutomationBypass)
        indirect case automationBypass(VercelContracts12.V11.Projects.Reply.Create.ProtectionBypass.AutomationBypass)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectionConfig: Hashable, Sendable, JSON.Coded {
        @Named("sandboxUrls")
        public var sandboxUrls: VercelContracts12.V11.Projects.Reply.Create.ProtectionConfig.SandboxUrls?

        public init(sandboxUrls: VercelContracts12.V11.Projects.Reply.Create.ProtectionConfig.SandboxUrls? = nil) {
            self.sandboxUrls = sandboxUrls
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]
        @Named("buildMachine")
        public var buildMachine: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachine?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticTransition?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildQueue?
        @Named("elasticBuildMachine")
        public var elasticBuildMachine: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        public var fluid: Bool?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.FunctionDefaultMemoryType?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineType?

        public init(
            functionDefaultRegions: [String],
            buildMachine: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachine? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineElasticTransition? = nil,
            buildMachineSelection: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineSelection? = nil,
            buildQueue: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildQueue? = nil,
            elasticBuildMachine: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.ElasticBuildMachine? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            fluid: Bool? = nil,
            functionDefaultMemoryType: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.FunctionDefaultMemoryType? = nil,
            functionDefaultTimeout: Double? = nil,
            functionZeroConfigFailover: Bool? = nil,
            isNsnbDisabled: Bool? = nil,
            buildMachineType: VercelContracts12.V11.Projects.Reply.Create.ResourceConfig.BuildMachineType? = nil
        ) {
            self.functionDefaultRegions = functionDefaultRegions
            self.buildMachine = buildMachine
            self.buildMachineElasticLastUpdated = buildMachineElasticLastUpdated
            self.buildMachineElasticReason = buildMachineElasticReason
            self.buildMachineElasticTransition = buildMachineElasticTransition
            self.buildMachineSelection = buildMachineSelection
            self.buildQueue = buildQueue
            self.elasticBuildMachine = elasticBuildMachine
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.enableFunctionsBeta = enableFunctionsBeta
            self.fluid = fluid
            self.functionDefaultMemoryType = functionDefaultMemoryType
            self.functionDefaultTimeout = functionDefaultTimeout
            self.functionZeroConfigFailover = functionZeroConfigFailover
            self.isNsnbDisabled = isNsnbDisabled
            self.buildMachineType = buildMachineType
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackDescription: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var description: String
        public var principal: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            createdAt: Double,
            description: String,
            principal: VercelContracts12.V11.Projects.Reply.Create.RollbackDescription.Principal? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.principal = principal
            self.userId = userId
            self.username = username
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        public var target: String
        @Named("canaryResponseHeader")
        public var canaryResponseHeader: Bool?
        public var stages: [VercelContracts12.V11.Projects.Reply.Create.RollingRelease.Stages]?

        public init(target: String, canaryResponseHeader: Bool? = nil, stages: [VercelContracts12.V11.Projects.Reply.Create.RollingRelease.Stages]? = nil) {
            self.target = target
            self.canaryResponseHeader = canaryResponseHeader
            self.stages = stages
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sandbox: Hashable, Sendable, JSON.Coded {
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts12.V11.Projects.Reply.Create.Sandbox.FailoverRegions]?
        public var region: VercelContracts12.V11.Projects.Reply.Create.Sandbox.Region?

        public init(failoverRegions: [VercelContracts12.V11.Projects.Reply.Create.Sandbox.FailoverRegions]? = nil, region: VercelContracts12.V11.Projects.Reply.Create.Sandbox.Region? = nil) {
            self.failoverRegions = failoverRegions
            self.region = region
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Security: Hashable, Sendable, JSON.Coded {
        @Named("attackModeActiveUntil")
        public var attackModeActiveUntil: Double?
        @Named("attackModeEnabled")
        public var attackModeEnabled: Bool?
        @Named("attackModeUpdatedAt")
        public var attackModeUpdatedAt: Double?
        @Named("botIdEnabled")
        public var botIdEnabled: Bool?
        @Named("botIdRoutes")
        public var botIdRoutes: [VercelContracts12.V11.Projects.Reply.Create.Security.BotIdRoutes]?
        @Named("firewallBypassIps")
        public var firewallBypassIps: [String]?
        @Named("firewallConfigVersion")
        public var firewallConfigVersion: Double?
        @Named("firewallEnabled")
        public var firewallEnabled: Bool?
        @Named("firewallSeawallEnabled")
        public var firewallSeawallEnabled: Bool?
        @Named("firewallUpdatedAt")
        public var firewallUpdatedAt: Double?
        @Named("ja3Enabled")
        public var ja3Enabled: Bool?
        @Named("ja4Enabled")
        public var ja4Enabled: Bool?
        public var logHeaders: VercelContracts12.V11.Projects.Reply.Create.Security.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules?
        @Named("pageIntegrityEnabled")
        public var pageIntegrityEnabled: Bool?
        public var rulesets: [String: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets]?

        public init(
            attackModeActiveUntil: Double? = nil,
            attackModeEnabled: Bool? = nil,
            attackModeUpdatedAt: Double? = nil,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts12.V11.Projects.Reply.Create.Security.BotIdRoutes]? = nil,
            firewallBypassIps: [String]? = nil,
            firewallConfigVersion: Double? = nil,
            firewallEnabled: Bool? = nil,
            firewallSeawallEnabled: Bool? = nil,
            firewallUpdatedAt: Double? = nil,
            ja3Enabled: Bool? = nil,
            ja4Enabled: Bool? = nil,
            logHeaders: VercelContracts12.V11.Projects.Reply.Create.Security.LogHeaders? = nil,
            managedRules: VercelContracts12.V11.Projects.Reply.Create.Security.ManagedRules? = nil,
            pageIntegrityEnabled: Bool? = nil,
            rulesets: [String: VercelContracts12.V11.Projects.Reply.Create.Security.Rulesets]? = nil
        ) {
            self.attackModeActiveUntil = attackModeActiveUntil
            self.attackModeEnabled = attackModeEnabled
            self.attackModeUpdatedAt = attackModeUpdatedAt
            self.botIdEnabled = botIdEnabled
            self.botIdRoutes = botIdRoutes
            self.firewallBypassIps = firewallBypassIps
            self.firewallConfigVersion = firewallConfigVersion
            self.firewallEnabled = firewallEnabled
            self.firewallSeawallEnabled = firewallSeawallEnabled
            self.firewallUpdatedAt = firewallUpdatedAt
            self.ja3Enabled = ja3Enabled
            self.ja4Enabled = ja4Enabled
            self.logHeaders = logHeaders
            self.managedRules = managedRules
            self.pageIntegrityEnabled = pageIntegrityEnabled
            self.rulesets = rulesets
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Services: Hashable, Sendable, JSON.Coded {
        @Named("serviceName")
        public var serviceName: String
        public var framework: VercelContracts12.V11.Projects.Reply.Create.Services.Framework?
        public var runtime: String?
        @Named("serviceType")
        public var serviceType: VercelContracts12.V11.Projects.Reply.Create.Services.ServiceType?

        public init(
            serviceName: String,
            framework: VercelContracts12.V11.Projects.Reply.Create.Services.Framework? = nil,
            runtime: String? = nil,
            serviceType: VercelContracts12.V11.Projects.Reply.Create.Services.ServiceType? = nil
        ) {
            self.serviceName = serviceName
            self.framework = framework
            self.runtime = runtime
            self.serviceType = serviceType
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeedInsights: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("dataReceivedAt")
        public var dataReceivedAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("enabledAt")
        public var enabledAt: Double?
        @Named("hasData")
        public var hasData: Bool?
        @Named("paidAt")
        public var paidAt: Double?

        public init(id: String, canceledAt: Double? = nil, dataReceivedAt: Double? = nil, disabledAt: Double? = nil, enabledAt: Double? = nil, hasData: Bool? = nil, paidAt: Double? = nil) {
            self.id = id
            self.canceledAt = canceledAt
            self.dataReceivedAt = dataReceivedAt
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.hasData = hasData
            self.paidAt = paidAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts12.V11.Projects.Reply.Create.SsoProtection.DeploymentType
        @Named("april2026SecurityIncidentMigrationAppliedFrom")
        public var april2026SecurityIncidentMigrationAppliedFrom: VercelContracts12.V11.Projects.Reply.Create.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom?
        @Named("cve55182MigrationAppliedFrom")
        public var cve55182MigrationAppliedFrom: VercelContracts12.V11.Projects.Reply.Create.SsoProtection.Cve55182MigrationAppliedFrom?

        public init(
            deploymentType: VercelContracts12.V11.Projects.Reply.Create.SsoProtection.DeploymentType,
            april2026SecurityIncidentMigrationAppliedFrom: VercelContracts12.V11.Projects.Reply.Create.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom? = nil,
            cve55182MigrationAppliedFrom: VercelContracts12.V11.Projects.Reply.Create.SsoProtection.Cve55182MigrationAppliedFrom? = nil
        ) {
            self.deploymentType = deploymentType
            self.april2026SecurityIncidentMigrationAppliedFrom = april2026SecurityIncidentMigrationAppliedFrom
            self.cve55182MigrationAppliedFrom = cve55182MigrationAppliedFrom
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticIps: Hashable, Sendable, JSON.Coded {
        public var builds: Bool
        public var enabled: Bool
        public var regions: [String]

        public init(builds: Bool, enabled: Bool, regions: [String]) {
            self.builds = builds
            self.enabled = enabled
            self.regions = regions
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdIn")
        public var createdIn: String
        @Named("deploymentHostname")
        public var deploymentHostname: String
        public var id: String
        public var name: String
        public var plan: VercelContracts12.V11.Projects.Reply.Create.Targets.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts12.V11.Projects.Reply.Create.Targets.ReadyState
        public let type: VercelContracts12.V11.Projects.Reply.Create.Targets.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.Targets.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts12.V11.Projects.Reply.Create.Targets.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts12.V11.Projects.Reply.Create.Targets.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts12.V11.Projects.Reply.Create.Targets.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts12.V11.Projects.Reply.Create.Targets.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.Targets.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts12.V11.Projects.Reply.Create.Targets.ReadySubstate?
        @Named("requestedAt")
        public var requestedAt: Double?
        public var target: String?
        @Named("teamId")
        public var teamId: String?
        @Named("userId")
        public var userId: String?
        @Named("withCache")
        public var withCache: Bool?

        @inline(never)
        public init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts12.V11.Projects.Reply.Create.Targets.Plan,
            private: Bool,
            readyState: VercelContracts12.V11.Projects.Reply.Create.Targets.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.Targets.AliasAssigned? = nil,
            aliasError: VercelContracts12.V11.Projects.Reply.Create.Targets.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts12.V11.Projects.Reply.Create.Targets.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts12.V11.Projects.Reply.Create.Targets.Builds]? = nil,
            checksConclusion: VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksConclusion? = nil,
            checksState: VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts12.V11.Projects.Reply.Create.Targets.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.Targets.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts12.V11.Projects.Reply.Create.Targets.ReadySubstate? = nil,
            requestedAt: Double? = nil,
            target: String? = nil,
            teamId: String? = nil,
            userId: String? = nil,
            withCache: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
            self.type = .lambdas
        }

        private init(
            createdAt: Double,
            createdIn: String,
            deploymentHostname: String,
            id: String,
            name: String,
            plan: VercelContracts12.V11.Projects.Reply.Create.Targets.Plan,
            private: Bool,
            readyState: VercelContracts12.V11.Projects.Reply.Create.Targets.ReadyState,
            type: VercelContracts12.V11.Projects.Reply.Create.Targets.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts12.V11.Projects.Reply.Create.Targets.AliasAssigned?,
            aliasError: VercelContracts12.V11.Projects.Reply.Create.Targets.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts12.V11.Projects.Reply.Create.Targets.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts12.V11.Projects.Reply.Create.Targets.Builds]?,
            checksConclusion: VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksConclusion?,
            checksState: VercelContracts12.V11.Projects.Reply.Create.Targets.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts12.V11.Projects.Reply.Create.Targets.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts12.V11.Projects.Reply.Create.Targets.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts12.V11.Projects.Reply.Create.Targets.ReadySubstate?,
            requestedAt: Double?,
            target: String?,
            teamId: String?,
            userId: String?,
            withCache: Bool?
        ) {
            self.createdAt = createdAt
            self.createdIn = createdIn
            self.deploymentHostname = deploymentHostname
            self.id = id
            self.name = name
            self.plan = plan
            self.`private` = `private`
            self.readyState = readyState
            self.type = type
            self.url = url
            self.alias = alias
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.aliasFinal = aliasFinal
            self.automaticAliases = automaticAliases
            self.branchMatcher = branchMatcher
            self.buildingAt = buildingAt
            self.builds = builds
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.creator = creator
            self.deletedAt = deletedAt
            self.forced = forced
            self.meta = meta
            self.monorepoManager = monorepoManager
            self.oidcTokenClaims = oidcTokenClaims
            self.previewCommentsEnabled = previewCommentsEnabled
            self.readyAt = readyAt
            self.readySubstate = readySubstate
            self.requestedAt = requestedAt
            self.target = target
            self.teamId = teamId
            self.userId = userId
            self.withCache = withCache
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case priority
        case other(String)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracing: Hashable, Sendable, JSON.Coded {
        public var domains: String?
        @Named("ignorePaths")
        public var ignorePaths: [String]?
        @Named("samplingRules")
        public var samplingRules: [VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules]?

        public init(domains: String? = nil, ignorePaths: [String]? = nil, samplingRules: [VercelContracts12.V11.Projects.Reply.Create.Tracing.SamplingRules]? = nil) {
            self.domains = domains
            self.ignorePaths = ignorePaths
            self.samplingRules = samplingRules
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded {
        indirect case addresses(VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Addresses)
        indirect case object(VercelContracts12.V11.Projects.Reply.Create.TrustedIps.Object)
        case other(JSON)
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        @Named("oidcProviders")
        public var oidcProviders: [String: [VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders]]?
        public var projects: [String: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects]?

        public init(
            enableVercelCiSameRepository: Bool? = nil,
            oidcProviders: [String: [VercelContracts12.V11.Projects.Reply.Create.TrustedSources.OidcProviders]]? = nil,
            projects: [String: VercelContracts12.V11.Projects.Reply.Create.TrustedSources.Projects]? = nil
        ) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.oidcProviders = oidcProviders
            self.projects = projects
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageStatus: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts12.V11.Projects.Reply.Create.UsageStatus.Kind
        @Named("bypassThrottleUntil")
        public var bypassThrottleUntil: Double?
        @Named("exceededAllowanceUntil")
        public var exceededAllowanceUntil: Double?
        @Named("teamThrottled")
        public var teamThrottled: Bool?
        public var throttled: Bool?

        public init(bypassThrottleUntil: Double? = nil, exceededAllowanceUntil: Double? = nil, teamThrottled: Bool? = nil, throttled: Bool? = nil) {
            self.bypassThrottleUntil = bypassThrottleUntil
            self.exceededAllowanceUntil = exceededAllowanceUntil
            self.teamThrottled = teamThrottled
            self.throttled = throttled
            self.kind = .flat
        }

        private init(kind: VercelContracts12.V11.Projects.Reply.Create.UsageStatus.Kind, bypassThrottleUntil: Double?, exceededAllowanceUntil: Double?, teamThrottled: Bool?, throttled: Bool?) {
            self.kind = kind
            self.bypassThrottleUntil = bypassThrottleUntil
            self.exceededAllowanceUntil = exceededAllowanceUntil
            self.teamThrottled = teamThrottled
            self.throttled = throttled
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelFlags: Hashable, Sendable, JSON.Coded {
        @Named("enabledAt")
        public var enabledAt: Double?

        public init(enabledAt: Double? = nil) {
            self.enabledAt = enabledAt
        }
    }
}

extension VercelContracts12.V11.Projects.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAnalytics: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("canceledAt")
        public var canceledAt: Double?
        @Named("disabledAt")
        public var disabledAt: Double?
        @Named("enabledAt")
        public var enabledAt: Double?
        @Named("hasData")
        public var hasData: Bool?

        public init(id: String, canceledAt: Double? = nil, disabledAt: Double? = nil, enabledAt: Double? = nil, hasData: Bool? = nil) {
            self.id = id
            self.canceledAt = canceledAt
            self.disabledAt = disabledAt
            self.enabledAt = enabledAt
            self.hasData = hasData
        }
    }
}
