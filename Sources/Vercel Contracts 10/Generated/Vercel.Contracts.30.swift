import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types

extension VercelContracts10.V9.Projects {
    public enum Request {}
}

extension VercelContracts10.V9.Projects.Request {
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

extension VercelContracts10.V9.Projects.Request {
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

extension VercelContracts10.V9.Projects.Request {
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
        public var framework: VercelContracts10.V9.Projects.Request.Update.Framework?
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
        public var nodeVersion: VercelContracts10.V9.Projects.Request.Update.NodeVersion?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("previewDeploymentsDisabled")
        public var previewDeploymentsDisabled: Bool?
        @Named("previewDeploymentSuffix")
        public var previewDeploymentSuffix: String?
        @Named("resourceConfig")
        public var resourceConfig: VercelContracts10.V9.Projects.Request.Update.ResourceConfig?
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
        public var staticIps: VercelContracts10.V9.Projects.Request.Update.StaticIps?
        public var tracing: VercelContracts10.V9.Projects.Request.Update.Tracing?
        @Named("gitComments")
        public var gitComments: VercelContracts10.V9.Projects.Request.Update.GitComments?
        @Named("gitProviderOptions")
        public var gitProviderOptions: VercelContracts10.V9.Projects.Request.Update.GitProviderOptions?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: VercelContracts10.V9.Projects.Request.Update.OidcTokenConfig?
        @Named("passwordProtection")
        public var passwordProtection: VercelContracts10.V9.Projects.Request.Update.PasswordProtection?
        public var passport: VercelContracts10.V9.Projects.Request.Update.Passport?
        public var sandbox: VercelContracts10.V9.Projects.Request.Update.Sandbox?
        @Named("ssoProtection")
        public var ssoProtection: VercelContracts10.V9.Projects.Request.Update.SsoProtection?
        @Named("trustedIps")
        public var trustedIps: VercelContracts10.V9.Projects.Request.Update.TrustedIps?
        @Named("trustedSources")
        public var trustedSources: VercelContracts10.V9.Projects.Request.Update.TrustedSources?
        @Named("deploymentPolicy")
        public var deploymentPolicy: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy?
        @Named("optionsAllowlist")
        public var optionsAllowlist: VercelContracts10.V9.Projects.Request.Update.OptionsAllowlist?
        @Named("connectConfigurations")
        public var connectConfigurations: [VercelContracts10.V9.Projects.Request.Update.ConnectConfigurations]?
        @Named("dismissedToasts")
        public var dismissedToasts: [VercelContracts10.V9.Projects.Request.Update.DismissedToasts]?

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
            framework: VercelContracts10.V9.Projects.Request.Update.Framework? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            protectedSourcemaps: Bool? = nil,
            installCommand: String? = nil,
            name: String? = nil,
            nodeVersion: VercelContracts10.V9.Projects.Request.Update.NodeVersion? = nil,
            outputDirectory: String? = nil,
            previewDeploymentsDisabled: Bool? = nil,
            previewDeploymentSuffix: String? = nil,
            resourceConfig: VercelContracts10.V9.Projects.Request.Update.ResourceConfig? = nil,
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
            staticIps: VercelContracts10.V9.Projects.Request.Update.StaticIps? = nil,
            tracing: VercelContracts10.V9.Projects.Request.Update.Tracing? = nil,
            gitComments: VercelContracts10.V9.Projects.Request.Update.GitComments? = nil,
            gitProviderOptions: VercelContracts10.V9.Projects.Request.Update.GitProviderOptions? = nil,
            oidcTokenConfig: VercelContracts10.V9.Projects.Request.Update.OidcTokenConfig? = nil,
            passwordProtection: VercelContracts10.V9.Projects.Request.Update.PasswordProtection? = nil,
            passport: VercelContracts10.V9.Projects.Request.Update.Passport? = nil,
            sandbox: VercelContracts10.V9.Projects.Request.Update.Sandbox? = nil,
            ssoProtection: VercelContracts10.V9.Projects.Request.Update.SsoProtection? = nil,
            trustedIps: VercelContracts10.V9.Projects.Request.Update.TrustedIps? = nil,
            trustedSources: VercelContracts10.V9.Projects.Request.Update.TrustedSources? = nil,
            deploymentPolicy: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy? = nil,
            optionsAllowlist: VercelContracts10.V9.Projects.Request.Update.OptionsAllowlist? = nil,
            connectConfigurations: [VercelContracts10.V9.Projects.Request.Update.ConnectConfigurations]? = nil,
            dismissedToasts: [VercelContracts10.V9.Projects.Request.Update.DismissedToasts]? = nil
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

extension VercelContracts10.V9.Projects.Request {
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

extension VercelContracts10.V9.Projects.Request.Update.Framework {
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

extension VercelContracts10.V9.Projects.Request.Update.NodeVersion {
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

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineSelection {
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

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildQueue.Configuration {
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

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildQueue {
    public enum Configuration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skipNamespaceQueue
        case waitForNamespaceQueue
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.FunctionDefaultMemoryType {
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

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticReason {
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

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticTransition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "upgrade": .upgrade
            case "downgrade": .downgrade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upgrade: "upgrade"
        case .downgrade: "downgrade"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticTransition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upgrade
        case downgrade
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachine.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "x86_64": .x8664
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .x8664: "x86_64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachine {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case x8664
        case arm64
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig {
    public enum BuildMachineSelection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elastic
        case fixed
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildQueue: Hashable, Sendable, JSON.Coded {
        public var configuration: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildQueue.Configuration?

        public init(configuration: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildQueue.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig {
    public enum FunctionDefaultMemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standardLegacy
        case standard
        case performance
        case performanceXl
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig {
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

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachineElasticTransition: Hashable, Sendable, JSON.Coded {
        public var at: Double
        public var direction: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticTransition.Direction
        @Named("algorithmVersion")
        public var algorithmVersion: String

        public init(at: Double, direction: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticTransition.Direction, algorithmVersion: String) {
            self.at = at
            self.direction = direction
            self.algorithmVersion = algorithmVersion
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.ResourceConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildMachine: Hashable, Sendable, JSON.Coded {
        public var architecture: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachine.Architecture?

        public init(architecture: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachine.Architecture? = nil) {
            self.architecture = architecture
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules.Env {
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

extension VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules.Destination {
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

extension VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules {
    public enum Env: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules {
    public enum Destination: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingRules: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var env: VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules.Env?
        @Named("requestPath")
        public var requestPath: String?
        public var destination: VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules.Destination?

        public init(
            rate: Double,
            env: VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules.Env? = nil,
            requestPath: String? = nil,
            destination: VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules.Destination? = nil
        ) {
            self.rate = rate
            self.env = env
            self.requestPath = requestPath
            self.destination = destination
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.GitProviderOptions.CreateDeployments {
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

extension VercelContracts10.V9.Projects.Request.Update.GitProviderOptions {
    public enum CreateDeployments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.OidcTokenConfig.IssuerMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.OidcTokenConfig {
    public enum IssuerMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case global
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.PasswordProtection.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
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
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.PasswordProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Passport.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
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
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Passport {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Sandbox.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Sandbox.FailoverRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iad1": .iad1
            case "sfo1": .sfo1
            case "cle1": .cle1
            case "cdg1": .cdg1
            case "fra1": .fra1
            case "arn1": .arn1
            case "sin1": .sin1
            case "pdx1": .pdx1
            case "lhr1": .lhr1
            case "icn1": .icn1
            case "bom1": .bom1
            case "cpt1": .cpt1
            case "dub1": .dub1
            case "gru1": .gru1
            case "hkg1": .hkg1
            case "syd1": .syd1
            case "yul1": .yul1
            case "hnd1": .hnd1
            case "kix1": .kix1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iad1: "iad1"
        case .sfo1: "sfo1"
        case .cle1: "cle1"
        case .cdg1: "cdg1"
        case .fra1: "fra1"
        case .arn1: "arn1"
        case .sin1: "sin1"
        case .pdx1: "pdx1"
        case .lhr1: "lhr1"
        case .icn1: "icn1"
        case .bom1: "bom1"
        case .cpt1: "cpt1"
        case .dub1: "dub1"
        case .gru1: "gru1"
        case .hkg1: "hkg1"
        case .syd1: "syd1"
        case .yul1: "yul1"
        case .hnd1: "hnd1"
        case .kix1: "kix1"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Sandbox {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.Sandbox {
    public enum FailoverRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iad1
        case sfo1
        case cle1
        case cdg1
        case fra1
        case arn1
        case sin1
        case pdx1
        case lhr1
        case icn1
        case bom1
        case cpt1
        case dub1
        case gru1
        case hkg1
        case syd1
        case yul1
        case hnd1
        case kix1
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.SsoProtection.DeploymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "preview": .preview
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
        case .prodDeploymentUrlsAndAllPreviews: "prod_deployment_urls_and_all_previews"
        case .allExceptCustomDomains: "all_except_custom_domains"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.SsoProtection {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.TrustedIps.DeploymentType {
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

extension VercelContracts10.V9.Projects.Request.Update.TrustedIps {
    public enum DeploymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case preview
        case production
        case prodDeploymentUrlsAndAllPreviews
        case allExceptCustomDomains
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.TrustedIps {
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

extension VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]?
        public var preset: String?

        public init(slugs: [String]? = nil, preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]?
        public var preset: String?

        public init(slugs: [String]? = nil, preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAllow: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow.To
        public var from: VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow.From

        public init(
            to: VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow.To,
            from: VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow.From
        ) {
            self.to = to
            self.from = from
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.TrustedSources.OidcProviders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct To: Hashable, Sendable, JSON.Coded {
        public var slugs: [String]?
        public var preset: String?

        public init(slugs: [String]? = nil, preset: String? = nil) {
            self.slugs = slugs
            self.preset = preset
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var label: String?
        @Named("customAllow")
        public var customAllow: [VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow]?

        public init(label: String? = nil, customAllow: [VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects.CustomAllow]? = nil) {
            self.label = label
            self.customAllow = customAllow
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.TrustedSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcProviders: Hashable, Sendable, JSON.Coded {
        public var to: VercelContracts10.V9.Projects.Request.Update.TrustedSources.OidcProviders.To
        public var claims: [String: [String]]
        public var label: String?

        public init(to: VercelContracts10.V9.Projects.Request.Update.TrustedSources.OidcProviders.To, claims: [String: [String]], label: String? = nil) {
            self.to = to
            self.claims = claims
            self.label = label
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.Target {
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

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.TypeValue
        public var target: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.Target

        public init(target: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.TypeValue,
            target: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System.Target
        ) {
            self.type = type
            self.target = target
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.Custom.TypeValue
        @Named("environmentId")
        public var environmentId: String

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.Custom.TypeValue, environmentId: String) {
            self.type = type
            self.environmentId = environmentId
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Org.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "bitbucket": .bitbucket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .bitbucket: "bitbucket"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Org {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case bitbucket
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Gitlab.Provider {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Gitlab {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("gitlab") {
                    return .gitlab(try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Gitlab.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["provider", "org"]) {
                    return .org(try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Org.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .org(let value): try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Org.coder.json(value)
                case .gitlab(let value): try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Gitlab.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Org: Hashable, Sendable, JSON.Coded {
        public var provider: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Org.Provider
        public var org: String
        public var repo: String?

        public init(provider: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Org.Provider, org: String, repo: String? = nil) {
            self.provider = provider
            self.org = org
            self.repo = repo
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
        public let provider: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Gitlab.Provider
        public var namespace: String
        public var project: String?

        public init(namespace: String, project: String? = nil) {
            self.namespace = namespace
            self.project = project
            self.provider = .gitlab
        }

        private init(provider: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Gitlab.Provider, namespace: String, project: String?) {
            self.provider = provider
            self.namespace = namespace
            self.project = project
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.System)
        indirect case custom(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List {
    public enum Sources: Hashable, Sendable, JSON.Coded {
        indirect case org(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Org)
        indirect case gitlab(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources.Gitlab)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments]
        public var sources: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Environments],
            sources: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.Target {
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

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case preview
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.Custom.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.Custom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("system") {
                    return .system(try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom") {
                    return .custom(try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.Custom.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .system(let value): try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.coder.json(value)
                case .custom(let value): try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.TypeValue
        public var target: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.Target

        public init(target: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.Target) {
            self.target = target
            self.type = .system
        }

        private init(
            type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.TypeValue,
            target: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System.Target
        ) {
            self.type = type
            self.target = target
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.Custom.TypeValue
        @Named("environmentId")
        public var environmentId: String

        public init(environmentId: String) {
            self.environmentId = environmentId
            self.type = .custom
        }

        private init(type: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.Custom.TypeValue, environmentId: String) {
            self.type = type
            self.environmentId = environmentId
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "git": .git
            case "cli": .cli
            case "rest-api": .restApi
            case "deploy-hook": .deployHook
            case "integration": .integration
            case "v0": .v0
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .git: "git"
        case .cli: "cli"
        case .restApi: "rest-api"
        case .deployHook: "deploy-hook"
        case .integration: "integration"
        case .v0: "v0"
        case .other(let value): value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List {
    public enum Environments: Hashable, Sendable, JSON.Coded {
        indirect case system(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.System)
        indirect case custom(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments.Custom)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case git
        case cli
        case restApi
        case deployHook
        case integration
        case v0
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var environments: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments]
        public var sources: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Sources]

        public init(
            enabled: Bool,
            environments: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Environments],
            sources: [VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List.Sources]
        ) {
            self.enabled = enabled
            self.environments = environments
            self.sources = sources
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object {
    public enum GitSources: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources.List])
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object {
    public enum DeploymentSources: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources.List])
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("gitSources")
        public var gitSources: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources?
        @Named("deploymentSources")
        public var deploymentSources: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources?

        public init(
            gitSources: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.GitSources? = nil,
            deploymentSources: VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object.DeploymentSources? = nil
        ) {
            self.gitSources = gitSources
            self.deploymentSources = deploymentSources
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.OptionsAllowlist {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Paths: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Action {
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

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.PreviousValue {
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

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.CurrentValue {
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

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object {
    public enum PreviousValue: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object {
    public enum CurrentValue: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["previousValue", "currentValue"]) {
                    return .object(try VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.coder.parse(json: json))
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
                case .object(let value): try VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("previousValue")
        public var previousValue: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.PreviousValue
        @Named("currentValue")
        public var currentValue: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.CurrentValue

        public init(
            previousValue: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.PreviousValue,
            currentValue: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object.CurrentValue
        ) {
            self.previousValue = previousValue
            self.currentValue = currentValue
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case accept
        case delete
        case other(String)
    }
}

extension VercelContracts10.V9.Projects.Request.Update.DismissedToasts {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case number(Double)
        indirect case object(VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value.Object)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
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

extension VercelContracts10.V9.Projects.Request.Update {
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

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceConfig: Hashable, Sendable, JSON.Coded {
        @Named("buildMachineType")
        public var buildMachineType: JSON?
        @Named("buildMachineSelection")
        public var buildMachineSelection: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineSelection?
        @Named("buildQueue")
        public var buildQueue: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildQueue?
        public var fluid: Bool?
        @Named("functionDefaultRegions")
        public var functionDefaultRegions: [String]?
        @Named("functionDefaultTimeout")
        public var functionDefaultTimeout: Double?
        @Named("functionDefaultMemoryType")
        public var functionDefaultMemoryType: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.FunctionDefaultMemoryType?
        @Named("functionZeroConfigFailover")
        public var functionZeroConfigFailover: Bool?
        @Named("elasticConcurrencyEnabled")
        public var elasticConcurrencyEnabled: Bool?
        @Named("buildMachineElasticLastUpdated")
        public var buildMachineElasticLastUpdated: Double?
        @Named("buildMachineElasticReason")
        public var buildMachineElasticReason: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticReason?
        @Named("buildMachineElasticTransition")
        public var buildMachineElasticTransition: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticTransition?
        @Named("isNSNBDisabled")
        public var isNsnbDisabled: Bool?
        @Named("enableFunctionsBeta")
        public var enableFunctionsBeta: Bool?
        @Named("buildMachine")
        public var buildMachine: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachine?

        public init(
            buildMachineType: JSON? = nil,
            buildMachineSelection: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineSelection? = nil,
            buildQueue: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildQueue? = nil,
            fluid: Bool? = nil,
            functionDefaultRegions: [String]? = nil,
            functionDefaultTimeout: Double? = nil,
            functionDefaultMemoryType: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.FunctionDefaultMemoryType? = nil,
            functionZeroConfigFailover: Bool? = nil,
            elasticConcurrencyEnabled: Bool? = nil,
            buildMachineElasticLastUpdated: Double? = nil,
            buildMachineElasticReason: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticReason? = nil,
            buildMachineElasticTransition: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachineElasticTransition? = nil,
            isNsnbDisabled: Bool? = nil,
            enableFunctionsBeta: Bool? = nil,
            buildMachine: VercelContracts10.V9.Projects.Request.Update.ResourceConfig.BuildMachine? = nil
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

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticIps: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tracing: Hashable, Sendable, JSON.Coded {
        public var domains: String?
        @Named("ignorePaths")
        public var ignorePaths: [String]?
        @Named("samplingRules")
        public var samplingRules: [VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules]?

        public init(domains: String? = nil, ignorePaths: [String]? = nil, samplingRules: [VercelContracts10.V9.Projects.Request.Update.Tracing.SamplingRules]? = nil) {
            self.domains = domains
            self.ignorePaths = ignorePaths
            self.samplingRules = samplingRules
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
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

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("createDeployments")
        public var createDeployments: VercelContracts10.V9.Projects.Request.Update.GitProviderOptions.CreateDeployments?
        @Named("disableRepositoryDispatchEvents")
        public var disableRepositoryDispatchEvents: Bool?
        @Named("requireVerifiedCommits")
        public var requireVerifiedCommits: Bool?
        @Named("gitCommitStatus")
        public var gitCommitStatus: Bool?

        public init(
            createDeployments: VercelContracts10.V9.Projects.Request.Update.GitProviderOptions.CreateDeployments? = nil,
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

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcTokenConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("issuerMode")
        public var issuerMode: VercelContracts10.V9.Projects.Request.Update.OidcTokenConfig.IssuerMode?

        public init(enabled: Bool? = nil, issuerMode: VercelContracts10.V9.Projects.Request.Update.OidcTokenConfig.IssuerMode? = nil) {
            self.enabled = enabled
            self.issuerMode = issuerMode
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts10.V9.Projects.Request.Update.PasswordProtection.DeploymentType
        public var password: String?

        public init(deploymentType: VercelContracts10.V9.Projects.Request.Update.PasswordProtection.DeploymentType, password: String? = nil) {
            self.deploymentType = deploymentType
            self.password = password
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passport: Hashable, Sendable, JSON.Coded {
        @Named("connectorId")
        public var connectorId: String
        @Named("deploymentType")
        public var deploymentType: VercelContracts10.V9.Projects.Request.Update.Passport.DeploymentType?

        public init(connectorId: String, deploymentType: VercelContracts10.V9.Projects.Request.Update.Passport.DeploymentType? = nil) {
            self.connectorId = connectorId
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sandbox: Hashable, Sendable, JSON.Coded {
        public var region: VercelContracts10.V9.Projects.Request.Update.Sandbox.Region?
        @Named("failoverRegions")
        public var failoverRegions: [VercelContracts10.V9.Projects.Request.Update.Sandbox.FailoverRegions]?

        public init(region: VercelContracts10.V9.Projects.Request.Update.Sandbox.Region? = nil, failoverRegions: [VercelContracts10.V9.Projects.Request.Update.Sandbox.FailoverRegions]? = nil) {
            self.region = region
            self.failoverRegions = failoverRegions
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProtection: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts10.V9.Projects.Request.Update.SsoProtection.DeploymentType

        public init(deploymentType: VercelContracts10.V9.Projects.Request.Update.SsoProtection.DeploymentType) {
            self.deploymentType = deploymentType
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedIps: Hashable, Sendable, JSON.Coded {
        @Named("deploymentType")
        public var deploymentType: VercelContracts10.V9.Projects.Request.Update.TrustedIps.DeploymentType
        public var addresses: [VercelContracts10.V9.Projects.Request.Update.TrustedIps.Addresses]

        public init(deploymentType: VercelContracts10.V9.Projects.Request.Update.TrustedIps.DeploymentType, addresses: [VercelContracts10.V9.Projects.Request.Update.TrustedIps.Addresses]) {
            self.deploymentType = deploymentType
            self.addresses = addresses
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedSources: Hashable, Sendable, JSON.Coded {
        @Named("enableVercelCiSameRepository")
        public var enableVercelCiSameRepository: Bool?
        public var projects: [String: VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects]?
        @Named("oidcProviders")
        public var oidcProviders: [String: [VercelContracts10.V9.Projects.Request.Update.TrustedSources.OidcProviders]]?

        public init(
            enableVercelCiSameRepository: Bool? = nil,
            projects: [String: VercelContracts10.V9.Projects.Request.Update.TrustedSources.Projects]? = nil,
            oidcProviders: [String: [VercelContracts10.V9.Projects.Request.Update.TrustedSources.OidcProviders]]? = nil
        ) {
            self.enableVercelCiSameRepository = enableVercelCiSameRepository
            self.projects = projects
            self.oidcProviders = oidcProviders
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    public enum DeploymentPolicy: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts10.V9.Projects.Request.Update.DeploymentPolicy.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OptionsAllowlist: Hashable, Sendable, JSON.Coded {
        public var paths: [VercelContracts10.V9.Projects.Request.Update.OptionsAllowlist.Paths]

        public init(paths: [VercelContracts10.V9.Projects.Request.Update.OptionsAllowlist.Paths]) {
            self.paths = paths
        }
    }
}

extension VercelContracts10.V9.Projects.Request.Update {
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

extension VercelContracts10.V9.Projects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissedToasts: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("dismissedAt")
        public var dismissedAt: Double
        public var action: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Action
        public var value: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value

        public init(
            key: String,
            dismissedAt: Double,
            action: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Action,
            value: VercelContracts10.V9.Projects.Request.Update.DismissedToasts.Value
        ) {
            self.key = key
            self.dismissedAt = dismissedAt
            self.action = action
            self.value = value
        }
    }
}
