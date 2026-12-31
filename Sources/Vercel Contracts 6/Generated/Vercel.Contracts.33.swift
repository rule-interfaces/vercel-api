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
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension VercelContracts6.V9 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var customEnvironments: VercelContracts6.V9.Projects.CustomEnvironments { get }
            var domains: VercelContracts6.V9.Projects.Domains { get }
            var env: VercelContracts6.V9.Projects.Env { get }
            func get(idOrName: String, _ query: VercelContracts6.V9.Projects.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts6.V9.Projects.Reply.Get
            func update(
                idOrName: String,
                _ query: VercelContracts6.V9.Projects.Request.UpdateQuery,
                _ request: VercelContracts6.V9.Projects.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Projects2
            func delete(idOrName: String, _ query: VercelContracts6.V9.Projects.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts6.V9.Projects: HTTP.Interface {}

extension VercelContracts6.V9.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v9/projects"
        \.idOrName
        HTTP.Query.form(VercelContracts6.V9.Projects.Request.GetQuery.self)
    }
}

extension VercelContracts6.V9.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v9/projects"
        \.idOrName
        HTTP.Query.form(VercelContracts6.V9.Projects.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts6.V9.Projects.Request.Update.self)
    }
}

extension VercelContracts6.V9.Projects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v9/projects"
        \.idOrName
        HTTP.Query.form(VercelContracts6.V9.Projects.Request.DeleteQuery.self)
    }
}

extension VercelContracts6.V9.Projects {
    public enum Request {}
}

extension VercelContracts6.V9.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("rollbackInfo")
        public var rollbackInfo: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(rollbackInfo: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.rollbackInfo = rollbackInfo
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V9.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V9.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("autoExposeSystemEnvs")
        public var autoExposeSystemEnvs: Bool?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("autoAssignCustomDomainsUpdatedBy")
        public var autoAssignCustomDomainsUpdatedBy: String?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("devCommand")
        public var devCommand: String?
        @Named("directoryListing")
        public var directoryListing: Bool?
        public var framework: VercelContracts6.V9.Projects.Request.Update.Framework?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitLFS")
        public var gitLfs: Bool?
        @Named("protectedSourcemaps")
        public var protectedSourcemaps: Bool?
        @Named("installCommand")
        public var installCommand: String?
        public var name: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V9.Projects.Request.Update.NodeVersion?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("previewDeploymentsDisabled")
        public var previewDeploymentsDisabled: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts6.V9.Projects.Request.Update.ResourceConfig?
        @Named("publicSource")
        public var publicSource: Bool?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String?
        @Named("serverlessFunctionZeroConfigFailover")
        public var serverlessFunctionZeroConfigFailover: Bool?
        @Named("skewProtectionBoundaryAt")
        public var skewProtectionBoundaryAt: Int64?
        @Named("skewProtectionMaxAge")
        public var skewProtectionMaxAge: Int64?
        @Named("skewProtectionAllowedDomains")
        public var skewProtectionAllowedDomains: [String]?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Bool?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Bool?
        @Named("enableAffectedProjectsDeployments")
        public var enableAffectedProjectsDeployments: Bool?
        @Named("enableExternalRewriteCaching")
        public var enableExternalRewriteCaching: Bool?
        @Named("staticIps")
        public var staticIps: Vercel.RefreshTokens?
        public var tracing: VercelContracts6.V9.Projects.Request.Update.Tracing?
        @Named("gitComments")
        public var gitComments: VercelContracts6.V9.Projects.Request.Update.GitComments?
        @Named("gitProviderOptions")
        public var gitProviderOptions: VercelContracts6.V9.Projects.Request.Update.GitProviderOptions?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: Vercel.OidcTokenConfig2?
        @Named("passwordProtection")
        public var passwordProtection: Vercel.PasswordProtection2?
        public var passport: Vercel.Passport2?
        public var sandbox: Vercel.Sandbox2?
        @Named("ssoProtection")
        public var ssoProtection: Vercel.SsoProtection?
        @Named("trustedIps")
        public var trustedIps: VercelContracts6.V9.Projects.Request.Update.TrustedIps?
        @Named("trustedSources")
        public var trustedSources: VercelContracts6.V9.Projects.Request.Update.TrustedSources?
        @Named("deploymentPolicy")
        public var deploymentPolicy: Vercel.DeploymentPolicy2?
        @Named("optionsAllowlist")
        public var optionsAllowlist: VercelContracts6.V9.Projects.Request.Update.OptionsAllowlist?
        @Named("connectConfigurations")
        public var connectConfigurations: [VercelContracts6.V9.Projects.Request.Update.ConnectConfigurations]?
        @Named("dismissedToasts")
        public var dismissedToasts: [VercelContracts6.V9.Projects.Request.Update.DismissedToasts]?

        @inline(never)
        public init(
            autoExposeSystemEnvs: Bool? = nil,
            autoAssignCustomDomains: Bool? = nil,
            autoAssignCustomDomainsUpdatedBy: String? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            devCommand: String? = nil,
            directoryListing: Bool? = nil,
            framework: VercelContracts6.V9.Projects.Request.Update.Framework? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            protectedSourcemaps: Bool? = nil,
            installCommand: String? = nil,
            name: String? = nil,
            nodeVersion: VercelContracts6.V9.Projects.Request.Update.NodeVersion? = nil,
            outputDirectory: String? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            resourceConfig: VercelContracts6.V9.Projects.Request.Update.ResourceConfig? = nil,
            publicSource: Bool? = nil,
            rootDirectory: String? = nil,
            serverlessFunctionRegion: String? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            skewProtectionBoundaryAt: Int64? = nil,
            skewProtectionMaxAge: Int64? = nil,
            skewProtectionAllowedDomains: [String]? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            enablePreviewFeedback: Bool? = nil,
            enableProductionFeedback: Bool? = nil,
            enableAffectedProjectsDeployments: Bool? = nil,
            enableExternalRewriteCaching: Bool? = nil,
            staticIps: Vercel.RefreshTokens? = nil,
            tracing: VercelContracts6.V9.Projects.Request.Update.Tracing? = nil,
            gitComments: VercelContracts6.V9.Projects.Request.Update.GitComments? = nil,
            gitProviderOptions: VercelContracts6.V9.Projects.Request.Update.GitProviderOptions? = nil,
            oidcTokenConfig: Vercel.OidcTokenConfig2? = nil,
            passwordProtection: Vercel.PasswordProtection2? = nil,
            passport: Vercel.Passport2? = nil,
            sandbox: Vercel.Sandbox2? = nil,
            ssoProtection: Vercel.SsoProtection? = nil,
            trustedIps: VercelContracts6.V9.Projects.Request.Update.TrustedIps? = nil,
            trustedSources: VercelContracts6.V9.Projects.Request.Update.TrustedSources? = nil,
            deploymentPolicy: Vercel.DeploymentPolicy2? = nil,
            optionsAllowlist: VercelContracts6.V9.Projects.Request.Update.OptionsAllowlist? = nil,
            connectConfigurations: [VercelContracts6.V9.Projects.Request.Update.ConnectConfigurations]? = nil,
            dismissedToasts: [VercelContracts6.V9.Projects.Request.Update.DismissedToasts]? = nil
        ) {
            self.autoExposeSystemEnvs = autoExposeSystemEnvs
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.autoAssignCustomDomainsUpdatedBy = autoAssignCustomDomainsUpdatedBy
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.customerSupportCodeVisibility = customerSupportCodeVisibility
            self.devCommand = devCommand
            self.directoryListing = directoryListing
            self.framework = framework
            self.gitForkProtection = gitForkProtection
            self.gitLfs = gitLfs
            self.protectedSourcemaps = protectedSourcemaps
            self.installCommand = installCommand
            self.name = name
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.previewDeploymentsDisabled = previewDeploymentsDisabled
            self.previewDeploymentSuffix = previewDeploymentSuffix
            self.resourceConfig = resourceConfig
            self.publicSource = publicSource
            self.rootDirectory = rootDirectory
            self.serverlessFunctionRegion = serverlessFunctionRegion
            self.serverlessFunctionZeroConfigFailover = serverlessFunctionZeroConfigFailover
            self.skewProtectionBoundaryAt = skewProtectionBoundaryAt
            self.skewProtectionMaxAge = skewProtectionMaxAge
            self.skewProtectionAllowedDomains = skewProtectionAllowedDomains
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.enablePreviewFeedback = enablePreviewFeedback
            self.enableProductionFeedback = enableProductionFeedback
            self.enableAffectedProjectsDeployments = enableAffectedProjectsDeployments
            self.enableExternalRewriteCaching = enableExternalRewriteCaching
            self.staticIps = staticIps
            self.tracing = tracing
            self.gitComments = gitComments
            self.gitProviderOptions = gitProviderOptions
            self.oidcTokenConfig = oidcTokenConfig
            self.passwordProtection = passwordProtection
            self.passport = passport
            self.sandbox = sandbox
            self.ssoProtection = ssoProtection
            self.trustedIps = trustedIps
            self.trustedSources = trustedSources
            self.deploymentPolicy = deploymentPolicy
            self.optionsAllowlist = optionsAllowlist
            self.connectConfigurations = connectConfigurations
            self.dismissedToasts = dismissedToasts
        }
    }
}

extension VercelContracts6.V9.Projects.Request {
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

extension VercelContracts6.V9.Projects {
    public enum Reply {}
}

extension VercelContracts6.V9.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var alias: [Vercel.Alias]
        @Named("defaultResourceConfig")
        public var defaultResourceConfig: Vercel.DefaultResourceConfig
        @Named("deploymentExpiration")
        public var deploymentExpiration: Vercel.DefaultExpirationSettings
        @Named("directoryListing")
        public var directoryListing: Bool
        public var id: String
        public var name: String
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V9.Projects.Reply.Get.NodeVersion
        @Named("resourceConfig")
        public var resourceConfig: Vercel.DefaultResourceConfig
        public var analytics: Vercel.Analytics?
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
        public var blobs: Vercel.Blobs?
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
        public var connectConfigurations: [Vercel.NewConnectConfigurations]?
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: Vercel.Creator4?
        public var crons: Vercel.Crons2?
        @Named("customEnvironments")
        public var customEnvironments: [Vercel.CustomEnvironments2]?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("dataCache")
        public var dataCache: Vercel.DataCache?
        @Named("deploymentPolicy")
        public var deploymentPolicy: Vercel.DeploymentPolicy?
        @Named("devCommand")
        public var devCommand: String?
        @Named("dismissedToasts")
        public var dismissedToasts: [Vercel.DismissedToasts]?
        @Named("enableAffectedProjectsDeployments")
        public var enableAffectedProjectsDeployments: Bool?
        @Named("enableExternalRewriteCaching")
        public var enableExternalRewriteCaching: Bool?
        @Named("enablePreviewFeedback")
        public var enablePreviewFeedback: Bool?
        @Named("enableProductionFeedback")
        public var enableProductionFeedback: Bool?
        public var env: [Vercel.Env]?
        public var expiration: Vercel.Expiration?
        public var features: Vercel.Features?
        public var framework: VercelContracts6.V9.Projects.Reply.Get.Framework?
        @Named("gitComments")
        public var gitComments: Vercel.GitComments?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitLFS")
        public var gitLfs: Bool?
        @Named("gitProviderOptions")
        public var gitProviderOptions: Vercel.GitProviderOptions?
        @Named("hasActiveBranches")
        public var hasActiveBranches: Bool?
        @Named("hasDeployments")
        public var hasDeployments: Bool?
        @Named("installCommand")
        public var installCommand: String?
        public var integrations: [VercelContracts6.V9.Projects.Reply.Get.Integrations]?
        @Named("internalRoutes")
        public var internalRoutes: [Vercel.InternalRoutes]?
        @Named("ipBuckets")
        public var ipBuckets: [Vercel.IpBuckets]?
        public var jobs: Vercel.DefaultProjectJobs?
        @Named("lastAliasRequest")
        public var lastAliasRequest: Vercel.LastAliasRequest?
        @Named("lastRollbackTarget")
        public var lastRollbackTarget: JSON?
        @Named("latestDeployments")
        public var latestDeployments: [Vercel.LatestDeployments]?
        public var link: Vercel.Link?
        public var live: Bool?
        public var microfrontends: Vercel.Microfrontends?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: Vercel.OidcTokenConfig?
        @Named("optionsAllowlist")
        public var optionsAllowlist: Vercel.OldOptionsAllowlist?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        public var passport: Vercel.Passport?
        @Named("passwordProtection")
        public var passwordProtection: Vercel.OldPasswordProtection2?
        public var paused: Bool?
        public var permissions: Vercel.Indirect<Vercel.Permissions>?
        @Named("previewDeploymentsDisabled")
        public var previewDeploymentsDisabled: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("productionDeploymentsFastLane")
        public var productionDeploymentsFastLane: Bool?
        @Named("protectedSourcemaps")
        public var protectedSourcemaps: Bool?
        @Named("protectionBypass")
        public var protectionBypass: [String: Vercel.ProtectionBypass]?
        @Named("protectionConfig")
        public var protectionConfig: Vercel.ProtectionConfig?
        @Named("rollbackDescription")
        public var rollbackDescription: Vercel.RollbackDescription?
        @Named("rollingRelease")
        public var rollingRelease: Vercel.RollingRelease?
        @Named("rootDirectory")
        public var rootDirectory: String?
        public var sandbox: Vercel.Sandbox?
        public var security: Vercel.Security?
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String?
        @Named("serverlessFunctionZeroConfigFailover")
        public var serverlessFunctionZeroConfigFailover: Bool?
        public var services: [Vercel.Services2]?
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
        public var speedInsights: Vercel.SpeedInsights?
        @Named("ssoProtection")
        public var ssoProtection: Vercel.OldSsoProtection2?
        @Named("staticIps")
        public var staticIps: Vercel.StaticIps?
        public var targets: [String: Vercel.Deployment2?]?
        public var tier: VercelContracts6.V9.Projects.Reply.Get.Tier?
        public var tracing: Vercel.Tracing?
        @Named("transferCompletedAt")
        public var transferCompletedAt: Double?
        @Named("transferredFromAccountId")
        public var transferredFromAccountId: String?
        @Named("transferStartedAt")
        public var transferStartedAt: Double?
        @Named("transferToAccountId")
        public var transferToAccountId: String?
        @Named("trustedIps")
        public var trustedIps: Vercel.TrustedIps?
        @Named("trustedSources")
        public var trustedSources: Vercel.TrustedSources?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("usageStatus")
        public var usageStatus: Vercel.UsageStatus?
        public var v0: Bool?
        @Named("v0Created")
        public var v0Created: Bool?
        @Named("vercelFlags")
        public var vercelFlags: Vercel.VercelFlags?
        @Named("webAnalytics")
        public var webAnalytics: Vercel.ProjectWebAnalytics?

        @inline(never)
        public init(
            accountId: String,
            alias: [Vercel.Alias],
            defaultResourceConfig: Vercel.DefaultResourceConfig,
            deploymentExpiration: Vercel.DefaultExpirationSettings,
            directoryListing: Bool,
            id: String,
            name: String,
            nodeVersion: VercelContracts6.V9.Projects.Reply.Get.NodeVersion,
            resourceConfig: Vercel.DefaultResourceConfig,
            analytics: Vercel.Analytics? = nil,
            appliedCve55182Migration: Bool? = nil,
            autoAssignCustomDomains: Bool? = nil,
            autoAssignCustomDomainsUpdatedBy: String? = nil,
            autoExposeSystemEnvs: Bool? = nil,
            avatar: String? = nil,
            avatarDarkMode: String? = nil,
            blobs: Vercel.Blobs? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            concurrencyBucketName: String? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            connectConfigurations: [Vercel.NewConnectConfigurations]? = nil,
            createdAt: Double? = nil,
            creator: Vercel.Creator4? = nil,
            crons: Vercel.Crons2? = nil,
            customEnvironments: [Vercel.CustomEnvironments2]? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            dataCache: Vercel.DataCache? = nil,
            deploymentPolicy: Vercel.DeploymentPolicy? = nil,
            devCommand: String? = nil,
            dismissedToasts: [Vercel.DismissedToasts]? = nil,
            enableAffectedProjectsDeployments: Bool? = nil,
            enableExternalRewriteCaching: Bool? = nil,
            enablePreviewFeedback: Bool? = nil,
            enableProductionFeedback: Bool? = nil,
            env: [Vercel.Env]? = nil,
            expiration: Vercel.Expiration? = nil,
            features: Vercel.Features? = nil,
            framework: VercelContracts6.V9.Projects.Reply.Get.Framework? = nil,
            gitComments: Vercel.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            gitProviderOptions: Vercel.GitProviderOptions? = nil,
            hasActiveBranches: Bool? = nil,
            hasDeployments: Bool? = nil,
            installCommand: String? = nil,
            integrations: [VercelContracts6.V9.Projects.Reply.Get.Integrations]? = nil,
            internalRoutes: [Vercel.InternalRoutes]? = nil,
            ipBuckets: [Vercel.IpBuckets]? = nil,
            jobs: Vercel.DefaultProjectJobs? = nil,
            lastAliasRequest: Vercel.LastAliasRequest? = nil,
            lastRollbackTarget: JSON? = nil,
            latestDeployments: [Vercel.LatestDeployments]? = nil,
            link: Vercel.Link? = nil,
            live: Bool? = nil,
            microfrontends: Vercel.Microfrontends? = nil,
            oidcTokenConfig: Vercel.OidcTokenConfig? = nil,
            optionsAllowlist: Vercel.OldOptionsAllowlist? = nil,
            outputDirectory: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            passport: Vercel.Passport? = nil,
            passwordProtection: Vercel.OldPasswordProtection2? = nil,
            paused: Bool? = nil,
            permissions: Vercel.Indirect<Vercel.Permissions>? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            productionDeploymentsFastLane: Bool? = nil,
            protectedSourcemaps: Bool? = nil,
            protectionBypass: [String: Vercel.ProtectionBypass]? = nil,
            protectionConfig: Vercel.ProtectionConfig? = nil,
            rollbackDescription: Vercel.RollbackDescription? = nil,
            rollingRelease: Vercel.RollingRelease? = nil,
            rootDirectory: String? = nil,
            sandbox: Vercel.Sandbox? = nil,
            security: Vercel.Security? = nil,
            serverlessFunctionRegion: String? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            services: [Vercel.Services2]? = nil,
            skewProtectionAllowedDomains: [String]? = nil,
            skewProtectionBoundaryAt: Double? = nil,
            skewProtectionMaxAge: Double? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            speedInsights: Vercel.SpeedInsights? = nil,
            ssoProtection: Vercel.OldSsoProtection2? = nil,
            staticIps: Vercel.StaticIps? = nil,
            targets: [String: Vercel.Deployment2?]? = nil,
            tier: VercelContracts6.V9.Projects.Reply.Get.Tier? = nil,
            tracing: Vercel.Tracing? = nil,
            transferCompletedAt: Double? = nil,
            transferredFromAccountId: String? = nil,
            transferStartedAt: Double? = nil,
            transferToAccountId: String? = nil,
            trustedIps: Vercel.TrustedIps? = nil,
            trustedSources: Vercel.TrustedSources? = nil,
            updatedAt: Double? = nil,
            usageStatus: Vercel.UsageStatus? = nil,
            v0: Bool? = nil,
            v0Created: Bool? = nil,
            vercelFlags: Vercel.VercelFlags? = nil,
            webAnalytics: Vercel.ProjectWebAnalytics? = nil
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
            self.integrations = integrations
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

extension VercelContracts6.V9.Projects.Reply.Get.Framework {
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

extension VercelContracts6.V9.Projects.Reply.Get.Integrations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        @Named("externalResourceId")
        public var externalResourceId: String

        public init(externalResourceId: String) {
            self.externalResourceId = externalResourceId
        }
    }
}

extension VercelContracts6.V9.Projects.Reply.Get.NodeVersion {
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

extension VercelContracts6.V9.Projects.Reply.Get.Tier {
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

extension VercelContracts6.V9.Projects.Reply.Get {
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

extension VercelContracts6.V9.Projects.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integrations: Hashable, Sendable, JSON.Coded {
        @Named("installationId")
        public var installationId: String
        public var resources: [VercelContracts6.V9.Projects.Reply.Get.Integrations.Resources]?

        public init(installationId: String, resources: [VercelContracts6.V9.Projects.Reply.Get.Integrations.Resources]? = nil) {
            self.installationId = installationId
            self.resources = resources
        }
    }
}

extension VercelContracts6.V9.Projects.Reply.Get {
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

extension VercelContracts6.V9.Projects.Reply.Get {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case priority
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.Framework {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "container": .container
            case "blitzjs": .blitzjs
            case "nextjs": .nextjs
            case "gatsby": .gatsby
            case "remix": .remix
            case "react-router": .reactRouter
            case "astro": .astro
            case "hexo": .hexo
            case "eleventy": .eleventy
            case "docusaurus-2": .docusaurus2
            case "docusaurus": .docusaurus
            case "preact": .preact
            case "solidstart-1": .solidstart1
            case "solidstart": .solidstart
            case "dojo": .dojo
            case "ember": .ember
            case "vue": .vue
            case "scully": .scully
            case "ionic-angular": .ionicAngular
            case "angular": .angular
            case "polymer": .polymer
            case "svelte": .svelte
            case "sveltekit": .sveltekit
            case "sveltekit-1": .sveltekit1
            case "ionic-react": .ionicReact
            case "create-react-app": .createReactApp
            case "gridsome": .gridsome
            case "umijs": .umijs
            case "sapper": .sapper
            case "saber": .saber
            case "stencil": .stencil
            case "nuxtjs": .nuxtjs
            case "redwoodjs": .redwoodjs
            case "hugo": .hugo
            case "jekyll": .jekyll
            case "brunch": .brunch
            case "middleman": .middleman
            case "zola": .zola
            case "hydrogen": .hydrogen
            case "vite": .vite
            case "tanstack-start": .tanstackStart
            case "tanstack-start-lovable": .tanstackStartLovable
            case "vitepress": .vitepress
            case "vuepress": .vuepress
            case "parcel": .parcel
            case "fastapi": .fastapi
            case "flask": .flask
            case "fasthtml": .fasthtml
            case "django": .django
            case "ash": .ash
            case "factory-eve": .factoryEve
            case "eve": .eve
            case "sanity": .sanity
            case "sanity-v2": .sanityV2
            case "storybook": .storybook
            case "nitro": .nitro
            case "hono": .hono
            case "express": .express
            case "h3": .h3
            case "koa": .koa
            case "nestjs": .nestjs
            case "adonisjs": .adonisjs
            case "elysia": .elysia
            case "fastify": .fastify
            case "xmcp": .xmcp
            case "python": .python
            case "ruby": .ruby
            case "rust": .rust
            case "axum": .axum
            case "actix-web": .actixWeb
            case "bun": .bun
            case "node": .node
            case "go": .go
            case "services": .services
            case "mastra": .mastra
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .container: "container"
        case .blitzjs: "blitzjs"
        case .nextjs: "nextjs"
        case .gatsby: "gatsby"
        case .remix: "remix"
        case .reactRouter: "react-router"
        case .astro: "astro"
        case .hexo: "hexo"
        case .eleventy: "eleventy"
        case .docusaurus2: "docusaurus-2"
        case .docusaurus: "docusaurus"
        case .preact: "preact"
        case .solidstart1: "solidstart-1"
        case .solidstart: "solidstart"
        case .dojo: "dojo"
        case .ember: "ember"
        case .vue: "vue"
        case .scully: "scully"
        case .ionicAngular: "ionic-angular"
        case .angular: "angular"
        case .polymer: "polymer"
        case .svelte: "svelte"
        case .sveltekit: "sveltekit"
        case .sveltekit1: "sveltekit-1"
        case .ionicReact: "ionic-react"
        case .createReactApp: "create-react-app"
        case .gridsome: "gridsome"
        case .umijs: "umijs"
        case .sapper: "sapper"
        case .saber: "saber"
        case .stencil: "stencil"
        case .nuxtjs: "nuxtjs"
        case .redwoodjs: "redwoodjs"
        case .hugo: "hugo"
        case .jekyll: "jekyll"
        case .brunch: "brunch"
        case .middleman: "middleman"
        case .zola: "zola"
        case .hydrogen: "hydrogen"
        case .vite: "vite"
        case .tanstackStart: "tanstack-start"
        case .tanstackStartLovable: "tanstack-start-lovable"
        case .vitepress: "vitepress"
        case .vuepress: "vuepress"
        case .parcel: "parcel"
        case .fastapi: "fastapi"
        case .flask: "flask"
        case .fasthtml: "fasthtml"
        case .django: "django"
        case .ash: "ash"
        case .factoryEve: "factory-eve"
        case .eve: "eve"
        case .sanity: "sanity"
        case .sanityV2: "sanity-v2"
        case .storybook: "storybook"
        case .nitro: "nitro"
        case .hono: "hono"
        case .express: "express"
        case .h3: "h3"
        case .koa: "koa"
        case .nestjs: "nestjs"
        case .adonisjs: "adonisjs"
        case .elysia: "elysia"
        case .fastify: "fastify"
        case .xmcp: "xmcp"
        case .python: "python"
        case .ruby: "ruby"
        case .rust: "rust"
        case .axum: "axum"
        case .actixWeb: "actix-web"
        case .bun: "bun"
        case .node: "node"
        case .go: "go"
        case .services: "services"
        case .mastra: "mastra"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.NodeVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "26.x": ._26X
            case "24.x": ._24X
            case "22.x": ._22X
            case "20.x": ._20X
            case "18.x": ._18X
            case "16.x": ._16X
            case "14.x": ._14X
            case "12.x": ._12X
            case "10.x": ._10X
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._26X: "26.x"
        case ._24X: "24.x"
        case ._22X: "22.x"
        case ._20X: "20.x"
        case ._18X: "18.x"
        case ._16X: "16.x"
        case ._14X: "14.x"
        case ._12X: "12.x"
        case ._10X: "10.x"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.ResourceConfig.BuildMachineSelection {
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

extension VercelContracts6.V9.Projects.Request.Update.ResourceConfig.FunctionDefaultMemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard_legacy": .standardLegacy
            case "standard": .standard
            case "performance": .performance
            case "performance_xl": .performanceXl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standardLegacy: "standard_legacy"
        case .standard: "standard"
        case .performance: "performance"
        case .performanceXl: "performance_xl"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oom-failure": .oomFailure
            case "enospc-failure": .enospcFailure
            case "build-timeout-failure": .buildTimeoutFailure
            case "basic-floor": .basicFloor
            case "high-peak-memory": .highPeakMemory
            case "sustained-high-cpu": .sustainedHighCpu
            case "high-peak-disk": .highPeakDisk
            case "long-build-duration": .longBuildDuration
            case "short-build-duration": .shortBuildDuration
            case "low-utilization": .lowUtilization
            case "enterprise-floor": .enterpriseFloor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oomFailure: "oom-failure"
        case .enospcFailure: "enospc-failure"
        case .buildTimeoutFailure: "build-timeout-failure"
        case .basicFloor: "basic-floor"
        case .highPeakMemory: "high-peak-memory"
        case .sustainedHighCpu: "sustained-high-cpu"
        case .highPeakDisk: "high-peak-disk"
        case .longBuildDuration: "long-build-duration"
        case .shortBuildDuration: "short-build-duration"
        case .lowUtilization: "low-utilization"
        case .enterpriseFloor: "enterprise-floor"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.ResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.ResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardLegacy
        case standard
        case performance
        case performanceXl
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.ResourceConfig {
    public enum BuildMachineElasticReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oomFailure
        case enospcFailure
        case buildTimeoutFailure
        case basicFloor
        case highPeakMemory
        case sustainedHighCpu
        case highPeakDisk
        case longBuildDuration
        case shortBuildDuration
        case lowUtilization
        case enterpriseFloor
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules.Env {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "preview": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .preview: "preview"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules.Destination {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "external": .external
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .external: "external"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingRules: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var env: VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules.Env?
        @Named("requestPath")
        public var requestPath: String?
        public var destination: VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules.Destination?

        public init(
            rate: Double,
            env: VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules.Env? = nil,
            requestPath: String? = nil,
            destination: VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules.Destination? = nil
        ) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.destination = destination
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.GitProviderOptions.CreateDeployments {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.GitProviderOptions {
    public enum CreateDeployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.TrustedIps.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
            case "production": .production
            case "prod_deployment_urls_and_all_previews": .prodDeploymentUrlsAndAllPreviews
            case "all_except_custom_domains": .allExceptCustomDomains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .preview: "preview"
        case .production: "production"
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.TrustedIps {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case production
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.TrustedIps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Addresses: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var note: String?

        public init(value: String, note: String? = nil) {
            self.value = value
            self.note = note
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.OptionsAllowlist {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paths: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cancel": .cancel
            case "accept": .accept
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "cancel"
        case .accept: "accept"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.PreviousValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.CurrentValue {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object {
    public enum PreviousValue: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object {
    public enum CurrentValue: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["previousValue", "currentValue"]) {
                    return .object(try VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("previousValue")
        public var previousValue: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.PreviousValue
        @Named("currentValue")
        public var currentValue: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.CurrentValue

        public init(
            previousValue: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.PreviousValue,
            currentValue: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object.CurrentValue
        ) {
            self.previousValue = previousValue
            self.currentValue = currentValue
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case accept
        case delete
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update.DismissedToasts {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case number(Double)
        indirect case object(VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    public enum Framework: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case container
        case blitzjs
        case nextjs
        case gatsby
        case remix
        case reactRouter
        case astro
        case hexo
        case eleventy
        case docusaurus2
        case docusaurus
        case preact
        case solidstart1
        case solidstart
        case dojo
        case ember
        case vue
        case scully
        case ionicAngular
        case angular
        case polymer
        case svelte
        case sveltekit
        case sveltekit1
        case ionicReact
        case createReactApp
        case gridsome
        case umijs
        case sapper
        case saber
        case stencil
        case nuxtjs
        case redwoodjs
        case hugo
        case jekyll
        case brunch
        case middleman
        case zola
        case hydrogen
        case vite
        case tanstackStart
        case tanstackStartLovable
        case vitepress
        case vuepress
        case parcel
        case fastapi
        case flask
        case fasthtml
        case django
        case ash
        case factoryEve
        case eve
        case sanity
        case sanityV2
        case storybook
        case nitro
        case hono
        case express
        case h3
        case koa
        case nestjs
        case adonisjs
        case elysia
        case fastify
        case xmcp
        case python
        case ruby
        case rust
        case axum
        case actixWeb
        case bun
        case node
        case go
        case services
        case mastra
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    public enum NodeVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _26X
        case _24X
        case _22X
        case _20X
        case _18X
        case _16X
        case _14X
        case _12X
        case _10X
        case other(String)
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildMachineType")
        public var buildMachineType: JSON?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts6.V9.Projects.Request.Update.ResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: Vercel.BuildQueue?
        public var fluid: Bool?
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts6.V9.Projects.Request.Update.ResourceConfig.FunctionDefaultMemoryType?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts6.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: Vercel.BuildMachineElasticTransition?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        @Named("buildMachine")
        public var buildMachine: Vercel.BuildMachine?

        public init(
            buildMachineType: JSON? = nil,
            buildMachineSelection: VercelContracts6.V9.Projects.Request.Update.ResourceConfig.BuildMachineSelection? = nil,
            buildQueue: Vercel.BuildQueue? = nil,
            fluid: Bool? = nil,
            functionDefaultRegions: [String]? = nil,
            functionDefaultTimeout: Double? = nil,
            functionDefaultMemoryType: VercelContracts6.V9.Projects.Request.Update.ResourceConfig.FunctionDefaultMemoryType? = nil,
            functionZeroConfigFailover: Bool? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts6.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: Vercel.BuildMachineElasticTransition? = nil,
            isNsnbDisabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            buildMachine: Vercel.BuildMachine? = nil
        ) {
            self.buildMachineType = buildMachineType
            self.buildMachineSelection = buildMachineSelection
            self.buildQueue = buildQueue
            self.fluid = fluid
            self.functionDefaultRegions = functionDefaultRegions
            self.functionDefaultTimeout = functionDefaultTimeout
            self.functionDefaultMemoryType = functionDefaultMemoryType
            self.functionZeroConfigFailover = functionZeroConfigFailover
            self.elasticConcurrencyEnabled = elasticConcurrencyEnabled
            self.buildMachineElasticLastUpdated = buildMachineElasticLastUpdated
            self.buildMachineElasticReason = buildMachineElasticReason
            self.buildMachineElasticTransition = buildMachineElasticTransition
            self.isNsnbDisabled = isNsnbDisabled
            self.enableFunctionsBeta = enableFunctionsBeta
            self.buildMachine = buildMachine
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracing: Hashable, Sendable, JSON.Coded {
        public var domains: String?
        @Named("ignorePaths")
        public var ignorePaths: [String]?
        @Named("samplingRules")
        public var samplingRules: [VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules]?

        public init(domains: String? = nil, ignorePaths: [String]? = nil, samplingRules: [VercelContracts6.V9.Projects.Request.Update.Tracing.SamplingRules]? = nil) {
            self.domains = domains
            self.ignorePaths = ignorePaths
            self.samplingRules = samplingRules
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitComments: Hashable, Sendable, JSON.Coded {
        @Named("onPullRequest")
        public var onPullRequest: Bool
        @Named("onCommit")
        public var onCommit: Bool

        public init(onPullRequest: Bool, onCommit: Bool) {
            self.onPullRequest = onPullRequest
            self.onCommit = onCommit
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("createDeployments")
        public var createDeployments: VercelContracts6.V9.Projects.Request.Update.GitProviderOptions.CreateDeployments?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?
        @Named("gitCommitStatus")
        public var gitCommitStatus: Bool?

        public init(
            createDeployments: VercelContracts6.V9.Projects.Request.Update.GitProviderOptions.CreateDeployments? = nil,
            disableRepositoryDispatchEvents: Bool? = nil,
            requireVerifiedCommits: Bool? = nil,
            gitCommitStatus: Bool? = nil
        ) {
            self.createDeployments = createDeployments
            self.disableRepositoryDispatchEvents = disableRepositoryDispatchEvents
            self.requireVerifiedCommits = requireVerifiedCommits
            self.gitCommitStatus = gitCommitStatus
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedIps: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts6.V9.Projects.Request.Update.TrustedIps.DeploymentType
        public var addresses: [VercelContracts6.V9.Projects.Request.Update.TrustedIps.Addresses]

        public init(deploymentType: VercelContracts6.V9.Projects.Request.Update.TrustedIps.DeploymentType, addresses: [VercelContracts6.V9.Projects.Request.Update.TrustedIps.Addresses]) {
            self.deploymentType = deploymentType
            self.addresses = addresses
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        public var projects: [String: Vercel.Projects3]?
        @Named("oidcProviders")
        public var oidcProviders: [String: [Vercel.OidcProviders]]?

        public init(enableVercelCiSameRepository: Bool? = nil, projects: [String: Vercel.Projects3]? = nil, oidcProviders: [String: [Vercel.OidcProviders]]? = nil) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.projects = projects
            self.oidcProviders = oidcProviders
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionsAllowlist: Hashable, Sendable, JSON.Coded {
        public var paths: [VercelContracts6.V9.Projects.Request.Update.OptionsAllowlist.Paths]

        public init(paths: [VercelContracts6.V9.Projects.Request.Update.OptionsAllowlist.Paths]) {
            self.paths = paths
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("envId")
        public var envId: String
        @Named("connectConfigurationId")
        public var connectConfigurationId: String
        public var passive: Bool
        @Named("buildsEnabled")
        public var buildsEnabled: Bool

        public init(envId: String, connectConfigurationId: String, passive: Bool, buildsEnabled: Bool) {
            self.envId = envId
            self.connectConfigurationId = connectConfigurationId
            self.passive = passive
            self.buildsEnabled = buildsEnabled
        }
    }
}

extension VercelContracts6.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissedToasts: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("dismissedAt")
        public var dismissedAt: Double
        public var action: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Action
        public var value: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value

        public init(
            key: String,
            dismissedAt: Double,
            action: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Action,
            value: VercelContracts6.V9.Projects.Request.Update.DismissedToasts.Value
        ) {
            self.key = key
            self.dismissedAt = dismissedAt
            self.action = action
            self.value = value
        }
    }
}
