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

extension VercelContracts9.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts9.V1.Webhooks.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V1.Webhooks.Reply.List
            func create(
                _ query: VercelContracts9.V1.Webhooks.Request.CreateQuery,
                _ request: VercelContracts9.V1.Webhooks.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts9.V1.Webhooks.Reply.Create
            func get(id: String, _ query: VercelContracts9.V1.Webhooks.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts9.V1.Webhooks.Reply.Get
            func delete(id: String, _ query: VercelContracts9.V1.Webhooks.Request.DeleteQuery) async throws(Vercel.Failure)
        }
    }
}

extension VercelContracts9.V1.Webhooks: HTTP.Interface {}

extension VercelContracts9.V1.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        HTTP.Query.form(VercelContracts9.V1.Webhooks.Request.ListQuery.self)
    }
}

extension VercelContracts9.V1.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhooks"
        HTTP.Query.form(VercelContracts9.V1.Webhooks.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V1.Webhooks.Request.Create.self)
    }
}

extension VercelContracts9.V1.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhooks"
        \.id
        HTTP.Query.form(VercelContracts9.V1.Webhooks.Request.GetQuery.self)
    }
}

extension VercelContracts9.V1.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/webhooks"
        \.id
        HTTP.Query.form(VercelContracts9.V1.Webhooks.Request.DeleteQuery.self)
    }
}

extension VercelContracts9.V1.Webhooks {
    public enum Request {}
}

extension VercelContracts9.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(projectId: String? = nil, teamId: String? = nil, slug: String? = nil) {
            self.projectId = projectId
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V1.Webhooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var events: [String]
        @Named("projectIds")
        public var projectIds: [String]?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, events: [String], projectIds: [String]? = nil) {
            self.url = url
            self.events = events
            self.projectIds = projectIds
        }
    }
}

extension VercelContracts9.V1.Webhooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(teamId: String? = nil, slug: String? = nil) {
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V1.Webhooks.Request {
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

extension VercelContracts9.V1.Webhooks {
    public enum Reply {}
}

extension VercelContracts9.V1.Webhooks.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case objectList([VercelContracts9.V1.Webhooks.Reply.List.ObjectList])
        indirect case objectList2([VercelContracts9.V1.Webhooks.Reply.List.ObjectList2])
        case other(JSON)
    }
}

extension VercelContracts9.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var events: [String]
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        public var secret: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String
        @Named("alertRuleIds")
        public var alertRuleIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(createdAt: Double, events: [String], id: String, ownerId: String, secret: String, updatedAt: Double, url: String, alertRuleIds: [String]? = nil, projectIds: [String]? = nil) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.ownerId = ownerId
            self.secret = secret
            self.updatedAt = updatedAt
            self.url = url
            self.alertRuleIds = alertRuleIds
            self.projectIds = projectIds
        }
    }
}

extension VercelContracts9.V1.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var events: [String]
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String
        @Named("alertRuleIds")
        public var alertRuleIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(createdAt: Double, events: [String], id: String, ownerId: String, updatedAt: Double, url: String, alertRuleIds: [String]? = nil, projectIds: [String]? = nil) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.url = url
            self.alertRuleIds = alertRuleIds
            self.projectIds = projectIds
        }
    }
}

extension VercelContracts9.V1.Webhooks.Reply.List.ObjectList.ProjectsMetadata.Framework {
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

extension VercelContracts9.V1.Webhooks.Reply.List.ObjectList.ProjectsMetadata {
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

extension VercelContracts9.V1.Webhooks.Reply.List.ObjectList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var framework: VercelContracts9.V1.Webhooks.Reply.List.ObjectList.ProjectsMetadata.Framework?
        @Named("latestDeployment")
        public var latestDeployment: String?

        public init(id: String, name: String, framework: VercelContracts9.V1.Webhooks.Reply.List.ObjectList.ProjectsMetadata.Framework? = nil, latestDeployment: String? = nil) {
            self.id = id
            self.name = name
            self.framework = framework
            self.latestDeployment = latestDeployment
        }
    }
}

extension VercelContracts9.V1.Webhooks.Reply.List {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .objectList(try JSON.Array(VercelContracts9.V1.Webhooks.Reply.List.ObjectList.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList2(try JSON.Array(VercelContracts9.V1.Webhooks.Reply.List.ObjectList2.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .objectList(let value): try JSON.Array(VercelContracts9.V1.Webhooks.Reply.List.ObjectList.coder).json(value)
                case .objectList2(let value): try JSON.Array(VercelContracts9.V1.Webhooks.Reply.List.ObjectList2.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V1.Webhooks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var events: [String]
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String
        @Named("alertRuleIds")
        public var alertRuleIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?
        @Named("projectsMetadata")
        public var projectsMetadata: [VercelContracts9.V1.Webhooks.Reply.List.ObjectList.ProjectsMetadata]?

        public init(
            createdAt: Double,
            events: [String],
            id: String,
            ownerId: String,
            updatedAt: Double,
            url: String,
            alertRuleIds: [String]? = nil,
            projectIds: [String]? = nil,
            projectsMetadata: [VercelContracts9.V1.Webhooks.Reply.List.ObjectList.ProjectsMetadata]? = nil
        ) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.url = url
            self.alertRuleIds = alertRuleIds
            self.projectIds = projectIds
            self.projectsMetadata = projectsMetadata
        }
    }
}

extension VercelContracts9.V1.Webhooks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList2: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var events: [String]
        public var id: String
        @Named("ownerId")
        public var ownerId: String
        @Named("updatedAt")
        public var updatedAt: Double
        public var url: String
        @Named("alertRuleIds")
        public var alertRuleIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(createdAt: Double, events: [String], id: String, ownerId: String, updatedAt: Double, url: String, alertRuleIds: [String]? = nil, projectIds: [String]? = nil) {
            self.createdAt = createdAt
            self.events = events
            self.id = id
            self.ownerId = ownerId
            self.updatedAt = updatedAt
            self.url = url
            self.alertRuleIds = alertRuleIds
            self.projectIds = projectIds
        }
    }
}
