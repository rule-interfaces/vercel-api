import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetProjectsReply: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var alias: [Vercel.Alias]
        @Named("deploymentExpiration")
        public var deploymentExpiration: Vercel.DefaultExpirationSettings
        @Named("directoryListing")
        public var directoryListing: Bool
        public var id: String
        public var name: String
        @Named("nodeVersion")
        public var nodeVersion: Vercel.GetProjectsReply.NodeVersion
        @Named("resourceConfig")
        public var resourceConfig: Vercel.DefaultResourceConfig
        @Named("serverlessFunctionRegion")
        public var serverlessFunctionRegion: String
        public var analytics: Vercel.Analytics?
        @Named("appliedCve55182Migration")
        public var appliedCve55182Migration: Bool?
        @Named("autoAssignCustomDomains")
        public var autoAssignCustomDomains: Bool?
        @Named("autoAssignCustomDomainsUpdatedBy")
        public var autoAssignCustomDomainsUpdatedBy: String?
        @Named("autoExposeSystemEnvs")
        public var autoExposeSystemEnvs: Bool?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("createdAt")
        public var createdAt: Double?
        public var creator: Vercel.Creator4?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("devCommand")
        public var devCommand: String?
        public var env: [Vercel.Env]?
        public var expiration: Vercel.Expiration?
        public var framework: Vercel.GetProjectsReply.Framework?
        @Named("gitComments")
        public var gitComments: Vercel.GitComments?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitProviderOptions")
        public var gitProviderOptions: Vercel.GitProviderOptions?
        @Named("hasActiveBranches")
        public var hasActiveBranches: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("internalRoutes")
        public var internalRoutes: [Vercel.InternalRoutes]?
        @Named("ipBuckets")
        public var ipBuckets: [Vercel.IpBuckets]?
        @Named("latestDeployments")
        public var latestDeployments: [Vercel.LatestDeployments]?
        public var link: Vercel.Link?
        public var live: Bool?
        @Named("oidcTokenConfig")
        public var oidcTokenConfig: Vercel.OidcTokenConfig?
        @Named("outputDirectory")
        public var outputDirectory: String?
        public var passport: Vercel.Passport?
        @Named("passwordProtection")
        public var passwordProtection: JSON?
        public var paused: Bool?
        @Named("rollingRelease")
        public var rollingRelease: Vercel.RollingRelease?
        @Named("rootDirectory")
        public var rootDirectory: String?
        public var security: Vercel.GetProjectsReply.Security?
        @Named("serverlessFunctionZeroConfigFailover")
        public var serverlessFunctionZeroConfigFailover: Bool?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("speedInsights")
        public var speedInsights: Vercel.SpeedInsights?
        @Named("ssoProtection")
        public var ssoProtection: Vercel.OldSsoProtection2?
        public var targets: [String: Vercel.Deployment2?]?
        public var tier: Vercel.GetProjectsReply.Tier?
        @Named("transferCompletedAt")
        public var transferCompletedAt: Double?
        @Named("transferredFromAccountId")
        public var transferredFromAccountId: String?
        @Named("transferStartedAt")
        public var transferStartedAt: Double?
        @Named("transferToAccountId")
        public var transferToAccountId: String?
        @Named("trustedSources")
        public var trustedSources: Vercel.TrustedSources?
        @Named("updatedAt")
        public var updatedAt: Double?
        @Named("webAnalytics")
        public var webAnalytics: Vercel.ProjectWebAnalytics?

        @inline(never)
        public init(
            accountId: String,
            alias: [Vercel.Alias],
            deploymentExpiration: Vercel.DefaultExpirationSettings,
            directoryListing: Bool,
            id: String,
            name: String,
            nodeVersion: Vercel.GetProjectsReply.NodeVersion,
            resourceConfig: Vercel.DefaultResourceConfig,
            serverlessFunctionRegion: String,
            analytics: Vercel.Analytics? = nil,
            appliedCve55182Migration: Bool? = nil,
            autoAssignCustomDomains: Bool? = nil,
            autoAssignCustomDomainsUpdatedBy: String? = nil,
            autoExposeSystemEnvs: Bool? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            createdAt: Double? = nil,
            creator: Vercel.Creator4? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            devCommand: String? = nil,
            env: [Vercel.Env]? = nil,
            expiration: Vercel.Expiration? = nil,
            framework: Vercel.GetProjectsReply.Framework? = nil,
            gitComments: Vercel.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitProviderOptions: Vercel.GitProviderOptions? = nil,
            hasActiveBranches: Bool? = nil,
            installCommand: String? = nil,
            internalRoutes: [Vercel.InternalRoutes]? = nil,
            ipBuckets: [Vercel.IpBuckets]? = nil,
            latestDeployments: [Vercel.LatestDeployments]? = nil,
            link: Vercel.Link? = nil,
            live: Bool? = nil,
            oidcTokenConfig: Vercel.OidcTokenConfig? = nil,
            outputDirectory: String? = nil,
            passport: Vercel.Passport? = nil,
            passwordProtection: JSON? = nil,
            paused: Bool? = nil,
            rollingRelease: Vercel.RollingRelease? = nil,
            rootDirectory: String? = nil,
            security: Vercel.GetProjectsReply.Security? = nil,
            serverlessFunctionZeroConfigFailover: Bool? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            speedInsights: Vercel.SpeedInsights? = nil,
            ssoProtection: Vercel.OldSsoProtection2? = nil,
            targets: [String: Vercel.Deployment2?]? = nil,
            tier: Vercel.GetProjectsReply.Tier? = nil,
            transferCompletedAt: Double? = nil,
            transferredFromAccountId: String? = nil,
            transferStartedAt: Double? = nil,
            transferToAccountId: String? = nil,
            trustedSources: Vercel.TrustedSources? = nil,
            updatedAt: Double? = nil,
            webAnalytics: Vercel.ProjectWebAnalytics? = nil
        ) {
            self.accountId = accountId
            self.alias = alias
            self.deploymentExpiration = deploymentExpiration
            self.directoryListing = directoryListing
            self.id = id
            self.name = name
            self.nodeVersion = nodeVersion
            self.resourceConfig = resourceConfig
            self.serverlessFunctionRegion = serverlessFunctionRegion
            self.analytics = analytics
            self.appliedCve55182Migration = appliedCve55182Migration
            self.autoAssignCustomDomains = autoAssignCustomDomains
            self.autoAssignCustomDomainsUpdatedBy = autoAssignCustomDomainsUpdatedBy
            self.autoExposeSystemEnvs = autoExposeSystemEnvs
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.createdAt = createdAt
            self.creator = creator
            self.customerSupportCodeVisibility = customerSupportCodeVisibility
            self.devCommand = devCommand
            self.env = env
            self.expiration = expiration
            self.framework = framework
            self.gitComments = gitComments
            self.gitForkProtection = gitForkProtection
            self.gitProviderOptions = gitProviderOptions
            self.hasActiveBranches = hasActiveBranches
            self.installCommand = installCommand
            self.internalRoutes = internalRoutes
            self.ipBuckets = ipBuckets
            self.latestDeployments = latestDeployments
            self.link = link
            self.live = live
            self.oidcTokenConfig = oidcTokenConfig
            self.outputDirectory = outputDirectory
            self.passport = passport
            self.passwordProtection = passwordProtection
            self.paused = paused
            self.rollingRelease = rollingRelease
            self.rootDirectory = rootDirectory
            self.security = security
            self.serverlessFunctionZeroConfigFailover = serverlessFunctionZeroConfigFailover
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.speedInsights = speedInsights
            self.ssoProtection = ssoProtection
            self.targets = targets
            self.tier = tier
            self.transferCompletedAt = transferCompletedAt
            self.transferredFromAccountId = transferredFromAccountId
            self.transferStartedAt = transferStartedAt
            self.transferToAccountId = transferToAccountId
            self.trustedSources = trustedSources
            self.updatedAt = updatedAt
            self.webAnalytics = webAnalytics
        }
    }
}

extension Vercel.GetProjectsReply.Framework {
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

extension Vercel.GetProjectsReply.NodeVersion {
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

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Handle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "finalize": .finalize
            case "init": .`init`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finalize: "finalize"
        case .`init`: "init"
        case .other(let value): value
        }
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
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

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Erl.Algo {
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

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Erl {
    public enum Algo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedWindow
        case tokenBucket
        case other(String)
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.LogHeaders {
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

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case challenge
        case deny
        case log
        case rateLimit
        case redirect
        case other(String)
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Erl: Hashable, Sendable, JSON.Coded {
        public var algo: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Erl.Algo
        public var keys: [String]
        public var limit: Double
        public var window: Double

        public init(algo: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Erl.Algo, keys: [String], limit: Double, window: Double) {
            self.algo = algo
            self.keys = keys
            self.limit = limit
            self.window = window
        }
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.Op {
    public var description: String { rawValue }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case append
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestHeaders = "request.headers"
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes {
    public enum Handle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finalize
        case `init`
        case other(String)
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mitigate: Hashable, Sendable, JSON.Coded {
        public var action: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Action
        public var ruleId: String
        public var erl: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Erl?
        public var logHeaders: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.LogHeaders?
        public var ttl: Double?

        public init(
            action: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Action,
            ruleId: String,
            erl: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.Erl? = nil,
            logHeaders: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate.LogHeaders? = nil,
            ttl: Double? = nil
        ) {
            self.action = action
            self.ruleId = ruleId
            self.erl = erl
            self.logHeaders = logHeaders
            self.ttl = ttl
        }
    }
}

extension Vercel.GetProjectsReply.Security.FirewallRoutes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.Op
        public var target: Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.Target
        public let type: Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.TypeValue

        public init(args: String, target: Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.Target) {
            self.args = args
            self.target = target
            self.op = .append
            self.type = .requestHeaders
        }

        private init(
            args: String,
            op: Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.Op,
            target: Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.Target,
            type: Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms.TypeValue
        ) {
            self.args = args
            self.op = op
            self.target = target
            self.type = type
        }
    }
}

extension Vercel.GetProjectsReply.Security.LogHeaders {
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

extension Vercel.GetProjectsReply.Security {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirewallRoutes: Hashable, Sendable, JSON.Coded {
        public var dest: String?
        public var handle: Vercel.GetProjectsReply.Security.FirewallRoutes.Handle?
        public var has: [Vercel.Has2]?
        public var missing: [Vercel.Has2]?
        public var mitigate: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate?
        public var responseHas: [Vercel.ResponseHas]?
        public var responseMissing: [Vercel.ResponseHas]?
        public var src: Vercel.Value3?
        public var status: Double?
        @Named("tierRequirement")
        public var tierRequirement: String?
        public var transforms: [Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms]?

        public init(
            dest: String? = nil,
            handle: Vercel.GetProjectsReply.Security.FirewallRoutes.Handle? = nil,
            has: [Vercel.Has2]? = nil,
            missing: [Vercel.Has2]? = nil,
            mitigate: Vercel.GetProjectsReply.Security.FirewallRoutes.Mitigate? = nil,
            responseHas: [Vercel.ResponseHas]? = nil,
            responseMissing: [Vercel.ResponseHas]? = nil,
            src: Vercel.Value3? = nil,
            status: Double? = nil,
            tierRequirement: String? = nil,
            transforms: [Vercel.GetProjectsReply.Security.FirewallRoutes.Transforms]? = nil
        ) {
            self.dest = dest
            self.handle = handle
            self.has = has
            self.missing = missing
            self.mitigate = mitigate
            self.responseHas = responseHas
            self.responseMissing = responseMissing
            self.src = src
            self.status = status
            self.tierRequirement = tierRequirement
            self.transforms = transforms
        }
    }
}

extension Vercel.GetProjectsReply.Security {
    public enum LogHeaders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case empty(String)
        case other(JSON)
    }
}

extension Vercel.GetProjectsReply.Tier {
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

extension Vercel.GetProjectsReply {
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

extension Vercel.GetProjectsReply {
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

extension Vercel.GetProjectsReply {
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
        public var botIdRoutes: [Vercel.BotIdRoutes]?
        @Named("firewallBypassIps")
        public var firewallBypassIps: [String]?
        @Named("firewallConfigVersion")
        public var firewallConfigVersion: Double?
        @Named("firewallEnabled")
        public var firewallEnabled: Bool?
        @Named("firewallRoutes")
        public var firewallRoutes: [Vercel.GetProjectsReply.Security.FirewallRoutes]?
        @Named("firewallSeawallEnabled")
        public var firewallSeawallEnabled: Bool?
        @Named("firewallUpdatedAt")
        public var firewallUpdatedAt: Double?
        @Named("ja3Enabled")
        public var ja3Enabled: Bool?
        @Named("ja4Enabled")
        public var ja4Enabled: Bool?
        public var logHeaders: Vercel.GetProjectsReply.Security.LogHeaders?
        @Named("managedRules")
        public var managedRules: Vercel.ManagedRules?
        @Named("pageIntegrityEnabled")
        public var pageIntegrityEnabled: Bool?
        @Named("requestLogsKey")
        public var requestLogsKey: [String]?
        public var rulesets: [String: Vercel.Rulesets]?

        public init(
            attackModeActiveUntil: Double? = nil,
            attackModeEnabled: Bool? = nil,
            attackModeUpdatedAt: Double? = nil,
            botIdEnabled: Bool? = nil,
            botIdRoutes: [Vercel.BotIdRoutes]? = nil,
            firewallBypassIps: [String]? = nil,
            firewallConfigVersion: Double? = nil,
            firewallEnabled: Bool? = nil,
            firewallRoutes: [Vercel.GetProjectsReply.Security.FirewallRoutes]? = nil,
            firewallSeawallEnabled: Bool? = nil,
            firewallUpdatedAt: Double? = nil,
            ja3Enabled: Bool? = nil,
            ja4Enabled: Bool? = nil,
            logHeaders: Vercel.GetProjectsReply.Security.LogHeaders? = nil,
            managedRules: Vercel.ManagedRules? = nil,
            pageIntegrityEnabled: Bool? = nil,
            requestLogsKey: [String]? = nil,
            rulesets: [String: Vercel.Rulesets]? = nil
        ) {
            self.attackModeActiveUntil = attackModeActiveUntil
            self.attackModeEnabled = attackModeEnabled
            self.attackModeUpdatedAt = attackModeUpdatedAt
            self.botIdEnabled = botIdEnabled
            self.botIdRoutes = botIdRoutes
            self.firewallBypassIps = firewallBypassIps
            self.firewallConfigVersion = firewallConfigVersion
            self.firewallEnabled = firewallEnabled
            self.firewallRoutes = firewallRoutes
            self.firewallSeawallEnabled = firewallSeawallEnabled
            self.firewallUpdatedAt = firewallUpdatedAt
            self.ja3Enabled = ja3Enabled
            self.ja4Enabled = ja4Enabled
            self.logHeaders = logHeaders
            self.managedRules = managedRules
            self.pageIntegrityEnabled = pageIntegrityEnabled
            self.requestLogsKey = requestLogsKey
            self.rulesets = rulesets
        }
    }
}

extension Vercel.GetProjectsReply {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case priority
        case other(String)
    }
}
