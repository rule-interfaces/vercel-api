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

extension VercelContracts4.V1.Microfrontends.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(
                groupId: String,
                _ query: VercelContracts4.V1.Microfrontends.Groups.Projects.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List
        }
    }
}

extension VercelContracts4.V1.Microfrontends.Groups.Projects: HTTP.Interface {}

extension VercelContracts4.V1.Microfrontends.Groups.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/microfrontends/groups"
        \.groupId
        "projects"
        HTTP.Query.form(VercelContracts4.V1.Microfrontends.Groups.Projects.Request.ListQuery.self)
    }
}

extension VercelContracts4.V1.Microfrontends.Groups.Projects {
    public enum Request {}
}

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts4.V1.Microfrontends.Groups.Projects {
    public enum Reply {}
}

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var projects: [VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects]

        public init(projects: [VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects]) {
            self.projects = projects
        }
    }
}

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Framework {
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

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.NodeVersion {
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

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tier {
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

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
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

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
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

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case priority
        case other(String)
    }
}

extension VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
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
        public var nodeVersion: VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.NodeVersion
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
        public var expiration: Vercel.Expiration?
        public var features: Vercel.Features?
        public var framework: VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Framework?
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
        public var tier: VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tier?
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
            nodeVersion: VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.NodeVersion,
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
            expiration: Vercel.Expiration? = nil,
            features: Vercel.Features? = nil,
            framework: VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Framework? = nil,
            gitComments: Vercel.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            gitProviderOptions: Vercel.GitProviderOptions? = nil,
            hasActiveBranches: Bool? = nil,
            hasDeployments: Bool? = nil,
            installCommand: String? = nil,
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
            tier: VercelContracts4.V1.Microfrontends.Groups.Projects.Reply.List.Projects.Tier? = nil,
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
