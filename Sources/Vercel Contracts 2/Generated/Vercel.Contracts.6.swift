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

extension VercelContracts2.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Microfrontends: Microfrontends.Interface, Sendable {
        public protocol Interface {
            func update(
                idOrName: String,
                _ query: VercelContracts2.V1.Projects.Microfrontends.Request.UpdateQuery,
                _ request: VercelContracts2.V1.Projects.Microfrontends.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts2.V1.Projects.Microfrontends.Reply.Update
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends: HTTP.Interface {}

extension VercelContracts2.V1.Projects.Microfrontends.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.idOrName
        "microfrontends"
        HTTP.Query.form(VercelContracts2.V1.Projects.Microfrontends.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.Projects.Microfrontends.Request.Update.self)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends {
    public enum Reply {}
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var alias: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias]
        @Named("defaultResourceConfig")
        public var defaultResourceConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig
        @Named("deploymentExpiration")
        public var deploymentExpiration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentExpiration
        @Named("directoryListing")
        public var directoryListing: Bool
        public var id: String
        public var name: String
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.NodeVersion
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig
        public var analytics: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Analytics?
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
        public var blobs: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Blobs?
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
        public var connectConfigurations: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations]?
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator?
        public var crons: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Crons?
        @Named("customEnvironments")
        public var customEnvironments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments]?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("dataCache")
        public var dataCache: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DataCache?
        @Named("deploymentPolicy")
        public var deploymentPolicy: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy?
        @Named("devCommand")
        public var devCommand: String?
        @Named("dismissedToasts")
        public var dismissedToasts: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts]?
        @Named("enableAffectedProjectsDeployments")
        public var enableAffectedProjectsDeployments: Bool?
        @Named("enableExternalRewriteCaching")
        public var enableExternalRewriteCaching: Bool?
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Bool?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Bool?
        public var env: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env]?
        public var expiration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration?
        public var features: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Features?
        public var framework: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Framework?
        @Named("gitComments")
        public var gitComments: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitComments?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitLFS")
        public var gitLfs: Bool?
        @Named("gitProviderOptions")
        public var gitProviderOptions: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions?
        @Named("hasActiveBranches")
        public var hasActiveBranches: Bool?
        @Named("hasDeployments")
        public var hasDeployments: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("internalRoutes")
        public var internalRoutes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes]?
        @Named("ipBuckets")
        public var ipBuckets: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.IpBuckets]?
        public var jobs: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs?
        @Named("lastAliasRequest")
        public var lastAliasRequest: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest?
        @Named("lastRollbackTarget")
        public var lastRollbackTarget: JSON?
        @Named("latestDeployments")
        public var latestDeployments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments]?
        public var link: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link?
        public var live: Bool?
        public var microfrontends: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OidcTokenConfig?
        @Named("optionsAllowlist")
        public var optionsAllowlist: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OptionsAllowlist?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        public var passport: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Passport?
        @Named("passwordProtection")
        public var passwordProtection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.PasswordProtection?
        public var paused: Bool?
        public var permissions: Vercel.Indirect<VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions>?
        @Named("previewDeploymentsDisabled")
        public var previewDeploymentsDisabled: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("productionDeploymentsFastLane")
        public var productionDeploymentsFastLane: Bool?
        @Named("protectedSourcemaps")
        public var protectedSourcemaps: Bool?
        @Named("protectionBypass")
        public var protectionBypass: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass]?
        @Named("protectionConfig")
        public var protectionConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionConfig?
        @Named("rollbackDescription")
        public var rollbackDescription: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription?
        @Named("rollingRelease")
        public var rollingRelease: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollingRelease?
        @Named("rootDirectory")
        public var rootDirectory: String?
        public var sandbox: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox?
        public var security: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security?
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String?
        @Named("serverlessFunctionZeroConfigFailover")
        public var serverlessFunctionZeroConfigFailover: Bool?
        public var services: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services]?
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
        public var speedInsights: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SpeedInsights?
        @Named("ssoProtection")
        public var ssoProtection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection?
        @Named("staticIps")
        public var staticIps: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.StaticIps?
        public var targets: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets]?
        public var tier: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tier?
        public var tracing: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing?
        @Named("transferCompletedAt")
        public var transferCompletedAt: Double?
        @Named("transferredFromAccountId")
        public var transferredFromAccountId: String?
        @Named("transferStartedAt")
        public var transferStartedAt: Double?
        @Named("transferToAccountId")
        public var transferToAccountId: String?
        @Named("trustedIps")
        public var trustedIps: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps?
        @Named("trustedSources")
        public var trustedSources: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("usageStatus")
        public var usageStatus: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.UsageStatus?
        public var v0: Bool?
        @Named("v0Created")
        public var v0Created: Bool?
        @Named("vercelFlags")
        public var vercelFlags: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.VercelFlags?
        @Named("webAnalytics")
        public var webAnalytics: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.WebAnalytics?

        @inline(never)
        public init(
            accountId: String,
            alias: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias],
            defaultResourceConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig,
            deploymentExpiration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentExpiration,
            directoryListing: Bool,
            id: String,
            name: String,
            nodeVersion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.NodeVersion,
            resourceConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig,
            analytics: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Analytics? = nil,
            appliedCve55182Migration: Bool? = nil,
            autoAssignCustomDomains: Bool? = nil,
            autoAssignCustomDomainsUpdatedBy: String? = nil,
            autoExposeSystemEnvs: Bool? = nil,
            avatar: String? = nil,
            avatarDarkMode: String? = nil,
            blobs: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Blobs? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            concurrencyBucketName: String? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            connectConfigurations: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations]? = nil,
            createdAt: Double? = nil,
            creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator? = nil,
            crons: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Crons? = nil,
            customEnvironments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments]? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            dataCache: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DataCache? = nil,
            deploymentPolicy: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy? = nil,
            devCommand: String? = nil,
            dismissedToasts: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts]? = nil,
            enableAffectedProjectsDeployments: Bool? = nil,
            enableExternalRewriteCaching: Bool? = nil,
            enablePreviewFeedback: Bool? = nil,
            enableProductionFeedback: Bool? = nil,
            env: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env]? = nil,
            expiration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration? = nil,
            features: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Features? = nil,
            framework: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Framework? = nil,
            gitComments: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            gitProviderOptions: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions? = nil,
            hasActiveBranches: Bool? = nil,
            hasDeployments: Bool? = nil,
            installCommand: String? = nil,
            internalRoutes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes]? = nil,
            ipBuckets: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.IpBuckets]? = nil,
            jobs: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs? = nil,
            lastAliasRequest: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest? = nil,
            lastRollbackTarget: JSON? = nil,
            latestDeployments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments]? = nil,
            link: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link? = nil,
            live: Bool? = nil,
            microfrontends: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends? = nil,
            oidcTokenConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OidcTokenConfig? = nil,
            optionsAllowlist: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OptionsAllowlist? = nil,
            outputDirectory: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passport: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Passport? = nil,
            passwordProtection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.PasswordProtection? = nil,
            paused: Bool? = nil,
            permissions: Vercel.Indirect<VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions>? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            productionDeploymentsFastLane: Bool? = nil,
            protectedSourcemaps: Bool? = nil,
            protectionBypass: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass]? = nil,
            protectionConfig: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionConfig? = nil,
            rollbackDescription: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription? = nil,
            rollingRelease: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollingRelease? = nil,
            rootDirectory: String? = nil,
            sandbox: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox? = nil,
            security: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security? = nil,
            serverlessFunctionRegion: String? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            services: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services]? = nil,
            skewProtectionAllowedDomains: [String]? = nil,
            skewProtectionBoundaryAt: Double? = nil,
            skewProtectionMaxAge: Double? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            speedInsights: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SpeedInsights? = nil,
            ssoProtection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection? = nil,
            staticIps: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.StaticIps? = nil,
            targets: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets]? = nil,
            tier: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tier? = nil,
            tracing: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing? = nil,
            transferCompletedAt: Double? = nil,
            transferredFromAccountId: String? = nil,
            transferStartedAt: Double? = nil,
            transferToAccountId: String? = nil,
            trustedIps: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps? = nil,
            trustedSources: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources? = nil,
            updatedAt: Double? = nil,
            usageStatus: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.UsageStatus? = nil,
            v0: Bool? = nil,
            v0Created: Bool? = nil,
            vercelFlags: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.VercelFlags? = nil,
            webAnalytics: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.WebAnalytics? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.ConfiguredBy {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.AliasAssigned {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.BranchMatcher.TypeValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksConclusion {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksState {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Plan {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadyState {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadySubstate {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Environment {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Target {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias {
    public enum ConfiguredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case cname
        case dns01
        case http
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias {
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
        public var plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadyState
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadySubstate?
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
            plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Plan,
            private: Bool,
            readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.AliasAssigned? = nil,
            aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Builds]? = nil,
            checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksConclusion? = nil,
            checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadySubstate? = nil,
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
            plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Plan,
            private: Bool,
            readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadyState,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.AliasAssigned?,
            aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Builds]?,
            checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksConclusion?,
            checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment.ReadySubstate?,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId.Choice {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations {
    public enum EnvId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId.Choice)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.coder.json(value)
                case .integration(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.AppValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.TypeValue

        public init(app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.AppValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.IntegrationValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.TypeValue

        public init(integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.IntegrationValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User {
    public enum Via: Hashable, Sendable, JSON.Coded {
        indirect case app(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.App)
        indirect case integration(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via.Integration)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") { return .project(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("app") { return .app(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("system") { return .system(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.System.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.coder.json(value)
                case .project(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.coder.json(value)
                case .app(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.coder.json(value)
                case .integration(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.coder.json(value)
                case .system(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator {
    @Coded(keys: .snake)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.TypeValue
        public var user: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.UserValue
        public var via: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via?

        public init(user: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.UserValue, via: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via? = nil) {
            self.user = user
            self.via = via
            self.type = .user
        }

        private init(
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.TypeValue,
            user: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.UserValue,
            via: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User.Via?
        ) {
            self.type = type
            self.user = user
            self.via = via
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var project: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.ProjectValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.TypeValue

        public init(project: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.ProjectValue) {
            self.project = project
            self.type = .project
        }

        private init(
            project: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.ProjectValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project.TypeValue
        ) {
            self.project = project
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.AppValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.TypeValue

        public init(app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.AppValue, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App.TypeValue) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.IntegrationValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.TypeValue

        public init(integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.IntegrationValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.System.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Crons {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.BranchMatcher.TypeValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.Domains {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.TypeValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments {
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
        public var verification: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.Domains.Verification]?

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
            verification: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.Domains.Verification]? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachine.Architecture {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticReason {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticTransition.Direction {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case upgrade
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineSelection {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildQueue.Configuration {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Standard.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Standard {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Enhanced {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enhanced
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2 {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _14Cpu28Gb = "14cpu-28gb"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Turbo {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turbo
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["label"] == .string("standard") {
                    return .standard(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("enhanced") {
                    return .enhanced(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("14cpu-28gb") {
                    return ._14Cpu28Gb(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("turbo") {
                    return .turbo(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standard(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Standard.coder.json(value)
                case .enhanced(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Enhanced.coder.json(value)
                case ._14Cpu28Gb(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.json(value)
                case .turbo(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Turbo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standard: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Standard.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .standard
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Standard.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enhanced: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .enhanced
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Enhanced.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _14Cpu28Gb2: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = ._14Cpu28Gb
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turbo: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .turbo
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Turbo.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.FunctionDefaultMemoryType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        @Named("algorithmVersion")
        public var algorithmVersion: String
        public var at: Double
        public var direction: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticTransition.Direction

        public init(algorithmVersion: String, at: Double, direction: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticTransition.Direction) {
            self.algorithmVersion = algorithmVersion
            self.at = at
            self.direction = direction
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
    public enum ElasticBuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case standard(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Standard)
        indirect case enhanced(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Enhanced)
        indirect case _14Cpu28Gb(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine._14Cpu28Gb2)
        indirect case turbo(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine.Turbo)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.Target {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.Target
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue

        public init(target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.Target,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Sources {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.System)
        indirect case custom(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.Target {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.Target
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.TypeValue

        public init(target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.Target,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System.TypeValue
        ) {
            self.target = target
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        @Named("environmentId")
        public var environmentId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.Custom.TypeValue

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(environmentId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.Custom.TypeValue) {
            self.environmentId = environmentId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Org.Provider {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Org {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Gitlab.Provider {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Gitlab {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gitlab") {
                    return .gitlab(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Gitlab.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["org", "provider"]) {
                    return .org(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Org.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Org.coder.json(value)
                case .gitlab(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Gitlab.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var org: String
        public var provider: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Org.Provider
        public var repo: String?

        public init(org: String, provider: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Org.Provider, repo: String? = nil) {
            self.org = org
            self.provider = provider
            self.repo = repo
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public let provider: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Gitlab.Provider
        public var project: String?

        public init(namespace: String, project: String? = nil) {
            self.namespace = namespace
            self.project = project
            self.provider = .gitlab
        }

        private init(namespace: String, provider: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Gitlab.Provider, project: String?) {
            self.namespace = namespace
            self.provider = provider
            self.project = project
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.System)
        indirect case custom(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources {
    public enum Sources: Hashable, Sendable, JSON.Coded {
        indirect case org(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Org)
        indirect case gitlab(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources.Gitlab)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments]
        public var sources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Environments],
            sources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitSources: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments]
        public var sources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Environments],
            sources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.CurrentValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.PreviousValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object {
    public enum CurrentValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object {
    public enum PreviousValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["currentValue", "previousValue"]) {
                    return .object(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.coder.parse(json: json))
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
                case .object(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("currentValue")
        public var currentValue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.CurrentValue
        @Named("previousValue")
        public var previousValue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.PreviousValue

        public init(
            currentValue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.CurrentValue,
            previousValue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object.PreviousValue
        ) {
            self.currentValue = currentValue
            self.previousValue = previousValue
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accept
        case cancel
        case delete
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case object(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisUrl = "redis-url"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiUrl = "redis-rest-api-url"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiToken = "redis-rest-api-token"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiReadOnlyToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiReadOnlyToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redisRestApiReadOnlyToken = "redis-rest-api-read-only-token"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobReadWriteToken.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobReadWriteToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobReadWriteToken = "blob-read-write-token"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobStoreId.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobStoreId {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobStoreId = "blob-store-id"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobWebhookPublicKey.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobWebhookPublicKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blobWebhookPublicKey = "blob-webhook-public-key"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrl = "postgres-url"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNonPooling.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNonPooling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNonPooling = "postgres-url-non-pooling"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPrismaUrl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPrismaUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPrismaUrl = "postgres-prisma-url"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUser.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUser = "postgres-user"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresHost = "postgres-host"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPassword.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPassword {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresPassword = "postgres-password"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresDatabase.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresDatabase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresDatabase = "postgres-database"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNoSsl.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNoSsl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgresUrlNoSsl = "postgres-url-no-ssl"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.IntegrationStoreSecret.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.IntegrationStoreSecret {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationStoreSecret = "integration-store-secret"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.FlagsConnectionString.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.FlagsConnectionString {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsConnectionString = "flags-connection-string"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("integration-store-secret") {
                    return .integrationStoreSecret(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.IntegrationStoreSecret.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-url") {
                    return .redisUrl(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-url") {
                    return .redisRestApiUrl(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-token") {
                    return .redisRestApiToken(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("redis-rest-api-read-only-token") {
                    return .redisRestApiReadOnlyToken(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiReadOnlyToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-read-write-token") {
                    return .blobReadWriteToken(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobReadWriteToken.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-store-id") {
                    return .blobStoreId(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobStoreId.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("blob-webhook-public-key") {
                    return .blobWebhookPublicKey(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobWebhookPublicKey.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url") {
                    return .postgresUrl(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-non-pooling") {
                    return .postgresUrlNonPooling(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNonPooling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-prisma-url") {
                    return .postgresPrismaUrl(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPrismaUrl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-user") {
                    return .postgresUser(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-host") {
                    return .postgresHost(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-password") {
                    return .postgresPassword(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPassword.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-database") {
                    return .postgresDatabase(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresDatabase.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("postgres-url-no-ssl") {
                    return .postgresUrlNoSsl(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNoSsl.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("flags-connection-string") {
                    return .flagsConnectionString(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.FlagsConnectionString.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .redisUrl(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisUrl.coder.json(value)
                case .redisRestApiUrl(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiUrl.coder.json(value)
                case .redisRestApiToken(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiToken.coder.json(value)
                case .redisRestApiReadOnlyToken(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiReadOnlyToken.coder.json(value)
                case .blobReadWriteToken(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobReadWriteToken.coder.json(value)
                case .blobStoreId(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobStoreId.coder.json(value)
                case .blobWebhookPublicKey(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobWebhookPublicKey.coder.json(value)
                case .postgresUrl(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrl.coder.json(value)
                case .postgresUrlNonPooling(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNonPooling.coder.json(value)
                case .postgresPrismaUrl(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPrismaUrl.coder.json(value)
                case .postgresUser(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUser.coder.json(value)
                case .postgresHost(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresHost.coder.json(value)
                case .postgresPassword(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPassword.coder.json(value)
                case .postgresDatabase(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresDatabase.coder.json(value)
                case .postgresUrlNoSsl(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNoSsl.coder.json(value)
                case .integrationStoreSecret(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.IntegrationStoreSecret.coder.json(value)
                case .flagsConnectionString(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.FlagsConnectionString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisUrl
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiUrl
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiToken
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedisRestApiReadOnlyToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiReadOnlyToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .redisRestApiReadOnlyToken
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiReadOnlyToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobReadWriteToken: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobReadWriteToken.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobReadWriteToken
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobReadWriteToken.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobStoreId: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobStoreId.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobStoreId
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobStoreId.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlobWebhookPublicKey: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobWebhookPublicKey.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .blobWebhookPublicKey
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobWebhookPublicKey.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrl
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNonPooling: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNonPooling.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNonPooling
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNonPooling.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPrismaUrl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPrismaUrl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPrismaUrl
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPrismaUrl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUser: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUser.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUser
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUser.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresHost: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresHost.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresHost
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresHost.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresPassword: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPassword.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresPassword
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPassword.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresDatabase: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresDatabase.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresDatabase
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresDatabase.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostgresUrlNoSsl: Hashable, Sendable, JSON.Coded {
        @Named("storeId")
        public var storeId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNoSsl.TypeValue

        public init(storeId: String) {
            self.storeId = storeId
            self.type = .postgresUrlNoSsl
        }

        private init(storeId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNoSsl.TypeValue) {
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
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
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.IntegrationStoreSecret.TypeValue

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
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.IntegrationStoreSecret.TypeValue
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.integrationProductId = integrationProductId
            self.storeId = storeId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagsConnectionString: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.FlagsConnectionString.TypeValue

        public init(projectId: String) {
            self.projectId = projectId
            self.type = .flagsConnectionString
        }

        private init(projectId: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.FlagsConnectionString.TypeValue) {
            self.projectId = projectId
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.InternalContentHint.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.InternalContentHint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagsSecret = "flags-secret"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.List {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.Choice {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("development"), .string("preview"), .string("production")].contains(json) {
                    return .choice(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.List.coder).json(value)
                case .choice(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.TypeValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Visibility {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env {
    public enum ContentHint: Hashable, Sendable, JSON.Coded {
        indirect case redisUrl(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisUrl)
        indirect case redisRestApiUrl(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiUrl)
        indirect case redisRestApiToken(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiToken)
        indirect case redisRestApiReadOnlyToken(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.RedisRestApiReadOnlyToken)
        indirect case blobReadWriteToken(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobReadWriteToken)
        indirect case blobStoreId(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobStoreId)
        indirect case blobWebhookPublicKey(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.BlobWebhookPublicKey)
        indirect case postgresUrl(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrl)
        indirect case postgresUrlNonPooling(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNonPooling)
        indirect case postgresPrismaUrl(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPrismaUrl)
        indirect case postgresUser(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUser)
        indirect case postgresHost(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresHost)
        indirect case postgresPassword(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresPassword)
        indirect case postgresDatabase(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresDatabase)
        indirect case postgresUrlNoSsl(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.PostgresUrlNoSsl)
        indirect case integrationStoreSecret(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.IntegrationStoreSecret)
        indirect case flagsConnectionString(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint.FlagsConnectionString)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternalContentHint: Hashable, Sendable, JSON.Coded {
        @Named("encryptedValue")
        public var encryptedValue: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.InternalContentHint.TypeValue

        public init(encryptedValue: String) {
            self.encryptedValue = encryptedValue
            self.type = .flagsSecret
        }

        private init(encryptedValue: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.InternalContentHint.TypeValue) {
            self.encryptedValue = encryptedValue
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env {
    public enum Target: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.List])
        indirect case choice(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target.Choice)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encrypted
        case plain
        case secret
        case sensitive
        case system
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case config
        case secret
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["lockedAt", "lockedBy"]) {
                    return .lockedAt(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration.LockedAt.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["expiresAt"]) { return .expiresAt(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration.ExpiresAt.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .expiresAt(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration.ExpiresAt.coder.json(value)
                case .lockedAt(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration.LockedAt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAt: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Double

        public init(expiresAt: Double) {
            self.expiresAt = expiresAt
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Framework {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions.CreateDeployments {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions {
    public enum CreateDeployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.Key {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header {
    public enum Key: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case xVercelIpCountry = "x-vercel-ip-country"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var eq: String

        public init(eq: String) {
            self.eq = eq
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case host
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var eq: String

        public init(eq: String) {
            self.eq = eq
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["key"] == .string("x-vercel-ip-country") && json["type"] == .string("header") {
                    return .header(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("host") {
                    return .host(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .header(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.coder.json(value)
                case .host(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Header: Hashable, Sendable, JSON.Coded {
        public let key: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.Key
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.TypeValue
        public var value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.Value

        public init(value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.Value) {
            self.value = value
            self.key = .xVercelIpCountry
            self.type = .header
        }

        private init(
            key: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.Key,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.TypeValue,
            value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header.Value
        ) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Host: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.TypeValue
        public var value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.Value

        public init(value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.Value) {
            self.value = value
            self.type = .host
        }

        private init(
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.TypeValue,
            value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host.Value
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.Mitigate.Action {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.Mitigate {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blockLegalCwc = "block_legal_cwc"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has {
    public enum HasValue: Hashable, Sendable, JSON.Coded {
        indirect case header(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Header)
        indirect case host(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue.Host)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public let action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.Mitigate.Action

        public init() {
            self.action = .blockLegalCwc
        }

        private init(action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.Mitigate.Action) {
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["src", "status"]) { return .status(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Status.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["has", "mitigate"]) { return .has(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .status(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Status.coder.json(value)
                case .has(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Has: Hashable, Sendable, JSON.Coded {
        public var has: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue]
        public var mitigate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.Mitigate
        public var src: String?

        public init(
            has: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.HasValue],
            mitigate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has.Mitigate,
            src: String? = nil
        ) {
            self.has = has
            self.mitigate = mitigate
            self.src = src
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagDefinitionsPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthCheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lint: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MfeConfigPresent: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Typecheck: Hashable, Sendable, JSON.Coded {
        public var targets: [String]

        public init(targets: [String]) {
            self.targets = targets
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest.JobStatus {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest.TypeValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case inProgress
        case pending
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promote
        case rollback
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.AliasAssigned {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.BranchMatcher.TypeValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksConclusion {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksState {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Plan {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadyState {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadySubstate {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0 {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v0
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") { return .bitbucket(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vercel") { return .vercel(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("v0") { return .v0(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    return .githubCustomHost(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") {
                    return .githubLimited(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.coder.json(value)
                case .githubLimited(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.coder.json(value)
                case .githubCustomHost(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.coder.json(value)
                case .gitlab(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.coder.json(value)
                case .bitbucket(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.coder.json(value)
                case .vercel(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.coder.json(value)
                case .v0(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.TypeValue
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.TypeValue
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var host: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.TypeValue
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.DeployHooks],
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.DeployHooks]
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
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("projectOwnerId")
        public var projectOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.DeployHooks],
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var name: String
        public var owner: String
        @Named("productionBranch")
        public var productionBranch: String
        public var slug: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.TypeValue
        public var uuid: String
        @Named("workspaceUuid")
        public var workspaceUuid: String
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.DeployHooks],
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V0: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.DeployHooks]
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.DeployHooks],
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.DeployHooks]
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
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
        @Named("deployHooks")
        public var deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.DeployHooks]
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
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.TypeValue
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.DeployHooks],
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
            deployHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.DeployHooks],
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.Enabled {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.IsDefaultApp {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object {
    public enum IsDefaultApp: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.DoNotInheritDefaultAppManagedRules {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object2.Enabled {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object2 {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) && json["isDefaultApp"] == .bool(true) {
                    return .object(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.coder.parse(json: json))
                }
                if json.isObject && json["enabled"] == .bool(true) {
                    return .doNotInheritDefaultAppManagedRules(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.parse(json: json))
                }
                if json.isObject && json["enabled"] == .bool(false) { return .object2(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.coder.json(value)
                case .doNotInheritDefaultAppManagedRules(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.json(value)
                case .object2(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("isDefaultApp")
        public let isDefaultApp: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.IsDefaultApp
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
            enabled: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.Enabled,
            groupIds: [String],
            isDefaultApp: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object.IsDefaultApp,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoNotInheritDefaultAppManagedRules: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled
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
            enabled: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object2.Enabled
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

        private init(enabled: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object2.Enabled, groupIds: [JSON], updatedAt: Double, freeProjectForLegacyLimits: Bool?) {
            self.enabled = enabled
            self.groupIds = groupIds
            self.updatedAt = updatedAt
            self.freeProjectForLegacyLimits = freeProjectForLegacyLimits
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.NodeVersion {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OidcTokenConfig.IssuerMode {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OidcTokenConfig {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case team
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OptionsAllowlist {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paths: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Passport.DeploymentType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Passport {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.PasswordProtection.DeploymentType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.PasswordProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Agent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyBypassAll {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeySpendAttribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyZdrExemption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayBudgetOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayByokCredentials {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayCredits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayGuardrails {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayInferenceHooks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayPrivateModels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewaySettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayTranscripts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayTranscriptsSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayVirtualModelConfigs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiTranscriptsFromSelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiTranscriptsFromTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AlertRules {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Alerts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Analytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKeyAiGateway {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKeyOwnedBySelf {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AuditLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Automation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingAddress {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInformation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoiceEmailRecipient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoiceLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingPurchaseOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingRefund {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingTaxId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Blob {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BlobStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Budget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BuildMachine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BuildMachineDefault {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BulkRedirects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CacheArtifact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CacheArtifactUsageEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiInvocations {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CodeChecks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CodeOwners {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConcurrentBuilds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Connect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectConfigurationLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClient {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClientAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClientProject {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexContact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CursorOriginInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DataCacheBillingSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DataCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DefaultDeploymentProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Deployment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentBuildLogs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheckPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheckReRunFromProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPrivate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentProductionGit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPromote {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentProtectionException {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentRollback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DesktopDevice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Domain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainAcceptDelegation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainAuthCodes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainCertificate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainRecord {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Drain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Drive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeCacheNamespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigSchema {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EmaSetup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EndpointVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Environments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.FileUpload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.FlagsExplorerSubscription {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GitCredentialGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GithubUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GitRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ImageOptimizationNewPrice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Integration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationProjects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationDeploymentAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationLog {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationPullRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceReplCommand {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceSecrets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationSSOSession {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationVercelConfigurationOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IpBlocking {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Job {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.JobGlobal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsIssuer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsProjectGrant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsSignature {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.LogDrain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Logs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.LogsPreset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceBillingData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceExperimentationEdgeConfigData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceExperimentationItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceFlexCommit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceInstallationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceInvoice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Messageboard {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardMessage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardModeration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardReaction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardTask {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Monitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringChart {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringSettings {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationCustomerBudget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDeploymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainExpire {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainMoved {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainPurchase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainRenewal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainUnverified {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationMonitoringAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationPaymentFailed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationPreferences {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationStatementOfReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationUsageAlert {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Oauth2Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Oauth2Connection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityFunnel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityNotebook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OidcFederationPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OnDemandBuild {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OnDemandConcurrency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OpenTelemetryEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OptionsAllowlist {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Organization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationAdmin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationTeam {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OwnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PageIntegrity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PasswordProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PasswordProtectionInvoiceItem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Perimeter {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PerimeterLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PermissionsValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Postgres {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresDatabase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresDatabasePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PreviewDeploymentSuffix {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateCloudAccount {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateLinkEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateNpmUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProductionAliasProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProductionShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Project {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAccessGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAnalyticsSampling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAnalyticsUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectCheck {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectCheckRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentExpiration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentHook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentProtectionStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainCheckConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainMove {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainVerify {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVarsUnownedByIntegration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsOverrideProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsSdkKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFromV0 {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectIntegrationConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectMember {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectMonitoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectOIDCToken {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectPermissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectProductionBranch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectProtectionBypass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectRollingRelease {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectRoutes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSetting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferOut {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProTrialOnboarding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RateLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Redis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RedisStoreTokenSet {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RemoteCaching {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Repository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SamlConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Schedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePayload {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePayloadPreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePreview {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SeawallConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Secret {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SecurityConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SecurityPlusConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SensitiveEnvironmentVariablePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Setting {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ShareableLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ShareableLinkStrict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVarConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVars {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVarsProduction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SkewProtection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Space {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SpaceRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreIsLocked {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreTokenSetSensitive {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreTransfer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SupportCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SupportCaseComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Team {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamAccessRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamFellowMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamGitExclusivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInvite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInviteCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInviteLink {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamJoin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamMemberMfaStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamMicrofrontends {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamOwnMembership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamOwnMembershipDisconnectSAML {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamTokenInvalidation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Token {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ToolbarComment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TrustedIps {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TrustedSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UsageCycle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.User {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserMfaConfiguration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserPreference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserSudo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.V0Chat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VcrRepository {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAppInstallation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAppInstallationRequest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAuth {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelRun {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VpcPeeringConnection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAnalytics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAnalyticsPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAuthn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Webhook {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebhookEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WorkflowRunData {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "delete": .delete
            case "list": .list
            case "read": .read
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .delete: "delete"
        case .list: "list"
        case .read: "read"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Agent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayApiKeyBypassAll: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayApiKeySpendAttribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayApiKeyZdrExemption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayBudgetOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayByokCredentials: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayCredits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayGuardrails: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayInferenceHooks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayPrivateModels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewaySettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayTranscripts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayTranscriptsSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiGatewayVirtualModelConfigs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiTranscriptsFromSelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AiTranscriptsFromTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AlertRules: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Alerts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AliasGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AliasProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Analytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ApiKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ApiKeyAiGateway: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ApiKeyOwnedBySelf: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum AuditLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Automation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingAddress: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingInformation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingInvoiceEmailRecipient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingInvoiceLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingPurchaseOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingRefund: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BillingTaxId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Blob: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BlobStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Budget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BuildMachine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BuildMachineDefault: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum BulkRedirects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CacheArtifact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CacheArtifactUsageEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CiInvocations: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CiLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CiRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CodeChecks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CodeOwners: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConcurrentBuilds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Connect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnectConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnectConfigurationLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnectLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnexClient: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnexClientAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnexClientProject: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnexContact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnexInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ConnexToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum CursorOriginInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DataCacheBillingSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DataCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DefaultDeploymentProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Deployment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentBuildLogs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentCheckPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentCheckReRunFromProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentPrivate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentProductionGit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentPromote: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentProtectionException: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentRollback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DeploymentV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DesktopDevice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Domain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainAcceptDelegation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainAuthCodes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainCertificate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainRecord: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum DomainTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Drain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Drive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum EdgeCacheNamespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum EdgeConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum EdgeConfigItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum EdgeConfigSchema: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum EdgeConfigToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum EmaSetup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum EndpointVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum FileUpload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum FlagsExplorerSubscription: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum GitCredentialGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum GithubUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum GitRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ImageOptimizationNewPrice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Integration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationConfigurationProjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationConfigurationRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationConfigurationTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationDeploymentAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationLog: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationPullRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationResource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationResourceData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationResourceReplCommand: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationResourceSecrets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationSSOSession: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IntegrationVercelConfigurationOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum IpBlocking: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Job: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum JobGlobal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum KmsIssuer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum KmsProjectGrant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum KmsSignature: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum LogDrain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Logs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum LogsPreset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MarketplaceBillingData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MarketplaceExperimentationEdgeConfigData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MarketplaceExperimentationItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MarketplaceFlexCommit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MarketplaceInstallationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MarketplaceInvoice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MarketplaceSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Messageboard: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MessageboardChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MessageboardMessage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MessageboardModeration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MessageboardReaction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MessageboardTask: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Monitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MonitoringChart: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MonitoringQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum MonitoringSettings: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationCustomerBudget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDeploymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDomainConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDomainExpire: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDomainMoved: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDomainPurchase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDomainRenewal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDomainTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationDomainUnverified: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationMonitoringAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationPaymentFailed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationPreferences: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationStatementOfReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum NotificationUsageAlert: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Oauth2Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Oauth2Connection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ObservabilityConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ObservabilityData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ObservabilityFunnel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ObservabilityNotebook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OidcFederationPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OnDemandBuild: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OnDemandConcurrency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OpenTelemetryEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OptionsAllowlist: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Organization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OrganizationAdmin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OrganizationDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OrganizationMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OrganizationTeam: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum OwnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PageIntegrity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PasswordProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PasswordProtectionInvoiceItem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Perimeter: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PerimeterLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PermissionsValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Postgres: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PostgresDatabase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PostgresDatabasePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PostgresStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PreviewDeploymentSuffix: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PrivateCloudAccount: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PrivateLinkEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum PrivateNpmUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProductionAliasProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProductionShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Project: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectAccessGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectAnalyticsSampling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectAnalyticsUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectCheck: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectCheckRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectDeploymentExpiration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectDeploymentHook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectDeploymentProtectionStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectDomain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectDomainCheckConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectDomainMove: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectDomainVerify: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectEnvVarsUnownedByIntegration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectFlags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectFlagsOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectFlagsOverrideProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectFlagsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectFlagsSdkKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectFromV0: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectIntegrationConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectMember: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectMonitoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectOIDCToken: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectPermissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectProductionBranch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectProtectionBypass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectRollingRelease: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectRoutes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectSetting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectSupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectSupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectTransferIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectTransferOut: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectTransferRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProjectUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ProTrialOnboarding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum RateLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Redis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum RedisStoreTokenSet: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum RemoteCaching: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Repository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SamlConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Schedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SchedulePayload: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SchedulePayloadPreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SchedulePreview: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SeawallConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Secret: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SecurityConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SecurityPlusConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SensitiveEnvironmentVariablePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Setting: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ShareableLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ShareableLinkStrict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SharedEnvVarConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SharedEnvVars: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SharedEnvVarsProduction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SkewProtection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Space: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SpaceRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum StoreIsLocked: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum StoreTokenSetSensitive: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum StoreTransfer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SupportCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum SupportCaseComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Team: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamAccessRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamFellowMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamGitExclusivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamInvite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamInviteCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamInviteLink: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamJoin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamMemberMfaStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamMicrofrontends: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamOwnMembership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamOwnMembershipDisconnectSAML: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TeamTokenInvalidation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Token: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum ToolbarComment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum TrustedSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum UsageCycle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum User: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum UserConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum UserMfaConfiguration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum UserPreference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum UserSudo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum V0Chat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum VcrRepository: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum VercelAppInstallation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum VercelAppInstallationRequest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum VercelAuth: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum VercelRun: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum VpcPeeringConnection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum WebAnalytics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum WebAnalyticsPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum WebAuthn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum Webhook: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum WebhookEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions {
    public enum WorkflowRunData: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case delete
        case list
        case read
        case update
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.IntegrationAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationAutomationBypass = "integration-automation-bypass"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AppAutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AppAutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appAutomationBypass = "app-automation-bypass"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AutomationBypass.Scope {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AutomationBypass {
    public enum Scope: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automationBypass = "automation-bypass"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["scope"] == .string("integration-automation-bypass") {
                    return .integrationAutomationBypass(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("app-automation-bypass") {
                    return .appAutomationBypass(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AppAutomationBypass.coder.parse(json: json))
                }
                if json.isObject && json["scope"] == .string("automation-bypass") {
                    return .automationBypass(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AutomationBypass.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationAutomationBypass(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.coder.json(value)
                case .appAutomationBypass(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AppAutomationBypass.coder.json(value)
                case .automationBypass(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AutomationBypass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass {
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
        public let scope: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.Scope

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
            scope: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.IntegrationAutomationBypass.Scope
        ) {
            self.configurationId = configurationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.integrationId = integrationId
            self.scope = scope
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppAutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AppAutomationBypass.Scope

        public init(appId: String, createdAt: Double, createdBy: String) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = .appAutomationBypass
        }

        private init(appId: String, createdAt: Double, createdBy: String, scope: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AppAutomationBypass.Scope) {
            self.appId = appId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationBypass: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        @Named("createdBy")
        public var createdBy: String
        public let scope: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AutomationBypass.Scope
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

        private init(createdAt: Double, createdBy: String, scope: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AutomationBypass.Scope, isEnvVar: Bool?, note: String?) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.scope = scope
            self.isEnvVar = isEnvVar
            self.note = note
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxUrls: Hashable, Sendable, JSON.Coded {
        @Named("inheritDeploymentProtection")
        public var inheritDeploymentProtection: Bool?

        public init(inheritDeploymentProtection: Bool? = nil) {
            self.inheritDeploymentProtection = inheritDeploymentProtection
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachine.Architecture {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arm64
        case x8664
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticReason {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticTransition.Direction {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case downgrade
        case upgrade
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineSelection {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildQueue.Configuration {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Standard.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Standard {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case standard
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Enhanced.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Enhanced {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enhanced
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2 {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _14Cpu28Gb = "14cpu-28gb"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Turbo.Label {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Turbo {
    public enum Label: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case turbo
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["label"] == .string("standard") {
                    return .standard(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Standard.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("enhanced") {
                    return .enhanced(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Enhanced.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("14cpu-28gb") {
                    return ._14Cpu28Gb(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.parse(json: json))
                }
                if json.isObject && json["label"] == .string("turbo") {
                    return .turbo(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Turbo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .standard(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Standard.coder.json(value)
                case .enhanced(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Enhanced.coder.json(value)
                case ._14Cpu28Gb(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.coder.json(value)
                case .turbo(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Turbo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Standard: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Standard.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .standard
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Standard.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enhanced: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Enhanced.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .enhanced
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Enhanced.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct _14Cpu28Gb2: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = ._14Cpu28Gb
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Turbo: Hashable, Sendable, JSON.Coded {
        public var cores: Double
        public let label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Turbo.Label
        public var memory: Double

        public init(cores: Double, memory: Double) {
            self.cores = cores
            self.memory = memory
            self.label = .turbo
        }

        private init(cores: Double, label: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Turbo.Label, memory: Double) {
            self.cores = cores
            self.label = label
            self.memory = memory
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.FunctionDefaultMemoryType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        @Named("algorithmVersion")
        public var algorithmVersion: String
        public var at: Double
        public var direction: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticTransition.Direction

        public init(algorithmVersion: String, at: Double, direction: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticTransition.Direction) {
            self.algorithmVersion = algorithmVersion
            self.at = at
            self.direction = direction
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
    public enum ElasticBuildMachine: Hashable, Sendable, JSON.Coded {
        indirect case standard(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Standard)
        indirect case enhanced(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Enhanced)
        indirect case _14Cpu28Gb(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine._14Cpu28Gb2)
        indirect case turbo(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine.Turbo)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case performance
        case performanceXl
        case standard
        case standardLegacy
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig {
    public enum BuildMachineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basic
        case elastic
        case enhanced
        case standard
        case turbo
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("app") {
                    return .app(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .app(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.coder.json(value)
                case .integration(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.AppValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.TypeValue

        public init(app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.AppValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.IntegrationValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.TypeValue

        public init(integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.IntegrationValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User {
    public enum Via: Hashable, Sendable, JSON.Coded {
        indirect case app(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.App)
        indirect case integration(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via.Integration)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectValue: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case app
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") {
                    return .user(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("project") {
                    return .project(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("app") {
                    return .app(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("integration") {
                    return .integration(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.System.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.coder.json(value)
                case .project(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.coder.json(value)
                case .app(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.coder.json(value)
                case .integration(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.coder.json(value)
                case .system(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.System.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal {
    @Coded(keys: .snake)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.TypeValue
        public var user: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.UserValue
        public var via: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via?

        public init(
            user: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.UserValue,
            via: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via? = nil
        ) {
            self.user = user
            self.via = via
            self.type = .user
        }

        private init(
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.TypeValue,
            user: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.UserValue,
            via: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User.Via?
        ) {
            self.type = type
            self.user = user
            self.via = via
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var project: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.ProjectValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.TypeValue

        public init(project: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.ProjectValue) {
            self.project = project
            self.type = .project
        }

        private init(
            project: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.ProjectValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project.TypeValue
        ) {
            self.project = project
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.AppValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.TypeValue

        public init(app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.AppValue) {
            self.app = app
            self.type = .app
        }

        private init(
            app: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.AppValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App.TypeValue
        ) {
            self.app = app
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.IntegrationValue
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.TypeValue

        public init(integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.IntegrationValue) {
            self.integration = integration
            self.type = .integration
        }

        private init(
            integration: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.IntegrationValue,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration.TypeValue
        ) {
            self.integration = integration
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.System.TypeValue

        public init() {
            self.type = .system
        }

        private init(type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.System.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription {
    public enum Principal: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.User)
        indirect case project(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Project)
        indirect case app(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.App)
        indirect case integration(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.Integration)
        indirect case system(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal.System)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollingRelease {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox.FailoverRegions {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox.Region {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.LogHeaders {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.AiBots.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.AiBots {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.BotFilter.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.BotFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.Owasp.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.Owasp {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.TrafficSources.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.TrafficSources {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.VercelRuleset.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.VercelRuleset {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiBots: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.AiBots.Action?

        public init(active: Bool, action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.AiBots.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotFilter: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.BotFilter.Action?

        public init(active: Bool, action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.BotFilter.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owasp: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.Owasp.Action?

        public init(active: Bool, action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.Owasp.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficSources: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.TrafficSources.Action?

        public init(active: Bool, action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.TrafficSources.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRuleset: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.VercelRuleset.Action?

        public init(active: Bool, action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.VercelRuleset.Action? = nil) {
            self.active = active
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.LogHeaders {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit.Action {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit.Algo {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case challenge
        case deny
        case log
        case rateLimit
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimit: Hashable, Sendable, JSON.Coded {
        public var algo: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit.Action?

        public init(
            algo: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit.Algo,
            keys: [String],
            limit: Double,
            window: Double,
            action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit.Action? = nil
        ) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
            self.action = action
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedRules: Hashable, Sendable, JSON.Coded {
        public var aiBots: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.AiBots
        public var botFilter: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.BotFilter
        public var owasp: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.Owasp
        public var trafficSources: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.TrafficSources
        public var vercelRuleset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.VercelRuleset

        public init(
            aiBots: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.AiBots,
            botFilter: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.BotFilter,
            owasp: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.Owasp,
            trafficSources: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.TrafficSources,
            vercelRuleset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules.VercelRuleset
        ) {
            self.aiBots = aiBots
            self.botFilter = botFilter
            self.owasp = owasp
            self.trafficSources = trafficSources
            self.vercelRuleset = vercelRuleset
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rulesets: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.Action
        @Named("actionDuration")
        public var actionDuration: String?
        @Named("bypassSystem")
        public var bypassSystem: Bool?
        @Named("logHeaders")
        public var logHeaders: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.LogHeaders?
        @Named("rateLimit")
        public var rateLimit: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit?
        public var redirect: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.Redirect?

        public init(
            action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.Action,
            actionDuration: String? = nil,
            bypassSystem: Bool? = nil,
            logHeaders: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.LogHeaders? = nil,
            rateLimit: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.RateLimit? = nil,
            redirect: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets.Redirect? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services.Framework {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services.ServiceType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cron
        case job
        case web
        case worker
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.Cve55182MigrationAppliedFrom {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.DeploymentType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection {
    public enum April2026SecurityIncidentMigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection {
    public enum Cve55182MigrationAppliedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.AliasAssigned {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.BranchMatcher.TypeValue {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.BranchMatcher {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endsWith
        case equals
        case startsWith
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksConclusion {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksState {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Plan {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadyState {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadySubstate {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchMatcher: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public var type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.BranchMatcher.TypeValue

        public init(pattern: String, type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.BranchMatcher.TypeValue) {
            self.pattern = pattern
            self.type = type
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enterprise
        case hobby
        case pro
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tier {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules.Destination {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules.Env {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case external
        case `internal`
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingRules: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var destination: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules.Destination?
        public var env: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules.Env?
        @Named("requestPath")
        public var requestPath: String?

        public init(
            rate: Double,
            destination: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules.Destination? = nil,
            env: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules.Env? = nil,
            requestPath: String? = nil
        ) {
            self.rate = rate
            self.destination = destination
            self.env = env
            self.requestPath = requestPath
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.DeploymentType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.ProtectionMode {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses {
    public enum ProtectionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case additional
        case exclusive
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Object.DeploymentType {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Object {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allExceptCustomDomains
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case production
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["addresses", "deploymentType", "protectionMode"]) {
                    return .addresses(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["deploymentType"]) { return .object(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .addresses(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.coder.json(value)
                case .object(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var addresses: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.AddressesValue]
        @Named("deploymentType")
        public var deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.DeploymentType
        @Named("protectionMode")
        public var protectionMode: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.ProtectionMode

        public init(
            addresses: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.AddressesValue],
            deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.DeploymentType,
            protectionMode: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses.ProtectionMode
        ) {
            self.addresses = addresses
            self.deploymentType = deploymentType
            self.protectionMode = protectionMode
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Object.DeploymentType

        public init(deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Object.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom)
        indirect case allCustom2(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2 {
    public enum Preset: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allCustom = "all-custom"
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["preset"] == .string("all-custom") {
                    return .allCustom2(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["slugs"]) {
                    return .allCustom(try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allCustom(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom.coder.json(value)
                case .allCustom2(let value): try VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllCustom2: Hashable, Sendable, JSON.Coded {
        public let preset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset
        public var slugs: [String]?

        public init(slugs: [String]? = nil) {
            self.slugs = slugs
            self.preset = .allCustom
        }

        private init(preset: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2.Preset, slugs: [String]?) {
            self.preset = preset
            self.slugs = slugs
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow {
    public enum From: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom)
        indirect case allCustom2(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case allCustom(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom)
        indirect case allCustom2(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To.AllCustom2)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var from: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From
        public var to: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To

        public init(
            from: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.From,
            to: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow.To
        ) {
            self.from = from
            self.to = to
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        @Named("customAllow")
        public var customAllow: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow]?
        public var label: String?

        public init(customAllow: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects.CustomAllow]? = nil, label: String? = nil) {
            self.customAllow = customAllow
            self.label = label
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.UsageStatus.Kind {
    public var description: String { rawValue }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update.UsageStatus {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flat
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alias: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var environment: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Environment
        public var target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Target
        @Named("configuredBy")
        public var configuredBy: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.ConfiguredBy?
        @Named("configuredChangedAt")
        public var configuredChangedAt: Double?
        @Named("createdAt")
        public var createdAt: Double?
        public var deployment: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment?
        @Named("gitBranch")
        public var gitBranch: String?
        public var redirect: String?
        @Named("redirectStatusCode")
        public var redirectStatusCode: Double?

        @inline(never)
        public init(
            domain: String,
            environment: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Environment,
            target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Target,
            configuredBy: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.ConfiguredBy? = nil,
            configuredChangedAt: Double? = nil,
            createdAt: Double? = nil,
            deployment: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Alias.Deployment? = nil,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Blobs: Hashable, Sendable, JSON.Coded {
        @Named("isDefaultApp")
        public var isDefaultApp: Bool?

        public init(isDefaultApp: Bool? = nil) {
            self.isDefaultApp = isDefaultApp
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("buildsEnabled")
        public var buildsEnabled: Bool
        @Named("connectConfigurationId")
        public var connectConfigurationId: String
        @Named("createdAt")
        public var createdAt: Double
        @Named("envId")
        public var envId: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId
        public var passive: Bool
        @Named("updatedAt")
        public var updatedAt: Double
        public var aws: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.Aws?
        public var dc: String?

        public init(
            buildsEnabled: Bool,
            connectConfigurationId: String,
            createdAt: Double,
            envId: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.EnvId,
            passive: Bool,
            updatedAt: Double,
            aws: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ConnectConfigurations.Aws? = nil,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum Creator: Hashable, Sendable, JSON.Coded {
        indirect case user(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.User)
        indirect case project(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Project)
        indirect case app(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.App)
        indirect case integration(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.Integration)
        indirect case system(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Creator.System)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake)
    public struct Crons: Hashable, Sendable, JSON.Coded {
        public var definitions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Crons.Definitions]
        @Named("enabledAt")
        public var enabledAt: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("disabledAt")
        public var disabledAt: Double?

        public init(
            definitions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Crons.Definitions],
            enabledAt: Double,
            updatedAt: Double,
            deploymentId: String? = nil,
            disabledAt: Double? = nil
        ) {
            self.definitions = definitions
            self.enabledAt = enabledAt
            self.updatedAt = updatedAt
            self.deploymentId = deploymentId
            self.disabledAt = disabledAt
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironments: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var slug: String
        public var type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.TypeValue
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.BranchMatcher?
        @Named("currentDeploymentAliases")
        public var currentDeploymentAliases: [String]?
        public var description: String?
        public var domains: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.Domains]?

        public init(
            createdAt: Double,
            id: String,
            slug: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.TypeValue,
            updatedAt: Double,
            branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.BranchMatcher? = nil,
            currentDeploymentAliases: [String]? = nil,
            description: String? = nil,
            domains: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.CustomEnvironments.Domains]? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]
        @Named("buildMachine")
        public var buildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachine?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticTransition?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildQueue?
        @Named("elasticBuildMachine")
        public var elasticBuildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        public var fluid: Bool?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.FunctionDefaultMemoryType?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineType?

        public init(
            functionDefaultRegions: [String],
            buildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachine? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineElasticTransition? = nil,
            buildMachineSelection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineSelection? = nil,
            buildQueue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildQueue? = nil,
            elasticBuildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.ElasticBuildMachine? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            fluid: Bool? = nil,
            functionDefaultMemoryType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.FunctionDefaultMemoryType? = nil,
            functionDefaultTimeout: Double? = nil,
            functionZeroConfigFailover: Bool? = nil,
            isNsnbDisabled: Bool? = nil,
            buildMachineType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DefaultResourceConfig.BuildMachineType? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deploymentSources")
        public var deploymentSources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources]?
        @Named("gitSources")
        public var gitSources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources]?

        public init(
            deploymentSources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.DeploymentSources]? = nil,
            gitSources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DeploymentPolicy.GitSources]? = nil
        ) {
            self.deploymentSources = deploymentSources
            self.gitSources = gitSources
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake)
    public struct DismissedToasts: Hashable, Sendable, JSON.Coded {
        public var action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Action
        @Named("dismissedAt")
        public var dismissedAt: Double
        public var key: String
        public var value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value?

        public init(
            action: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Action,
            dismissedAt: Double,
            key: String,
            value: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.DismissedToasts.Value? = nil
        ) {
            self.action = action
            self.dismissedAt = dismissedAt
            self.key = key
            self.value = value
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Env: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.TypeValue
        public var value: String
        public var comment: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("contentHint")
        public var contentHint: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint?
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
        public var internalContentHint: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.InternalContentHint?
        @Named("legacyValue")
        public var legacyValue: String?
        @Named("sunsetSecretId")
        public var sunsetSecretId: String?
        public var target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("updatedBy")
        public var updatedBy: String?
        public var visibility: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Visibility?
        @Named("vsmValue")
        public var vsmValue: String?

        public init(
            key: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.TypeValue,
            value: String,
            comment: String? = nil,
            configurationId: String? = nil,
            contentHint: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.ContentHint? = nil,
            createdAt: Double? = nil,
            createdBy: String? = nil,
            customEnvironmentIds: [String]? = nil,
            decrypted: Bool? = nil,
            edgeConfigId: String? = nil,
            edgeConfigTokenId: String? = nil,
            gitBranch: String? = nil,
            id: String? = nil,
            internalContentHint: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.InternalContentHint? = nil,
            legacyValue: String? = nil,
            sunsetSecretId: String? = nil,
            target: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Target? = nil,
            updatedAt: Double? = nil,
            updatedBy: String? = nil,
            visibility: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Env.Visibility? = nil,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum Expiration: Hashable, Sendable, JSON.Coded {
        indirect case expiresAt(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration.ExpiresAt)
        indirect case lockedAt(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Expiration.LockedAt)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Features: Hashable, Sendable, JSON.Coded {
        @Named("webAnalytics")
        public var webAnalytics: Bool?

        public init(webAnalytics: Bool? = nil) {
            self.webAnalytics = webAnalytics
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("createDeployments")
        public var createDeployments: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions.CreateDeployments
        @Named("consolidatedGitCommitStatus")
        public var consolidatedGitCommitStatus: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions.ConsolidatedGitCommitStatus?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("gitCommitStatus")
        public var gitCommitStatus: Bool?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?

        public init(
            createDeployments: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions.CreateDeployments,
            consolidatedGitCommitStatus: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.GitProviderOptions.ConsolidatedGitCommitStatus? = nil,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum InternalRoutes: Hashable, Sendable, JSON.Coded {
        indirect case status(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Status)
        indirect case has(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.InternalRoutes.Has)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jobs: Hashable, Sendable, JSON.Coded {
        @Named("flag-definitions-present")
        public var flagDefinitionsPresent: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.FlagDefinitionsPresent?
        @Named("health-check")
        public var healthCheck: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.HealthCheck?
        public var lint: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.Lint?
        @Named("mfe-config-present")
        public var mfeConfigPresent: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.MfeConfigPresent?
        public var typecheck: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.Typecheck?

        public init(
            flagDefinitionsPresent: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.FlagDefinitionsPresent? = nil,
            healthCheck: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.HealthCheck? = nil,
            lint: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.Lint? = nil,
            mfeConfigPresent: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.MfeConfigPresent? = nil,
            typecheck: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Jobs.Typecheck? = nil
        ) {
            self.flagDefinitionsPresent = flagDefinitionsPresent
            self.healthCheck = healthCheck
            self.lint = lint
            self.mfeConfigPresent = mfeConfigPresent
            self.typecheck = typecheck
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastAliasRequest: Hashable, Sendable, JSON.Coded {
        @Named("jobStatus")
        public var jobStatus: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest.JobStatus
        @Named("requestedAt")
        public var requestedAt: Double
        @Named("toDeploymentId")
        public var toDeploymentId: String
        public var type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest.TypeValue
        @Named("fromDeploymentId")
        public var fromDeploymentId: String?
        @Named("fromRollingReleaseId")
        public var fromRollingReleaseId: String?

        public init(
            jobStatus: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest.JobStatus,
            requestedAt: Double,
            toDeploymentId: String,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LastAliasRequest.TypeValue,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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
        public var plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadyState
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadySubstate?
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
            plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Plan,
            private: Bool,
            readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.AliasAssigned? = nil,
            aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Builds]? = nil,
            checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksConclusion? = nil,
            checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadySubstate? = nil,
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
            plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Plan,
            private: Bool,
            readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadyState,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.AliasAssigned?,
            aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Builds]?,
            checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksConclusion?,
            checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.LatestDeployments.ReadySubstate?,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum Link: Hashable, Sendable, JSON.Coded {
        indirect case github(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Github)
        indirect case githubLimited(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubLimited)
        indirect case githubCustomHost(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.GithubCustomHost)
        indirect case gitlab(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Gitlab)
        indirect case bitbucket(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Bitbucket)
        indirect case vercel(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.VercelValue)
        indirect case v0(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.V0)
        indirect case cursorOrigin(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.CursorOrigin)
        indirect case entire(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Link.Entire)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum Microfrontends: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object)
        indirect case doNotInheritDefaultAppManagedRules(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.DoNotInheritDefaultAppManagedRules)
        indirect case object2(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Microfrontends.Object2)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("issuerMode")
        public var issuerMode: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OidcTokenConfig.IssuerMode?

        public init(enabled: Bool? = nil, issuerMode: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OidcTokenConfig.IssuerMode? = nil) {
            self.enabled = enabled
            self.issuerMode = issuerMode
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionsAllowlist: Hashable, Sendable, JSON.Coded {
        public var paths: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OptionsAllowlist.Paths]

        public init(paths: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.OptionsAllowlist.Paths]) {
            self.paths = paths
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        @Named("connectorId")
        public var connectorId: String
        @Named("deploymentType")
        public var deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Passport.DeploymentType

        public init(connectorId: String, deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Passport.DeploymentType) {
            self.connectorId = connectorId
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.PasswordProtection.DeploymentType

        public init(deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.PasswordProtection.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        @Named("accessGroup")
        public var accessGroup: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AccessGroup]?
        public var agent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Agent]?
        @Named("aiGatewayApiKey")
        public var aiGatewayApiKey: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKey]?
        @Named("aiGatewayApiKeyBypassAll")
        public var aiGatewayApiKeyBypassAll: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyBypassAll]?
        @Named("aiGatewayApiKeyOwnedBySelf")
        public var aiGatewayApiKeyOwnedBySelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyOwnedBySelf]?
        @Named("aiGatewayApiKeySpendAttribution")
        public var aiGatewayApiKeySpendAttribution: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeySpendAttribution]?
        @Named("aiGatewayApiKeyZdrExemption")
        public var aiGatewayApiKeyZdrExemption: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyZdrExemption]?
        @Named("aiGatewayBudget")
        public var aiGatewayBudget: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayBudget]?
        @Named("aiGatewayBudgetOwnedBySelf")
        public var aiGatewayBudgetOwnedBySelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayBudgetOwnedBySelf]?
        @Named("aiGatewayByokCredentials")
        public var aiGatewayByokCredentials: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayByokCredentials]?
        @Named("aiGatewayCredits")
        public var aiGatewayCredits: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayCredits]?
        @Named("aiGatewayGuardrails")
        public var aiGatewayGuardrails: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayGuardrails]?
        @Named("aiGatewayInferenceHooks")
        public var aiGatewayInferenceHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayInferenceHooks]?
        @Named("aiGatewayPrivateModels")
        public var aiGatewayPrivateModels: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayPrivateModels]?
        @Named("aiGatewayRules")
        public var aiGatewayRules: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayRules]?
        @Named("aiGatewaySettings")
        public var aiGatewaySettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewaySettings]?
        @Named("aiGatewayTranscripts")
        public var aiGatewayTranscripts: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayTranscripts]?
        @Named("aiGatewayTranscriptsSettings")
        public var aiGatewayTranscriptsSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayTranscriptsSettings]?
        @Named("aiGatewayUsage")
        public var aiGatewayUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayUsage]?
        @Named("aiGatewayVirtualModelConfigs")
        public var aiGatewayVirtualModelConfigs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayVirtualModelConfigs]?
        @Named("aiTranscriptsFromSelf")
        public var aiTranscriptsFromSelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiTranscriptsFromSelf]?
        @Named("aiTranscriptsFromTeam")
        public var aiTranscriptsFromTeam: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiTranscriptsFromTeam]?
        @Named("alertRules")
        public var alertRules: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AlertRules]?
        public var alerts: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Alerts]?
        @Named("aliasGlobal")
        public var aliasGlobal: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasGlobal]?
        @Named("aliasProject")
        public var aliasProject: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasProject]?
        @Named("aliasProtectionBypass")
        public var aliasProtectionBypass: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasProtectionBypass]?
        public var analytics: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Analytics]?
        @Named("analyticsSampling")
        public var analyticsSampling: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AnalyticsSampling]?
        @Named("analyticsUsage")
        public var analyticsUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AnalyticsUsage]?
        @Named("apiKey")
        public var apiKey: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKey]?
        @Named("apiKeyAiGateway")
        public var apiKeyAiGateway: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKeyAiGateway]?
        @Named("apiKeyOwnedBySelf")
        public var apiKeyOwnedBySelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKeyOwnedBySelf]?
        @Named("auditLog")
        public var auditLog: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AuditLog]?
        public var automation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Automation]?
        @Named("billingAddress")
        public var billingAddress: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingAddress]?
        @Named("billingInformation")
        public var billingInformation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInformation]?
        @Named("billingInvoice")
        public var billingInvoice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoice]?
        @Named("billingInvoiceEmailRecipient")
        public var billingInvoiceEmailRecipient: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoiceEmailRecipient]?
        @Named("billingInvoiceLanguage")
        public var billingInvoiceLanguage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoiceLanguage]?
        @Named("billingPlan")
        public var billingPlan: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingPlan]?
        @Named("billingPurchaseOrder")
        public var billingPurchaseOrder: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingPurchaseOrder]?
        @Named("billingRefund")
        public var billingRefund: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingRefund]?
        @Named("billingTaxId")
        public var billingTaxId: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingTaxId]?
        public var blob: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Blob]?
        @Named("blobStoreTokenSet")
        public var blobStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BlobStoreTokenSet]?
        public var budget: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Budget]?
        @Named("buildMachine")
        public var buildMachine: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BuildMachine]?
        @Named("buildMachineDefault")
        public var buildMachineDefault: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BuildMachineDefault]?
        @Named("bulkRedirects")
        public var bulkRedirects: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BulkRedirects]?
        @Named("cacheArtifact")
        public var cacheArtifact: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CacheArtifact]?
        @Named("cacheArtifactUsageEvent")
        public var cacheArtifactUsageEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CacheArtifactUsageEvent]?
        @Named("ciInvocations")
        public var ciInvocations: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiInvocations]?
        @Named("ciLogs")
        public var ciLogs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiLogs]?
        @Named("ciRepository")
        public var ciRepository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiRepository]?
        @Named("codeChecks")
        public var codeChecks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CodeChecks]?
        @Named("codeOwners")
        public var codeOwners: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CodeOwners]?
        @Named("concurrentBuilds")
        public var concurrentBuilds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConcurrentBuilds]?
        public var connect: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Connect]?
        @Named("connectConfiguration")
        public var connectConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectConfiguration]?
        @Named("connectConfigurationLink")
        public var connectConfigurationLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectConfigurationLink]?
        @Named("connectLogs")
        public var connectLogs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectLogs]?
        @Named("connexClient")
        public var connexClient: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClient]?
        @Named("connexClientAccess")
        public var connexClientAccess: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClientAccess]?
        @Named("connexClientProject")
        public var connexClientProject: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClientProject]?
        @Named("connexContact")
        public var connexContact: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexContact]?
        @Named("connexInstallation")
        public var connexInstallation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexInstallation]?
        @Named("connexToken")
        public var connexToken: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexToken]?
        @Named("cursorOriginInstallation")
        public var cursorOriginInstallation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CursorOriginInstallation]?
        @Named("dataCacheBillingSettings")
        public var dataCacheBillingSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DataCacheBillingSettings]?
        @Named("dataCacheNamespace")
        public var dataCacheNamespace: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DataCacheNamespace]?
        @Named("defaultDeploymentProtection")
        public var defaultDeploymentProtection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DefaultDeploymentProtection]?
        public var deployment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Deployment]?
        @Named("deploymentBuildLogs")
        public var deploymentBuildLogs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentBuildLogs]?
        @Named("deploymentCheck")
        public var deploymentCheck: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheck]?
        @Named("deploymentCheckPreview")
        public var deploymentCheckPreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheckPreview]?
        @Named("deploymentCheckReRunFromProductionBranch")
        public var deploymentCheckReRunFromProductionBranch: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheckReRunFromProductionBranch]?
        @Named("deploymentPolicy")
        public var deploymentPolicy: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPolicy]?
        @Named("deploymentPreview")
        public var deploymentPreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPreview]?
        @Named("deploymentPrivate")
        public var deploymentPrivate: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPrivate]?
        @Named("deploymentProductionGit")
        public var deploymentProductionGit: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentProductionGit]?
        @Named("deploymentPromote")
        public var deploymentPromote: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPromote]?
        @Named("deploymentProtectionException")
        public var deploymentProtectionException: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentProtectionException]?
        @Named("deploymentRollback")
        public var deploymentRollback: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentRollback]?
        @Named("deploymentV0")
        public var deploymentV0: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentV0]?
        @Named("desktopDevice")
        public var desktopDevice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DesktopDevice]?
        public var domain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Domain]?
        @Named("domainAcceptDelegation")
        public var domainAcceptDelegation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainAcceptDelegation]?
        @Named("domainAuthCodes")
        public var domainAuthCodes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainAuthCodes]?
        @Named("domainCertificate")
        public var domainCertificate: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainCertificate]?
        @Named("domainCheckConfig")
        public var domainCheckConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainCheckConfig]?
        @Named("domainMove")
        public var domainMove: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainMove]?
        @Named("domainPurchase")
        public var domainPurchase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainPurchase]?
        @Named("domainRecord")
        public var domainRecord: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainRecord]?
        @Named("domainTransferIn")
        public var domainTransferIn: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainTransferIn]?
        public var drain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Drain]?
        public var drive: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Drive]?
        @Named("edgeCacheNamespace")
        public var edgeCacheNamespace: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeCacheNamespace]?
        @Named("edgeConfig")
        public var edgeConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfig]?
        @Named("edgeConfigItem")
        public var edgeConfigItem: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigItem]?
        @Named("edgeConfigSchema")
        public var edgeConfigSchema: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigSchema]?
        @Named("edgeConfigToken")
        public var edgeConfigToken: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigToken]?
        @Named("emaSetup")
        public var emaSetup: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EmaSetup]?
        @Named("endpointVerification")
        public var endpointVerification: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EndpointVerification]?
        public var environments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Environments]?
        public var event: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Event]?
        @Named("fileUpload")
        public var fileUpload: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.FileUpload]?
        @Named("flagsExplorerSubscription")
        public var flagsExplorerSubscription: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.FlagsExplorerSubscription]?
        @Named("gitCredentialGrant")
        public var gitCredentialGrant: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GitCredentialGrant]?
        @Named("githubUsage")
        public var githubUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GithubUsage]?
        @Named("gitRepository")
        public var gitRepository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GitRepository]?
        @Named("imageOptimizationNewPrice")
        public var imageOptimizationNewPrice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ImageOptimizationNewPrice]?
        public var integration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Integration]?
        @Named("integrationAccount")
        public var integrationAccount: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationAccount]?
        @Named("integrationConfiguration")
        public var integrationConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfiguration]?
        @Named("integrationConfigurationProjects")
        public var integrationConfigurationProjects: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationProjects]?
        @Named("integrationConfigurationRole")
        public var integrationConfigurationRole: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationRole]?
        @Named("integrationConfigurationTransfer")
        public var integrationConfigurationTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationTransfer]?
        @Named("integrationDeploymentAction")
        public var integrationDeploymentAction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationDeploymentAction]?
        @Named("integrationEvent")
        public var integrationEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationEvent]?
        @Named("integrationLog")
        public var integrationLog: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationLog]?
        @Named("integrationPullRequest")
        public var integrationPullRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationPullRequest]?
        @Named("integrationResource")
        public var integrationResource: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResource]?
        @Named("integrationResourceData")
        public var integrationResourceData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceData]?
        @Named("integrationResourceReplCommand")
        public var integrationResourceReplCommand: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceReplCommand]?
        @Named("integrationResourceSecrets")
        public var integrationResourceSecrets: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceSecrets]?
        @Named("integrationSSOSession")
        public var integrationSsoSession: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationSSOSession]?
        @Named("integrationStoreTokenSet")
        public var integrationStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationStoreTokenSet]?
        @Named("integrationStrict")
        public var integrationStrict: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationStrict]?
        @Named("integrationVercelConfigurationOverride")
        public var integrationVercelConfigurationOverride: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationVercelConfigurationOverride]?
        @Named("ipBlocking")
        public var ipBlocking: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IpBlocking]?
        public var job: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Job]?
        @Named("jobGlobal")
        public var jobGlobal: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.JobGlobal]?
        @Named("kmsIssuer")
        public var kmsIssuer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsIssuer]?
        @Named("kmsProjectGrant")
        public var kmsProjectGrant: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsProjectGrant]?
        @Named("kmsSignature")
        public var kmsSignature: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsSignature]?
        @Named("logDrain")
        public var logDrain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.LogDrain]?
        public var logs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Logs]?
        @Named("logsPreset")
        public var logsPreset: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.LogsPreset]?
        @Named("marketplaceBillingData")
        public var marketplaceBillingData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceBillingData]?
        @Named("marketplaceExperimentationEdgeConfigData")
        public var marketplaceExperimentationEdgeConfigData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceExperimentationEdgeConfigData]?
        @Named("marketplaceExperimentationItem")
        public var marketplaceExperimentationItem: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceExperimentationItem]?
        @Named("marketplaceFlexCommit")
        public var marketplaceFlexCommit: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceFlexCommit]?
        @Named("marketplaceInstallationMember")
        public var marketplaceInstallationMember: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceInstallationMember]?
        @Named("marketplaceInvoice")
        public var marketplaceInvoice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceInvoice]?
        @Named("marketplaceSettings")
        public var marketplaceSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceSettings]?
        public var messageboard: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Messageboard]?
        @Named("messageboardChannel")
        public var messageboardChannel: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardChannel]?
        @Named("messageboardMessage")
        public var messageboardMessage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardMessage]?
        @Named("messageboardModeration")
        public var messageboardModeration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardModeration]?
        @Named("messageboardReaction")
        public var messageboardReaction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardReaction]?
        @Named("messageboardTask")
        public var messageboardTask: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardTask]?
        @Named("Monitoring")
        public var monitoring: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Monitoring]?
        @Named("monitoringAlert")
        public var monitoringAlert: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringAlert]?
        @Named("monitoringChart")
        public var monitoringChart: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringChart]?
        @Named("monitoringQuery")
        public var monitoringQuery: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringQuery]?
        @Named("monitoringSettings")
        public var monitoringSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringSettings]?
        @Named("notificationCustomerBudget")
        public var notificationCustomerBudget: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationCustomerBudget]?
        @Named("notificationDeploymentFailed")
        public var notificationDeploymentFailed: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDeploymentFailed]?
        @Named("notificationDomainConfiguration")
        public var notificationDomainConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainConfiguration]?
        @Named("notificationDomainExpire")
        public var notificationDomainExpire: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainExpire]?
        @Named("notificationDomainMoved")
        public var notificationDomainMoved: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainMoved]?
        @Named("notificationDomainPurchase")
        public var notificationDomainPurchase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainPurchase]?
        @Named("notificationDomainRenewal")
        public var notificationDomainRenewal: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainRenewal]?
        @Named("notificationDomainTransfer")
        public var notificationDomainTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainTransfer]?
        @Named("notificationDomainUnverified")
        public var notificationDomainUnverified: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainUnverified]?
        @Named("NotificationMonitoringAlert")
        public var notificationMonitoringAlert: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationMonitoringAlert]?
        @Named("notificationPaymentFailed")
        public var notificationPaymentFailed: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationPaymentFailed]?
        @Named("notificationPreferences")
        public var notificationPreferences: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationPreferences]?
        @Named("notificationStatementOfReasons")
        public var notificationStatementOfReasons: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationStatementOfReasons]?
        @Named("notificationUsageAlert")
        public var notificationUsageAlert: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationUsageAlert]?
        @Named("oauth2Application")
        public var oauth2Application: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Oauth2Application]?
        @Named("oauth2Connection")
        public var oauth2Connection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Oauth2Connection]?
        @Named("observabilityConfiguration")
        public var observabilityConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityConfiguration]?
        @Named("observabilityData")
        public var observabilityData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityData]?
        @Named("observabilityFunnel")
        public var observabilityFunnel: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityFunnel]?
        @Named("observabilityNotebook")
        public var observabilityNotebook: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityNotebook]?
        @Named("oidcFederationPolicy")
        public var oidcFederationPolicy: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OidcFederationPolicy]?
        @Named("onDemandBuild")
        public var onDemandBuild: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OnDemandBuild]?
        @Named("onDemandConcurrency")
        public var onDemandConcurrency: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OnDemandConcurrency]?
        @Named("openTelemetryEndpoint")
        public var openTelemetryEndpoint: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OpenTelemetryEndpoint]?
        @Named("optionsAllowlist")
        public var optionsAllowlist: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OptionsAllowlist]?
        public var organization: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Organization]?
        @Named("organizationAdmin")
        public var organizationAdmin: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationAdmin]?
        @Named("organizationDomain")
        public var organizationDomain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationDomain]?
        @Named("organizationMember")
        public var organizationMember: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationMember]?
        @Named("organizationTeam")
        public var organizationTeam: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationTeam]?
        @Named("ownEvent")
        public var ownEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OwnEvent]?
        @Named("pageIntegrity")
        public var pageIntegrity: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PageIntegrity]?
        @Named("passwordProtection")
        public var passwordProtection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PasswordProtection]?
        @Named("passwordProtectionInvoiceItem")
        public var passwordProtectionInvoiceItem: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PasswordProtectionInvoiceItem]?
        @Named("paymentMethod")
        public var paymentMethod: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PaymentMethod]?
        public var perimeter: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Perimeter]?
        @Named("perimeterLink")
        public var perimeterLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PerimeterLink]?
        public var permissions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PermissionsValue]?
        public var postgres: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Postgres]?
        @Named("postgresDatabase")
        public var postgresDatabase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresDatabase]?
        @Named("postgresDatabasePreview")
        public var postgresDatabasePreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresDatabasePreview]?
        @Named("postgresStoreTokenSet")
        public var postgresStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresStoreTokenSet]?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PreviewDeploymentSuffix]?
        @Named("privateCloudAccount")
        public var privateCloudAccount: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateCloudAccount]?
        @Named("privateLinkEndpoint")
        public var privateLinkEndpoint: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateLinkEndpoint]?
        @Named("privateNpmUsage")
        public var privateNpmUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateNpmUsage]?
        @Named("productionAliasProtectionBypass")
        public var productionAliasProtectionBypass: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProductionAliasProtectionBypass]?
        @Named("productionShareableLink")
        public var productionShareableLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProductionShareableLink]?
        public var project: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Project]?
        @Named("projectAccessGroup")
        public var projectAccessGroup: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAccessGroup]?
        @Named("projectAnalyticsSampling")
        public var projectAnalyticsSampling: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAnalyticsSampling]?
        @Named("projectAnalyticsUsage")
        public var projectAnalyticsUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAnalyticsUsage]?
        @Named("projectCheck")
        public var projectCheck: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectCheck]?
        @Named("projectCheckRun")
        public var projectCheckRun: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectCheckRun]?
        @Named("projectDeploymentExpiration")
        public var projectDeploymentExpiration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentExpiration]?
        @Named("projectDeploymentHook")
        public var projectDeploymentHook: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentHook]?
        @Named("projectDeploymentProtectionStrict")
        public var projectDeploymentProtectionStrict: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentProtectionStrict]?
        @Named("projectDomain")
        public var projectDomain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomain]?
        @Named("projectDomainCheckConfig")
        public var projectDomainCheckConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainCheckConfig]?
        @Named("projectDomainMove")
        public var projectDomainMove: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainMove]?
        @Named("projectDomainVerify")
        public var projectDomainVerify: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainVerify]?
        @Named("projectEnvVars")
        public var projectEnvVars: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVars]?
        @Named("projectEnvVarsProduction")
        public var projectEnvVarsProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVarsProduction]?
        @Named("projectEnvVarsUnownedByIntegration")
        public var projectEnvVarsUnownedByIntegration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVarsUnownedByIntegration]?
        @Named("projectEvent")
        public var projectEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEvent]?
        @Named("projectFlags")
        public var projectFlags: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlags]?
        @Named("projectFlagsOverride")
        public var projectFlagsOverride: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsOverride]?
        @Named("projectFlagsOverrideProduction")
        public var projectFlagsOverrideProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsOverrideProduction]?
        @Named("projectFlagsProduction")
        public var projectFlagsProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsProduction]?
        @Named("projectFlagsSdkKey")
        public var projectFlagsSdkKey: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsSdkKey]?
        @Named("projectFromV0")
        public var projectFromV0: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFromV0]?
        @Named("projectId")
        public var projectId: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectId]?
        @Named("projectIntegrationConfiguration")
        public var projectIntegrationConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectIntegrationConfiguration]?
        @Named("projectLink")
        public var projectLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectLink]?
        @Named("projectMember")
        public var projectMember: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectMember]?
        @Named("projectMonitoring")
        public var projectMonitoring: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectMonitoring]?
        @Named("projectOIDCToken")
        public var projectOidcToken: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectOIDCToken]?
        @Named("projectPermissions")
        public var projectPermissions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectPermissions]?
        @Named("projectProductionBranch")
        public var projectProductionBranch: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectProductionBranch]?
        @Named("projectProtectionBypass")
        public var projectProtectionBypass: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectProtectionBypass]?
        @Named("projectRollingRelease")
        public var projectRollingRelease: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectRollingRelease]?
        @Named("projectRoutes")
        public var projectRoutes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectRoutes]?
        @Named("projectSetting")
        public var projectSetting: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSetting]?
        @Named("projectSupportCase")
        public var projectSupportCase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSupportCase]?
        @Named("projectSupportCaseComment")
        public var projectSupportCaseComment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSupportCaseComment]?
        @Named("projectTier")
        public var projectTier: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTier]?
        @Named("projectTransfer")
        public var projectTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransfer]?
        @Named("projectTransferIn")
        public var projectTransferIn: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferIn]?
        @Named("projectTransferOut")
        public var projectTransferOut: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferOut]?
        @Named("projectTransferRequest")
        public var projectTransferRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferRequest]?
        @Named("projectUsage")
        public var projectUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectUsage]?
        @Named("proTrialOnboarding")
        public var proTrialOnboarding: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProTrialOnboarding]?
        @Named("rateLimit")
        public var rateLimit: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RateLimit]?
        public var redis: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Redis]?
        @Named("redisStoreTokenSet")
        public var redisStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RedisStoreTokenSet]?
        @Named("remoteCaching")
        public var remoteCaching: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RemoteCaching]?
        public var repository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Repository]?
        @Named("samlConfig")
        public var samlConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SamlConfig]?
        public var schedule: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Schedule]?
        @Named("schedulePayload")
        public var schedulePayload: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePayload]?
        @Named("schedulePayloadPreview")
        public var schedulePayloadPreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePayloadPreview]?
        @Named("schedulePreview")
        public var schedulePreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePreview]?
        @Named("seawallConfig")
        public var seawallConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SeawallConfig]?
        public var secret: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Secret]?
        @Named("securityConfig")
        public var securityConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SecurityConfig]?
        @Named("securityPlusConfiguration")
        public var securityPlusConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SecurityPlusConfiguration]?
        @Named("sensitiveEnvironmentVariablePolicy")
        public var sensitiveEnvironmentVariablePolicy: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SensitiveEnvironmentVariablePolicy]?
        public var setting: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Setting]?
        @Named("shareableLink")
        public var shareableLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ShareableLink]?
        @Named("shareableLinkStrict")
        public var shareableLinkStrict: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ShareableLinkStrict]?
        @Named("sharedEnvVarConnection")
        public var sharedEnvVarConnection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVarConnection]?
        @Named("sharedEnvVars")
        public var sharedEnvVars: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVars]?
        @Named("sharedEnvVarsProduction")
        public var sharedEnvVarsProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVarsProduction]?
        @Named("skewProtection")
        public var skewProtection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SkewProtection]?
        public var space: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Space]?
        @Named("spaceRun")
        public var spaceRun: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SpaceRun]?
        @Named("storeIsLocked")
        public var storeIsLocked: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreIsLocked]?
        @Named("storeTokenSetSensitive")
        public var storeTokenSetSensitive: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreTokenSetSensitive]?
        @Named("storeTransfer")
        public var storeTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreTransfer]?
        @Named("supportCase")
        public var supportCase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SupportCase]?
        @Named("supportCaseComment")
        public var supportCaseComment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SupportCaseComment]?
        public var team: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Team]?
        @Named("teamAccessRequest")
        public var teamAccessRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamAccessRequest]?
        @Named("teamFellowMembership")
        public var teamFellowMembership: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamFellowMembership]?
        @Named("teamGitExclusivity")
        public var teamGitExclusivity: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamGitExclusivity]?
        @Named("teamInvite")
        public var teamInvite: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInvite]?
        @Named("teamInviteCode")
        public var teamInviteCode: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInviteCode]?
        @Named("teamInviteLink")
        public var teamInviteLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInviteLink]?
        @Named("teamJoin")
        public var teamJoin: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamJoin]?
        @Named("teamMemberMfaStatus")
        public var teamMemberMfaStatus: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamMemberMfaStatus]?
        @Named("teamMicrofrontends")
        public var teamMicrofrontends: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamMicrofrontends]?
        @Named("teamOwnMembership")
        public var teamOwnMembership: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamOwnMembership]?
        @Named("teamOwnMembershipDisconnectSAML")
        public var teamOwnMembershipDisconnectSaml: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamOwnMembershipDisconnectSAML]?
        @Named("teamSudo")
        public var teamSudo: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamSudo]?
        @Named("teamTokenInvalidation")
        public var teamTokenInvalidation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamTokenInvalidation]?
        public var token: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Token]?
        @Named("toolbarComment")
        public var toolbarComment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ToolbarComment]?
        @Named("trustedIps")
        public var trustedIps: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TrustedIps]?
        @Named("trustedSources")
        public var trustedSources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TrustedSources]?
        public var usage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Usage]?
        @Named("usageCycle")
        public var usageCycle: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UsageCycle]?
        public var user: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.User]?
        @Named("userConnection")
        public var userConnection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserConnection]?
        @Named("userMfaConfiguration")
        public var userMfaConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserMfaConfiguration]?
        @Named("userPreference")
        public var userPreference: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserPreference]?
        @Named("userSudo")
        public var userSudo: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserSudo]?
        @Named("v0Chat")
        public var v0Chat: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.V0Chat]?
        @Named("vcrRepository")
        public var vcrRepository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VcrRepository]?
        @Named("vercelAppInstallation")
        public var vercelAppInstallation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAppInstallation]?
        @Named("vercelAppInstallationRequest")
        public var vercelAppInstallationRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAppInstallationRequest]?
        @Named("vercelAuth")
        public var vercelAuth: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAuth]?
        @Named("vercelRun")
        public var vercelRun: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelRun]?
        @Named("vpcPeeringConnection")
        public var vpcPeeringConnection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VpcPeeringConnection]?
        @Named("webAnalytics")
        public var webAnalytics: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAnalytics]?
        @Named("webAnalyticsPlan")
        public var webAnalyticsPlan: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAnalyticsPlan]?
        @Named("webAuthn")
        public var webAuthn: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAuthn]?
        public var webhook: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Webhook]?
        @Named("webhook-event")
        public var webhookEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebhookEvent]?
        @Named("workflowRunData")
        public var workflowRunData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WorkflowRunData]?

        @inline(never)
        public init(
            accessGroup: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AccessGroup]? = nil,
            agent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Agent]? = nil,
            aiGatewayApiKey: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKey]? = nil,
            aiGatewayApiKeyBypassAll: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyBypassAll]? = nil,
            aiGatewayApiKeyOwnedBySelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyOwnedBySelf]? = nil,
            aiGatewayApiKeySpendAttribution: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeySpendAttribution]? = nil,
            aiGatewayApiKeyZdrExemption: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayApiKeyZdrExemption]? = nil,
            aiGatewayBudget: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayBudget]? = nil,
            aiGatewayBudgetOwnedBySelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayBudgetOwnedBySelf]? = nil,
            aiGatewayByokCredentials: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayByokCredentials]? = nil,
            aiGatewayCredits: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayCredits]? = nil,
            aiGatewayGuardrails: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayGuardrails]? = nil,
            aiGatewayInferenceHooks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayInferenceHooks]? = nil,
            aiGatewayPrivateModels: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayPrivateModels]? = nil,
            aiGatewayRules: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayRules]? = nil,
            aiGatewaySettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewaySettings]? = nil,
            aiGatewayTranscripts: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayTranscripts]? = nil,
            aiGatewayTranscriptsSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayTranscriptsSettings]? = nil,
            aiGatewayUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayUsage]? = nil,
            aiGatewayVirtualModelConfigs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiGatewayVirtualModelConfigs]? = nil,
            aiTranscriptsFromSelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiTranscriptsFromSelf]? = nil,
            aiTranscriptsFromTeam: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AiTranscriptsFromTeam]? = nil,
            alertRules: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AlertRules]? = nil,
            alerts: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Alerts]? = nil,
            aliasGlobal: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasGlobal]? = nil,
            aliasProject: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasProject]? = nil,
            aliasProtectionBypass: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AliasProtectionBypass]? = nil,
            analytics: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Analytics]? = nil,
            analyticsSampling: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AnalyticsSampling]? = nil,
            analyticsUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AnalyticsUsage]? = nil,
            apiKey: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKey]? = nil,
            apiKeyAiGateway: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKeyAiGateway]? = nil,
            apiKeyOwnedBySelf: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ApiKeyOwnedBySelf]? = nil,
            auditLog: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.AuditLog]? = nil,
            automation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Automation]? = nil,
            billingAddress: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingAddress]? = nil,
            billingInformation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInformation]? = nil,
            billingInvoice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoice]? = nil,
            billingInvoiceEmailRecipient: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoiceEmailRecipient]? = nil,
            billingInvoiceLanguage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingInvoiceLanguage]? = nil,
            billingPlan: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingPlan]? = nil,
            billingPurchaseOrder: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingPurchaseOrder]? = nil,
            billingRefund: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingRefund]? = nil,
            billingTaxId: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BillingTaxId]? = nil,
            blob: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Blob]? = nil,
            blobStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BlobStoreTokenSet]? = nil,
            budget: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Budget]? = nil,
            buildMachine: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BuildMachine]? = nil,
            buildMachineDefault: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BuildMachineDefault]? = nil,
            bulkRedirects: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.BulkRedirects]? = nil,
            cacheArtifact: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CacheArtifact]? = nil,
            cacheArtifactUsageEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CacheArtifactUsageEvent]? = nil,
            ciInvocations: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiInvocations]? = nil,
            ciLogs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiLogs]? = nil,
            ciRepository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CiRepository]? = nil,
            codeChecks: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CodeChecks]? = nil,
            codeOwners: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CodeOwners]? = nil,
            concurrentBuilds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConcurrentBuilds]? = nil,
            connect: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Connect]? = nil,
            connectConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectConfiguration]? = nil,
            connectConfigurationLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectConfigurationLink]? = nil,
            connectLogs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnectLogs]? = nil,
            connexClient: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClient]? = nil,
            connexClientAccess: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClientAccess]? = nil,
            connexClientProject: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexClientProject]? = nil,
            connexContact: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexContact]? = nil,
            connexInstallation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexInstallation]? = nil,
            connexToken: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ConnexToken]? = nil,
            cursorOriginInstallation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.CursorOriginInstallation]? = nil,
            dataCacheBillingSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DataCacheBillingSettings]? = nil,
            dataCacheNamespace: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DataCacheNamespace]? = nil,
            defaultDeploymentProtection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DefaultDeploymentProtection]? = nil,
            deployment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Deployment]? = nil,
            deploymentBuildLogs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentBuildLogs]? = nil,
            deploymentCheck: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheck]? = nil,
            deploymentCheckPreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheckPreview]? = nil,
            deploymentCheckReRunFromProductionBranch: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentCheckReRunFromProductionBranch]? = nil,
            deploymentPolicy: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPolicy]? = nil,
            deploymentPreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPreview]? = nil,
            deploymentPrivate: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPrivate]? = nil,
            deploymentProductionGit: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentProductionGit]? = nil,
            deploymentPromote: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentPromote]? = nil,
            deploymentProtectionException: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentProtectionException]? = nil,
            deploymentRollback: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentRollback]? = nil,
            deploymentV0: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DeploymentV0]? = nil,
            desktopDevice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DesktopDevice]? = nil,
            domain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Domain]? = nil,
            domainAcceptDelegation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainAcceptDelegation]? = nil,
            domainAuthCodes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainAuthCodes]? = nil,
            domainCertificate: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainCertificate]? = nil,
            domainCheckConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainCheckConfig]? = nil,
            domainMove: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainMove]? = nil,
            domainPurchase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainPurchase]? = nil,
            domainRecord: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainRecord]? = nil,
            domainTransferIn: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.DomainTransferIn]? = nil,
            drain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Drain]? = nil,
            drive: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Drive]? = nil,
            edgeCacheNamespace: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeCacheNamespace]? = nil,
            edgeConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfig]? = nil,
            edgeConfigItem: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigItem]? = nil,
            edgeConfigSchema: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigSchema]? = nil,
            edgeConfigToken: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EdgeConfigToken]? = nil,
            emaSetup: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EmaSetup]? = nil,
            endpointVerification: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.EndpointVerification]? = nil,
            environments: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Environments]? = nil,
            event: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Event]? = nil,
            fileUpload: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.FileUpload]? = nil,
            flagsExplorerSubscription: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.FlagsExplorerSubscription]? = nil,
            gitCredentialGrant: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GitCredentialGrant]? = nil,
            githubUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GithubUsage]? = nil,
            gitRepository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.GitRepository]? = nil,
            imageOptimizationNewPrice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ImageOptimizationNewPrice]? = nil,
            integration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Integration]? = nil,
            integrationAccount: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationAccount]? = nil,
            integrationConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfiguration]? = nil,
            integrationConfigurationProjects: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationProjects]? = nil,
            integrationConfigurationRole: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationRole]? = nil,
            integrationConfigurationTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationConfigurationTransfer]? = nil,
            integrationDeploymentAction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationDeploymentAction]? = nil,
            integrationEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationEvent]? = nil,
            integrationLog: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationLog]? = nil,
            integrationPullRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationPullRequest]? = nil,
            integrationResource: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResource]? = nil,
            integrationResourceData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceData]? = nil,
            integrationResourceReplCommand: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceReplCommand]? = nil,
            integrationResourceSecrets: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationResourceSecrets]? = nil,
            integrationSsoSession: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationSSOSession]? = nil,
            integrationStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationStoreTokenSet]? = nil,
            integrationStrict: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationStrict]? = nil,
            integrationVercelConfigurationOverride: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IntegrationVercelConfigurationOverride]? = nil,
            ipBlocking: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.IpBlocking]? = nil,
            job: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Job]? = nil,
            jobGlobal: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.JobGlobal]? = nil,
            kmsIssuer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsIssuer]? = nil,
            kmsProjectGrant: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsProjectGrant]? = nil,
            kmsSignature: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.KmsSignature]? = nil,
            logDrain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.LogDrain]? = nil,
            logs: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Logs]? = nil,
            logsPreset: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.LogsPreset]? = nil,
            marketplaceBillingData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceBillingData]? = nil,
            marketplaceExperimentationEdgeConfigData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceExperimentationEdgeConfigData]? = nil,
            marketplaceExperimentationItem: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceExperimentationItem]? = nil,
            marketplaceFlexCommit: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceFlexCommit]? = nil,
            marketplaceInstallationMember: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceInstallationMember]? = nil,
            marketplaceInvoice: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceInvoice]? = nil,
            marketplaceSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MarketplaceSettings]? = nil,
            messageboard: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Messageboard]? = nil,
            messageboardChannel: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardChannel]? = nil,
            messageboardMessage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardMessage]? = nil,
            messageboardModeration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardModeration]? = nil,
            messageboardReaction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardReaction]? = nil,
            messageboardTask: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MessageboardTask]? = nil,
            monitoring: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Monitoring]? = nil,
            monitoringAlert: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringAlert]? = nil,
            monitoringChart: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringChart]? = nil,
            monitoringQuery: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringQuery]? = nil,
            monitoringSettings: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.MonitoringSettings]? = nil,
            notificationCustomerBudget: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationCustomerBudget]? = nil,
            notificationDeploymentFailed: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDeploymentFailed]? = nil,
            notificationDomainConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainConfiguration]? = nil,
            notificationDomainExpire: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainExpire]? = nil,
            notificationDomainMoved: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainMoved]? = nil,
            notificationDomainPurchase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainPurchase]? = nil,
            notificationDomainRenewal: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainRenewal]? = nil,
            notificationDomainTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainTransfer]? = nil,
            notificationDomainUnverified: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationDomainUnverified]? = nil,
            notificationMonitoringAlert: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationMonitoringAlert]? = nil,
            notificationPaymentFailed: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationPaymentFailed]? = nil,
            notificationPreferences: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationPreferences]? = nil,
            notificationStatementOfReasons: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationStatementOfReasons]? = nil,
            notificationUsageAlert: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.NotificationUsageAlert]? = nil,
            oauth2Application: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Oauth2Application]? = nil,
            oauth2Connection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Oauth2Connection]? = nil,
            observabilityConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityConfiguration]? = nil,
            observabilityData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityData]? = nil,
            observabilityFunnel: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityFunnel]? = nil,
            observabilityNotebook: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ObservabilityNotebook]? = nil,
            oidcFederationPolicy: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OidcFederationPolicy]? = nil,
            onDemandBuild: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OnDemandBuild]? = nil,
            onDemandConcurrency: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OnDemandConcurrency]? = nil,
            openTelemetryEndpoint: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OpenTelemetryEndpoint]? = nil,
            optionsAllowlist: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OptionsAllowlist]? = nil,
            organization: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Organization]? = nil,
            organizationAdmin: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationAdmin]? = nil,
            organizationDomain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationDomain]? = nil,
            organizationMember: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationMember]? = nil,
            organizationTeam: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OrganizationTeam]? = nil,
            ownEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.OwnEvent]? = nil,
            pageIntegrity: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PageIntegrity]? = nil,
            passwordProtection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PasswordProtection]? = nil,
            passwordProtectionInvoiceItem: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PasswordProtectionInvoiceItem]? = nil,
            paymentMethod: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PaymentMethod]? = nil,
            perimeter: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Perimeter]? = nil,
            perimeterLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PerimeterLink]? = nil,
            permissions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PermissionsValue]? = nil,
            postgres: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Postgres]? = nil,
            postgresDatabase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresDatabase]? = nil,
            postgresDatabasePreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresDatabasePreview]? = nil,
            postgresStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PostgresStoreTokenSet]? = nil,
            previewDeploymentSuffix: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PreviewDeploymentSuffix]? = nil,
            privateCloudAccount: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateCloudAccount]? = nil,
            privateLinkEndpoint: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateLinkEndpoint]? = nil,
            privateNpmUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.PrivateNpmUsage]? = nil,
            productionAliasProtectionBypass: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProductionAliasProtectionBypass]? = nil,
            productionShareableLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProductionShareableLink]? = nil,
            project: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Project]? = nil,
            projectAccessGroup: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAccessGroup]? = nil,
            projectAnalyticsSampling: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAnalyticsSampling]? = nil,
            projectAnalyticsUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectAnalyticsUsage]? = nil,
            projectCheck: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectCheck]? = nil,
            projectCheckRun: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectCheckRun]? = nil,
            projectDeploymentExpiration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentExpiration]? = nil,
            projectDeploymentHook: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentHook]? = nil,
            projectDeploymentProtectionStrict: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDeploymentProtectionStrict]? = nil,
            projectDomain: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomain]? = nil,
            projectDomainCheckConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainCheckConfig]? = nil,
            projectDomainMove: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainMove]? = nil,
            projectDomainVerify: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectDomainVerify]? = nil,
            projectEnvVars: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVars]? = nil,
            projectEnvVarsProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVarsProduction]? = nil,
            projectEnvVarsUnownedByIntegration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEnvVarsUnownedByIntegration]? = nil,
            projectEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectEvent]? = nil,
            projectFlags: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlags]? = nil,
            projectFlagsOverride: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsOverride]? = nil,
            projectFlagsOverrideProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsOverrideProduction]? = nil,
            projectFlagsProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsProduction]? = nil,
            projectFlagsSdkKey: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFlagsSdkKey]? = nil,
            projectFromV0: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectFromV0]? = nil,
            projectId: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectId]? = nil,
            projectIntegrationConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectIntegrationConfiguration]? = nil,
            projectLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectLink]? = nil,
            projectMember: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectMember]? = nil,
            projectMonitoring: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectMonitoring]? = nil,
            projectOidcToken: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectOIDCToken]? = nil,
            projectPermissions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectPermissions]? = nil,
            projectProductionBranch: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectProductionBranch]? = nil,
            projectProtectionBypass: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectProtectionBypass]? = nil,
            projectRollingRelease: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectRollingRelease]? = nil,
            projectRoutes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectRoutes]? = nil,
            projectSetting: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSetting]? = nil,
            projectSupportCase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSupportCase]? = nil,
            projectSupportCaseComment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectSupportCaseComment]? = nil,
            projectTier: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTier]? = nil,
            projectTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransfer]? = nil,
            projectTransferIn: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferIn]? = nil,
            projectTransferOut: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferOut]? = nil,
            projectTransferRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectTransferRequest]? = nil,
            projectUsage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProjectUsage]? = nil,
            proTrialOnboarding: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ProTrialOnboarding]? = nil,
            rateLimit: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RateLimit]? = nil,
            redis: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Redis]? = nil,
            redisStoreTokenSet: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RedisStoreTokenSet]? = nil,
            remoteCaching: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.RemoteCaching]? = nil,
            repository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Repository]? = nil,
            samlConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SamlConfig]? = nil,
            schedule: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Schedule]? = nil,
            schedulePayload: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePayload]? = nil,
            schedulePayloadPreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePayloadPreview]? = nil,
            schedulePreview: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SchedulePreview]? = nil,
            seawallConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SeawallConfig]? = nil,
            secret: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Secret]? = nil,
            securityConfig: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SecurityConfig]? = nil,
            securityPlusConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SecurityPlusConfiguration]? = nil,
            sensitiveEnvironmentVariablePolicy: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SensitiveEnvironmentVariablePolicy]? = nil,
            setting: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Setting]? = nil,
            shareableLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ShareableLink]? = nil,
            shareableLinkStrict: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ShareableLinkStrict]? = nil,
            sharedEnvVarConnection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVarConnection]? = nil,
            sharedEnvVars: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVars]? = nil,
            sharedEnvVarsProduction: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SharedEnvVarsProduction]? = nil,
            skewProtection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SkewProtection]? = nil,
            space: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Space]? = nil,
            spaceRun: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SpaceRun]? = nil,
            storeIsLocked: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreIsLocked]? = nil,
            storeTokenSetSensitive: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreTokenSetSensitive]? = nil,
            storeTransfer: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.StoreTransfer]? = nil,
            supportCase: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SupportCase]? = nil,
            supportCaseComment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.SupportCaseComment]? = nil,
            team: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Team]? = nil,
            teamAccessRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamAccessRequest]? = nil,
            teamFellowMembership: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamFellowMembership]? = nil,
            teamGitExclusivity: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamGitExclusivity]? = nil,
            teamInvite: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInvite]? = nil,
            teamInviteCode: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInviteCode]? = nil,
            teamInviteLink: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamInviteLink]? = nil,
            teamJoin: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamJoin]? = nil,
            teamMemberMfaStatus: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamMemberMfaStatus]? = nil,
            teamMicrofrontends: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamMicrofrontends]? = nil,
            teamOwnMembership: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamOwnMembership]? = nil,
            teamOwnMembershipDisconnectSaml: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamOwnMembershipDisconnectSAML]? = nil,
            teamSudo: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamSudo]? = nil,
            teamTokenInvalidation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TeamTokenInvalidation]? = nil,
            token: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Token]? = nil,
            toolbarComment: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.ToolbarComment]? = nil,
            trustedIps: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TrustedIps]? = nil,
            trustedSources: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.TrustedSources]? = nil,
            usage: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Usage]? = nil,
            usageCycle: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UsageCycle]? = nil,
            user: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.User]? = nil,
            userConnection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserConnection]? = nil,
            userMfaConfiguration: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserMfaConfiguration]? = nil,
            userPreference: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserPreference]? = nil,
            userSudo: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.UserSudo]? = nil,
            v0Chat: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.V0Chat]? = nil,
            vcrRepository: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VcrRepository]? = nil,
            vercelAppInstallation: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAppInstallation]? = nil,
            vercelAppInstallationRequest: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAppInstallationRequest]? = nil,
            vercelAuth: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelAuth]? = nil,
            vercelRun: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VercelRun]? = nil,
            vpcPeeringConnection: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.VpcPeeringConnection]? = nil,
            webAnalytics: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAnalytics]? = nil,
            webAnalyticsPlan: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAnalyticsPlan]? = nil,
            webAuthn: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebAuthn]? = nil,
            webhook: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.Webhook]? = nil,
            webhookEvent: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WebhookEvent]? = nil,
            workflowRunData: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Permissions.WorkflowRunData]? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum ProtectionBypass: Hashable, Sendable, JSON.Coded {
        indirect case integrationAutomationBypass(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.IntegrationAutomationBypass)
        indirect case appAutomationBypass(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AppAutomationBypass)
        indirect case automationBypass(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionBypass.AutomationBypass)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectionConfig: Hashable, Sendable, JSON.Coded {
        @Named("sandboxUrls")
        public var sandboxUrls: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionConfig.SandboxUrls?

        public init(sandboxUrls: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ProtectionConfig.SandboxUrls? = nil) {
            self.sandboxUrls = sandboxUrls
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]
        @Named("buildMachine")
        public var buildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachine?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticTransition?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildQueue?
        @Named("elasticBuildMachine")
        public var elasticBuildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        public var fluid: Bool?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.FunctionDefaultMemoryType?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("buildMachineType")
        public var buildMachineType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineType?

        public init(
            functionDefaultRegions: [String],
            buildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachine? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineElasticTransition? = nil,
            buildMachineSelection: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineSelection? = nil,
            buildQueue: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildQueue? = nil,
            elasticBuildMachine: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.ElasticBuildMachine? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            fluid: Bool? = nil,
            functionDefaultMemoryType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.FunctionDefaultMemoryType? = nil,
            functionDefaultTimeout: Double? = nil,
            functionZeroConfigFailover: Bool? = nil,
            isNsnbDisabled: Bool? = nil,
            buildMachineType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.ResourceConfig.BuildMachineType? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollbackDescription: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var description: String
        public var principal: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal?
        @Named("userId")
        public var userId: String?
        public var username: String?

        public init(
            createdAt: Double,
            description: String,
            principal: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollbackDescription.Principal? = nil,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollingRelease: Hashable, Sendable, JSON.Coded {
        public var target: String
        @Named("canaryResponseHeader")
        public var canaryResponseHeader: Bool?
        public var stages: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollingRelease.Stages]?

        public init(target: String, canaryResponseHeader: Bool? = nil, stages: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.RollingRelease.Stages]? = nil) {
            self.target = target
            self.canaryResponseHeader = canaryResponseHeader
            self.stages = stages
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sandbox: Hashable, Sendable, JSON.Coded {
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox.FailoverRegions]?
        public var region: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox.Region?

        public init(
            failoverRegions: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox.FailoverRegions]? = nil,
            region: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Sandbox.Region? = nil
        ) {
            self.failoverRegions = failoverRegions
            self.region = region
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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
        public var botIdRoutes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.BotIdRoutes]?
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
        public var logHeaders: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.LogHeaders?
        @Named("managedRules")
        public var managedRules: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules?
        @Named("pageIntegrityEnabled")
        public var pageIntegrityEnabled: Bool?
        public var rulesets: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets]?

        public init(
            attackModeActiveUntil: Double? = nil,
            attackModeEnabled: Bool? = nil,
            attackModeUpdatedAt: Double? = nil,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.BotIdRoutes]? = nil,
            firewallBypassIps: [String]? = nil,
            firewallConfigVersion: Double? = nil,
            firewallEnabled: Bool? = nil,
            firewallSeawallEnabled: Bool? = nil,
            firewallUpdatedAt: Double? = nil,
            ja3Enabled: Bool? = nil,
            ja4Enabled: Bool? = nil,
            logHeaders: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.LogHeaders? = nil,
            managedRules: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.ManagedRules? = nil,
            pageIntegrityEnabled: Bool? = nil,
            rulesets: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Security.Rulesets]? = nil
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Services: Hashable, Sendable, JSON.Coded {
        @Named("serviceName")
        public var serviceName: String
        public var framework: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services.Framework?
        public var runtime: String?
        @Named("serviceType")
        public var serviceType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services.ServiceType?

        public init(
            serviceName: String,
            framework: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services.Framework? = nil,
            runtime: String? = nil,
            serviceType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Services.ServiceType? = nil
        ) {
            self.serviceName = serviceName
            self.framework = framework
            self.runtime = runtime
            self.serviceType = serviceType
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.DeploymentType
        @Named("april2026SecurityIncidentMigrationAppliedFrom")
        public var april2026SecurityIncidentMigrationAppliedFrom: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom?
        @Named("cve55182MigrationAppliedFrom")
        public var cve55182MigrationAppliedFrom: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.Cve55182MigrationAppliedFrom?

        public init(
            deploymentType: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.DeploymentType,
            april2026SecurityIncidentMigrationAppliedFrom: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.April2026SecurityIncidentMigrationAppliedFrom? = nil,
            cve55182MigrationAppliedFrom: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.SsoProtection.Cve55182MigrationAppliedFrom? = nil
        ) {
            self.deploymentType = deploymentType
            self.april2026SecurityIncidentMigrationAppliedFrom = april2026SecurityIncidentMigrationAppliedFrom
            self.cve55182MigrationAppliedFrom = cve55182MigrationAppliedFrom
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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
        public var plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Plan
        public var `private`: Bool
        @Named("readyState")
        public var readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadyState
        public let type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.TypeValue
        public var url: String
        public var alias: [String]?
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.AliasAssigned?
        @Named("aliasError")
        public var aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.AliasError?
        @Named("aliasFinal")
        public var aliasFinal: String?
        @Named("automaticAliases")
        public var automaticAliases: [String]?
        @Named("branchMatcher")
        public var branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.BranchMatcher?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Builds]?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        public var creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Creator?
        @Named("deletedAt")
        public var deletedAt: Double?
        public var forced: Bool?
        public var meta: [String: String]?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("oidcTokenClaims")
        public var oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.OidcTokenClaims?
        @Named("previewCommentsEnabled")
        public var previewCommentsEnabled: Bool?
        @Named("readyAt")
        public var readyAt: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadySubstate?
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
            plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Plan,
            private: Bool,
            readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadyState,
            url: String,
            alias: [String]? = nil,
            aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.AliasAssigned? = nil,
            aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.AliasError? = nil,
            aliasFinal: String? = nil,
            automaticAliases: [String]? = nil,
            branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.BranchMatcher? = nil,
            buildingAt: Double? = nil,
            builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Builds]? = nil,
            checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksConclusion? = nil,
            checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Creator? = nil,
            deletedAt: Double? = nil,
            forced: Bool? = nil,
            meta: [String: String]? = nil,
            monorepoManager: String? = nil,
            oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.OidcTokenClaims? = nil,
            previewCommentsEnabled: Bool? = nil,
            readyAt: Double? = nil,
            readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadySubstate? = nil,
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
            plan: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Plan,
            private: Bool,
            readyState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadyState,
            type: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.TypeValue,
            url: String,
            alias: [String]?,
            aliasAssigned: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.AliasAssigned?,
            aliasError: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.AliasError?,
            aliasFinal: String?,
            automaticAliases: [String]?,
            branchMatcher: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.BranchMatcher?,
            buildingAt: Double?,
            builds: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Builds]?,
            checksConclusion: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksConclusion?,
            checksState: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            creator: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.Creator?,
            deletedAt: Double?,
            forced: Bool?,
            meta: [String: String]?,
            monorepoManager: String?,
            oidcTokenClaims: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.OidcTokenClaims?,
            previewCommentsEnabled: Bool?,
            readyAt: Double?,
            readySubstate: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Targets.ReadySubstate?,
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

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case priority
        case other(String)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracing: Hashable, Sendable, JSON.Coded {
        public var domains: String?
        @Named("ignorePaths")
        public var ignorePaths: [String]?
        @Named("samplingRules")
        public var samplingRules: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules]?

        public init(domains: String? = nil, ignorePaths: [String]? = nil, samplingRules: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.Tracing.SamplingRules]? = nil) {
            self.domains = domains
            self.ignorePaths = ignorePaths
            self.samplingRules = samplingRules
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    public enum TrustedIps: Hashable, Sendable, JSON.Coded {
        indirect case addresses(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Addresses)
        indirect case object(VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedIps.Object)
        case other(JSON)
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        @Named("oidcProviders")
        public var oidcProviders: [String: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders]]?
        public var projects: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects]?

        public init(
            enableVercelCiSameRepository: Bool? = nil,
            oidcProviders: [String: [VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.OidcProviders]]? = nil,
            projects: [String: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.TrustedSources.Projects]? = nil
        ) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.oidcProviders = oidcProviders
            self.projects = projects
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageStatus: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.UsageStatus.Kind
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

        private init(
            kind: VercelContracts2.V1.Projects.Microfrontends.Reply.Update.UsageStatus.Kind,
            bypassThrottleUntil: Double?,
            exceededAllowanceUntil: Double?,
            teamThrottled: Bool?,
            throttled: Bool?
        ) {
            self.kind = kind
            self.bypassThrottleUntil = bypassThrottleUntil
            self.exceededAllowanceUntil = exceededAllowanceUntil
            self.teamThrottled = teamThrottled
            self.throttled = throttled
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelFlags: Hashable, Sendable, JSON.Coded {
        @Named("enabledAt")
        public var enabledAt: Double?

        public init(enabledAt: Double? = nil) {
            self.enabledAt = enabledAt
        }
    }
}

extension VercelContracts2.V1.Projects.Microfrontends.Reply.Update {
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
