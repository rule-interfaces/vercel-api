public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Vercel_Types

extension VercelContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogDrains: LogDrains.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: VercelContracts5.V1.LogDrains.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts5.V1.LogDrains.Reply.Get
            func delete(id: String, _ query: VercelContracts5.V1.LogDrains.Request.DeleteQuery) async throws(Vercel.Failure)
            func list(_ query: VercelContracts5.V1.LogDrains.Request.ListQuery) async throws(Vercel.Failure) -> [VercelContracts5.V1.LogDrains.Reply.List]
            func create(_ query: VercelContracts5.V1.LogDrains.Request.CreateQuery, _ request: VercelContracts5.V1.LogDrains.Request.Create) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts5.V1.LogDrains: HTTP.Interface {}

extension VercelContracts5.V1.LogDrains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/log-drains"
        \.id
        HTTP.Query.form(VercelContracts5.V1.LogDrains.Request.GetQuery.self)
    }
}

extension VercelContracts5.V1.LogDrains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/log-drains"
        \.id
        HTTP.Query.form(VercelContracts5.V1.LogDrains.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V1.LogDrains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/log-drains"
        HTTP.Query.form(VercelContracts5.V1.LogDrains.Request.ListQuery.self)
    }
}

extension VercelContracts5.V1.LogDrains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/log-drains"
        HTTP.Query.form(VercelContracts5.V1.LogDrains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V1.LogDrains.Request.Create.self)
    }
}

extension VercelContracts5.V1.LogDrains {
    public enum Request {}
}

extension VercelContracts5.V1.LogDrains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.LogDrains.Request {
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

extension VercelContracts5.V1.LogDrains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("projectIdOrName")
        public var projectIdOrName: String?
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, projectIdOrName: String? = nil, includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.projectIdOrName = projectIdOrName
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.LogDrains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("includeSecrets")
        public var includeSecrets: Bool?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(includeSecrets: Bool? = nil, teamId: String? = nil, slug: String? = nil) {
            self.includeSecrets = includeSecrets
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V1.LogDrains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("deliveryFormat")
        public var deliveryFormat: VercelContracts5.V1.LogDrains.Request.Create.DeliveryFormat
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sources: [VercelContracts5.V1.LogDrains.Request.Create.Sources]
        public var headers: [String: String]?
        @Named("projectIds")
        public var projectIds: [String]?
        public var environments: [VercelContracts5.V1.LogDrains.Request.Create.Environments]?
        public var secret: String?
        @Named("samplingRate")
        public var samplingRate: Double?
        public var name: String?

        public init(
            deliveryFormat: VercelContracts5.V1.LogDrains.Request.Create.DeliveryFormat,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sources: [VercelContracts5.V1.LogDrains.Request.Create.Sources],
            headers: [String: String]? = nil,
            projectIds: [String]? = nil,
            environments: [VercelContracts5.V1.LogDrains.Request.Create.Environments]? = nil,
            secret: String? = nil,
            samplingRate: Double? = nil,
            name: String? = nil
        ) {
            self.deliveryFormat = deliveryFormat
            self.url = url
            self.sources = sources
            self.headers = headers
            self.projectIds = projectIds
            self.environments = environments
            self.secret = secret
            self.samplingRate = samplingRate
            self.name = name
        }
    }
}

extension VercelContracts5.V1.LogDrains {
    public enum Reply {}
}

extension VercelContracts5.V1.LogDrains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("createdFrom")
        public var createdFrom: String
        @Named("clientId")
        public var clientId: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("integrationConfigurationUri")
        public var integrationConfigurationUri: String?
        @Named("integrationIcon")
        public var integrationIcon: String?
        @Named("integrationWebsite")
        public var integrationWebsite: String?
        @Named("projectsMetadata")
        public var projectsMetadata: [VercelContracts5.V1.LogDrains.Reply.Get.ProjectsMetadata]?

        public init(
            createdFrom: String,
            clientId: String? = nil,
            configurationId: String? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectsMetadata: [VercelContracts5.V1.LogDrains.Reply.Get.ProjectsMetadata]? = nil
        ) {
            self.createdFrom = createdFrom
            self.clientId = clientId
            self.configurationId = configurationId
            self.integrationConfigurationUri = integrationConfigurationUri
            self.integrationIcon = integrationIcon
            self.integrationWebsite = integrationWebsite
            self.projectsMetadata = projectsMetadata
        }
    }
}

extension VercelContracts5.V1.LogDrains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("createdFrom")
        public var createdFrom: String?
        @Named("integrationConfigurationUri")
        public var integrationConfigurationUri: String?
        @Named("integrationIcon")
        public var integrationIcon: String?
        @Named("integrationWebsite")
        public var integrationWebsite: String?
        @Named("projectsMetadata")
        public var projectsMetadata: [VercelContracts5.V1.LogDrains.Reply.List.ProjectsMetadata]?

        public init(
            clientId: String? = nil,
            configurationId: String? = nil,
            createdFrom: String? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectsMetadata: [VercelContracts5.V1.LogDrains.Reply.List.ProjectsMetadata]? = nil
        ) {
            self.clientId = clientId
            self.configurationId = configurationId
            self.createdFrom = createdFrom
            self.integrationConfigurationUri = integrationConfigurationUri
            self.integrationIcon = integrationIcon
            self.integrationWebsite = integrationWebsite
            self.projectsMetadata = projectsMetadata
        }
    }
}

extension VercelContracts5.V1.LogDrains.Reply.Get.ProjectsMetadata.Framework {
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

extension VercelContracts5.V1.LogDrains.Reply.Get.ProjectsMetadata {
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

extension VercelContracts5.V1.LogDrains.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var framework: VercelContracts5.V1.LogDrains.Reply.Get.ProjectsMetadata.Framework?
        @Named("latestDeployment")
        public var latestDeployment: String?

        public init(id: String, name: String, framework: VercelContracts5.V1.LogDrains.Reply.Get.ProjectsMetadata.Framework? = nil, latestDeployment: String? = nil) {
            self.id = id
            self.name = name
            self.framework = framework
            self.latestDeployment = latestDeployment
        }
    }
}

extension VercelContracts5.V1.LogDrains.Reply.List.ProjectsMetadata.Framework {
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

extension VercelContracts5.V1.LogDrains.Reply.List.ProjectsMetadata {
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

extension VercelContracts5.V1.LogDrains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var framework: VercelContracts5.V1.LogDrains.Reply.List.ProjectsMetadata.Framework?
        @Named("latestDeployment")
        public var latestDeployment: String?

        public init(id: String, name: String, framework: VercelContracts5.V1.LogDrains.Reply.List.ProjectsMetadata.Framework? = nil, latestDeployment: String? = nil) {
            self.id = id
            self.name = name
            self.framework = framework
            self.latestDeployment = latestDeployment
        }
    }
}

extension VercelContracts5.V1.LogDrains.Request.Create.DeliveryFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.LogDrains.Request.Create.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "lambda": .lambda
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .lambda: "lambda"
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .other(let value): value
        }
    }
}

extension VercelContracts5.V1.LogDrains.Request.Create.Environments {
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

extension VercelContracts5.V1.LogDrains.Request.Create {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V1.LogDrains.Request.Create {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case lambda
        case build
        case edge
        case external
        case firewall
        case other(String)
    }
}

extension VercelContracts5.V1.LogDrains.Request.Create {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}
