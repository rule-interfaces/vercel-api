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

extension VercelContracts12.Storage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var blob: VercelContracts12.Storage.Stores.Blob { get }
            func get(id: String, _ query: VercelContracts12.Storage.Stores.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts12.Storage.Stores.Reply.Get
        }
    }
}

extension VercelContracts12.Storage.Stores: HTTP.Interface {}

extension VercelContracts12.Storage.Stores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/stores"
        \.id
        HTTP.Query.form(VercelContracts12.Storage.Stores.Request.GetQuery.self)
    }
}

extension VercelContracts12.Storage.Stores {
    public enum Request {}
}

extension VercelContracts12.Storage.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("skip-metadata")
        public var skipMetadata: Bool?
        @Named("include-guides")
        public var includeGuides: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(skipMetadata: Bool? = nil, includeGuides: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.skipMetadata = skipMetadata
            self.includeGuides = includeGuides
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts12.Storage.Stores {
    public enum Reply {}
}

extension VercelContracts12.Storage.Stores.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var store: VercelContracts12.Storage.Stores.Reply.Get.Store

        public init(store: VercelContracts12.Storage.Stores.Reply.Get.Store) {
            self.store = store
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers.List {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bitbucket": .bitbucket
            case "github": .github
            case "gitlab": .gitlab
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bitbucket: "bitbucket"
        case .github: "github"
        case .gitlab: "gitlab"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers.List.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git {
    public enum Providers: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers.List])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Git: Hashable, Sendable, JSON.Coded {
        public var providers: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers
        public var owners: [String]?
        public var repos: [String]?

        public init(providers: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git.Providers, owners: [String]? = nil, repos: [String]? = nil) {
            self.providers = providers
            self.owners = owners
            self.repos = repos
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var environments: [String]
        public var slug: String

        public init(environments: [String], slug: String) {
            self.environments = environments
            self.slug = slug
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Framework {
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

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployments: Hashable, Sendable, JSON.Coded {
        public var actions: [VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Deployments.Actions]
        public var required: Bool

        public init(actions: [VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Deployments.Actions], required: Bool) {
            self.actions = actions
            self.required = required
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata {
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

extension VercelContracts12.Storage.Stores.Reply.Get.Store.Status {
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

extension VercelContracts12.Storage.Stores.Reply.Get.Store.BillingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blob": .blob
            case "edge-config": .edgeConfig
            case "integration": .integration
            case "postgres": .postgres
            case "redis": .redis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blob: "blob"
        case .edgeConfig: "edge-config"
        case .integration: "integration"
        case .postgres: "postgres"
        case .redis: "redis"
        case .other(let value): value
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectFilter: Hashable, Sendable, JSON.Coded {
        public var git: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git?

        public init(git: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter.Git? = nil) {
            self.git = git
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsMetadata: Hashable, Sendable, JSON.Coded {
        public var environments: [String]
        @Named("environmentVariables")
        public var environmentVariables: [String]
        public var id: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var deployments: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Deployments?
        @Named("envVarPrefix")
        public var envVarPrefix: String?
        public var framework: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Framework?
        @Named("latestDeployment")
        public var latestDeployment: String?
        @Named("makeEnvVarsSensitive")
        public var makeEnvVarsSensitive: Bool?
        @Named("secretsOutdated")
        public var secretsOutdated: Bool?

        public init(
            environments: [String],
            environmentVariables: [String],
            id: String,
            name: String,
            projectId: String,
            deployments: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Deployments? = nil,
            envVarPrefix: String? = nil,
            framework: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata.Framework? = nil,
            latestDeployment: String? = nil,
            makeEnvVarsSensitive: Bool? = nil,
            secretsOutdated: Bool? = nil
        ) {
            self.environments = environments
            self.environmentVariables = environmentVariables
            self.id = id
            self.name = name
            self.projectId = projectId
            self.deployments = deployments
            self.envVarPrefix = envVarPrefix
            self.framework = framework
            self.latestDeployment = latestDeployment
            self.makeEnvVarsSensitive = makeEnvVarsSensitive
            self.secretsOutdated = secretsOutdated
        }
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store {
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

extension VercelContracts12.Storage.Stores.Reply.Get.Store {
    public enum BillingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case other(String)
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get.Store {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blob
        case edgeConfig
        case integration
        case postgres
        case redis
        case other(String)
    }
}

extension VercelContracts12.Storage.Stores.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        @Named("projectsMetadata")
        public var projectsMetadata: [VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata]
        @Named("usageQuotaExceeded")
        public var usageQuotaExceeded: Bool
        @Named("billingState")
        public var billingState: VercelContracts12.Storage.Stores.Reply.Get.Store.BillingState
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var type: VercelContracts12.Storage.Stores.Reply.Get.Store.TypeValue
        @Named("projectFilter")
        public var projectFilter: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter?
        public var status: VercelContracts12.Storage.Stores.Reply.Get.Store.Status?
        @Named("totalConnectedProjects")
        public var totalConnectedProjects: Double?
        @Named("inactiveDeletesAt")
        public var inactiveDeletesAt: Double?
        public var locked: Bool?
        @Named("lockedUpdatedAt")
        public var lockedUpdatedAt: Double?
        @Named("lockedUpdatedBy")
        public var lockedUpdatedBy: String?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            projectsMetadata: [VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectsMetadata],
            usageQuotaExceeded: Bool,
            billingState: VercelContracts12.Storage.Stores.Reply.Get.Store.BillingState,
            createdAt: Double,
            id: String,
            name: String,
            ownerId: String,
            type: VercelContracts12.Storage.Stores.Reply.Get.Store.TypeValue,
            projectFilter: VercelContracts12.Storage.Stores.Reply.Get.Store.ProjectFilter? = nil,
            status: VercelContracts12.Storage.Stores.Reply.Get.Store.Status? = nil,
            totalConnectedProjects: Double? = nil,
            inactiveDeletesAt: Double? = nil,
            locked: Bool? = nil,
            lockedUpdatedAt: Double? = nil,
            lockedUpdatedBy: String? = nil,
            updatedAt: Double? = nil
        ) {
            self.projectsMetadata = projectsMetadata
            self.usageQuotaExceeded = usageQuotaExceeded
            self.billingState = billingState
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.type = type
            self.projectFilter = projectFilter
            self.status = status
            self.totalConnectedProjects = totalConnectedProjects
            self.inactiveDeletesAt = inactiveDeletesAt
            self.locked = locked
            self.lockedUpdatedAt = lockedUpdatedAt
            self.lockedUpdatedBy = lockedUpdatedBy
            self.updatedAt = updatedAt
        }
    }
}
