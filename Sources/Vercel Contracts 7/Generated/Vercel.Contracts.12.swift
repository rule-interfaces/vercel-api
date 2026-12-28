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

extension VercelContracts7.V1.Microfrontends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var projects: VercelContracts7.V1.Microfrontends.Groups.Projects { get }
            func list(_ query: VercelContracts7.V1.Microfrontends.Groups.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Groups.Reply.List
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups: HTTP.Interface {}

extension VercelContracts7.V1.Microfrontends.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/microfrontends/groups"
        HTTP.Query.form(VercelContracts7.V1.Microfrontends.Groups.Request.ListQuery.self)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups {
    public enum Request {}
}

extension VercelContracts7.V1.Microfrontends.Groups.Request {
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

extension VercelContracts7.V1.Microfrontends.Groups {
    public enum Reply {}
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var groups: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups]
        @Named("maxMicrofrontendsGroupsPerTeam")
        public var maxMicrofrontendsGroupsPerTeam: Double
        @Named("maxMicrofrontendsPerGroup")
        public var maxMicrofrontendsPerGroup: Double

        public init(groups: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups], maxMicrofrontendsGroupsPerTeam: Double, maxMicrofrontendsPerGroup: Double) {
            self.groups = groups
            self.maxMicrofrontendsGroupsPerTeam = maxMicrofrontendsGroupsPerTeam
            self.maxMicrofrontendsPerGroup = maxMicrofrontendsPerGroup
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.Development.Local {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.Development {
    public enum Local: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Development: Hashable, Sendable, JSON.Coded {
        public var fallback: String
        public var local: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.Development.Local?
        public var task: String?

        public init(fallback: String, local: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.Development.Local? = nil, task: String? = nil) {
            self.fallback = fallback
            self.local = local
            self.task = task
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.Development.Local {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.Development {
    public enum Local: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Development: Hashable, Sendable, JSON.Coded {
        public var fallback: String?
        public var local: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.Development.Local?
        public var task: String?

        public init(fallback: String? = nil, local: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.Development.Local? = nil, task: String? = nil) {
            self.fallback = fallback
            self.local = local
            self.task = task
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingValue: Hashable, Sendable, JSON.Coded {
        public var paths: [String]
        public var flag: String?
        public var group: String?

        public init(paths: [String], flag: String? = nil, group: String? = nil) {
            self.paths = paths
            self.flag = flag
            self.group = group
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["development"]) {
                    return .object(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["routing"]) {
                    return .routing(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.coder.json(value)
                case .routing(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var development: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.Development
        @Named("packageName")
        public var packageName: String?

        public init(development: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object.Development, packageName: String? = nil) {
            self.development = development
            self.packageName = packageName
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routing: Hashable, Sendable, JSON.Coded {
        public var routing: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.RoutingValue]
        @Named("assetPrefix")
        public var assetPrefix: String?
        public var development: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.Development?
        @Named("packageName")
        public var packageName: String?

        public init(
            routing: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.RoutingValue],
            assetPrefix: String? = nil,
            development: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing.Development? = nil,
            packageName: String? = nil
        ) {
            self.routing = routing
            self.assetPrefix = assetPrefix
            self.development = development
            self.packageName = packageName
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config {
    public enum Applications: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Object)
        indirect case routing(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications.Routing)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("disableOverrides")
        public var disableOverrides: Bool?
        @Named("localProxyPort")
        public var localProxyPort: Double?

        public init(disableOverrides: Bool? = nil, localProxyPort: Double? = nil) {
            self.disableOverrides = disableOverrides
            self.localProxyPort = localProxyPort
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Framework {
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubLimited = "github-limited"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case githubCustomHost = "github-custom-host"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitlab
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitbucket
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercel
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v0
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cursorOrigin = "cursor-origin"
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployHooks: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        public var ref: String

        public init(createdAt: Double, id: String, name: String, ref: String) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ref = ref
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entire
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("gitlab") { return .gitlab(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bitbucket") {
                    return .bitbucket(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("cursor-origin") {
                    return .cursorOrigin(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("entire") { return .entire(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("vercel") {
                    return .vercel(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("v0") { return .v0(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-custom-host") {
                    return .githubCustomHost(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("github") { return .github(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("github-limited") {
                    return .githubLimited(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .github(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.coder.json(value)
                case .githubLimited(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.coder.json(value)
                case .githubCustomHost(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.coder.json(value)
                case .gitlab(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.coder.json(value)
                case .bitbucket(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.coder.json(value)
                case .vercel(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.coder.json(value)
                case .v0(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.coder.json(value)
                case .cursorOrigin(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.coder.json(value)
                case .entire(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.DeployHooks]?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.DeployHooks]? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .github
        }

        private init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.TypeValue,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github.DeployHooks]?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubLimited: Hashable, Sendable, JSON.Coded {
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.DeployHooks]?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.DeployHooks]? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubLimited
        }

        private init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.TypeValue,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited.DeployHooks]?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubCustomHost: Hashable, Sendable, JSON.Coded {
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var host: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.DeployHooks]?
        public var repo: String?
        @Named("repoId")
        public var repoId: Double?
        @Named("repoOwnerId")
        public var repoOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.DeployHooks]? = nil,
            repo: String? = nil,
            repoId: Double? = nil,
            repoOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .githubCustomHost
        }

        private init(
            gitCredentialId: String,
            host: String,
            org: String,
            productionBranch: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.TypeValue,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost.DeployHooks]?,
            repo: String?,
            repoId: Double?,
            repoOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.host = host
            self.org = org
            self.productionBranch = productionBranch
            self.type = type
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.repo = repo
            self.repoId = repoId
            self.repoOwnerId = repoOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gitlab: Hashable, Sendable, JSON.Coded {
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
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.DeployHooks]?
        @Named("projectOwnerId")
        public var projectOwnerId: Double?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.DeployHooks]? = nil,
            projectOwnerId: Double? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .gitlab
        }

        private init(
            gitCredentialId: String,
            productionBranch: String,
            projectId: String,
            projectName: String,
            projectNamespace: String,
            projectNameWithNamespace: String,
            projectUrl: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.TypeValue,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab.DeployHooks]?,
            projectOwnerId: Double?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.productionBranch = productionBranch
            self.projectId = projectId
            self.projectName = projectName
            self.projectNamespace = projectNamespace
            self.projectNameWithNamespace = projectNameWithNamespace
            self.projectUrl = projectUrl
            self.type = type
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.projectOwnerId = projectOwnerId
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bitbucket: Hashable, Sendable, JSON.Coded {
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var name: String
        public var owner: String
        @Named("productionBranch")
        public var productionBranch: String
        public var slug: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.TypeValue
        public var uuid: String
        @Named("workspaceUuid")
        public var workspaceUuid: String
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.DeployHooks]?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.DeployHooks]? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .bitbucket
        }

        private init(
            gitCredentialId: String,
            name: String,
            owner: String,
            productionBranch: String,
            slug: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.TypeValue,
            uuid: String,
            workspaceUuid: String,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket.DeployHooks]?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.name = name
            self.owner = owner
            self.productionBranch = productionBranch
            self.slug = slug
            self.type = type
            self.uuid = uuid
            self.workspaceUuid = workspaceUuid
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelValue: Hashable, Sendable, JSON.Coded {
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.DeployHooks]?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.DeployHooks]? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .vercel
        }

        private init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.TypeValue,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue.DeployHooks]?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V0: Hashable, Sendable, JSON.Coded {
        @Named("gitCredentialId")
        public var gitCredentialId: String
        public var org: String
        @Named("productionBranch")
        public var productionBranch: String
        public var repo: String
        @Named("repoId")
        public var repoId: String
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.DeployHooks]?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.DeployHooks]? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .v0
        }

        private init(
            gitCredentialId: String,
            org: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.TypeValue,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0.DeployHooks]?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.org = org
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CursorOrigin: Hashable, Sendable, JSON.Coded {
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
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.TypeValue
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.DeployHooks]?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.DeployHooks]? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .cursorOrigin
        }

        private init(
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.TypeValue,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin.DeployHooks]?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.type = type
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entire: Hashable, Sendable, JSON.Coded {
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
        public let type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.TypeValue
        @Named("apiBaseUrl")
        public var apiBaseUrl: String?
        @Named("cloneUrl")
        public var cloneUrl: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("deployHooks")
        public var deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.DeployHooks]?
        @Named("entireCloneUrl")
        public var entireCloneUrl: String?
        public var path: String?
        public var sourceless: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            apiBaseUrl: String? = nil,
            cloneUrl: String? = nil,
            createdAt: Double? = nil,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.DeployHooks]? = nil,
            entireCloneUrl: String? = nil,
            path: String? = nil,
            sourceless: Bool? = nil,
            updatedAt: Double? = nil
        ) {
            self.gitCredentialId = gitCredentialId
            self.owner = owner
            self.ownerId = ownerId
            self.productionBranch = productionBranch
            self.repo = repo
            self.repoId = repoId
            self.apiBaseUrl = apiBaseUrl
            self.cloneUrl = cloneUrl
            self.createdAt = createdAt
            self.deployHooks = deployHooks
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
            self.type = .entire
        }

        private init(
            gitCredentialId: String,
            owner: String,
            ownerId: String,
            productionBranch: String,
            repo: String,
            repoId: String,
            type: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.TypeValue,
            apiBaseUrl: String?,
            cloneUrl: String?,
            createdAt: Double?,
            deployHooks: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire.DeployHooks]?,
            entireCloneUrl: String?,
            path: String?,
            sourceless: Bool?,
            updatedAt: Double?
        ) {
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
            self.deployHooks = deployHooks
            self.entireCloneUrl = entireCloneUrl
            self.path = path
            self.sourceless = sourceless
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.Enabled {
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.IsDefaultApp {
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object {
    public enum IsDefaultApp: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled {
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["enabled"] == .bool(true) && json["isDefaultApp"] == .bool(true) {
                    return .object(try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.coder.parse(json: json))
                }
                if json.isObject && json["enabled"] == .bool(true) {
                    return .doNotInheritDefaultAppManagedRules(
                        try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.coder.json(value)

                case .doNotInheritDefaultAppManagedRules(let value):
                    try VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.Enabled
        @Named("groupIds")
        public var groupIds: [String]
        @Named("isDefaultApp")
        public let isDefaultApp: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.IsDefaultApp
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
            enabled: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.Enabled,
            groupIds: [String],
            isDefaultApp: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object.IsDefaultApp,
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoNotInheritDefaultAppManagedRules: Hashable, Sendable, JSON.Coded {
        public let enabled: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled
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
            enabled: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules.Enabled,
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Tier {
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects {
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

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects {
    public enum Link: Hashable, Sendable, JSON.Coded {
        indirect case github(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Github)
        indirect case githubLimited(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubLimited)
        indirect case githubCustomHost(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.GithubCustomHost)
        indirect case gitlab(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Gitlab)
        indirect case bitbucket(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Bitbucket)
        indirect case vercel(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.VercelValue)
        indirect case v0(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.V0)
        indirect case cursorOrigin(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.CursorOrigin)
        indirect case entire(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link.Entire)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects {
    public enum Microfrontends: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.Object)
        indirect case doNotInheritDefaultAppManagedRules(VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends.DoNotInheritDefaultAppManagedRules)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case priority
        case other(String)
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var applications: [String: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications]
        @Named("$schema")
        public var schema: String?
        public var options: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Options?
        public var version: String?

        public init(
            applications: [String: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Applications],
            schema: String? = nil,
            options: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config.Options? = nil,
            version: String? = nil
        ) {
            self.applications = applications
            self.schema = schema
            self.options = options
            self.version = version
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        @Named("fallbackEnvironment")
        public var fallbackEnvironment: String
        public var id: String
        public var name: String
        public var slug: String
        @Named("createdAt")
        public var createdAt: Double?
        @Named("enablePolyrepoBranchRouting")
        public var enablePolyrepoBranchRouting: Bool?
        @Named("updatedAt")
        public var updatedAt: Double?

        public init(fallbackEnvironment: String, id: String, name: String, slug: String, createdAt: Double? = nil, enablePolyrepoBranchRouting: Bool? = nil, updatedAt: Double? = nil) {
            self.fallbackEnvironment = fallbackEnvironment
            self.id = id
            self.name = name
            self.slug = slug
            self.createdAt = createdAt
            self.enablePolyrepoBranchRouting = enablePolyrepoBranchRouting
            self.updatedAt = updatedAt
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var microfrontends: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends
        public var name: String
        public var avatar: String?
        @Named("avatarDarkMode")
        public var avatarDarkMode: String?
        public var framework: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Framework?
        public var link: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link?
        @Named("rootDirectory")
        public var rootDirectory: String?
        public var tier: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Tier?

        public init(
            id: String,
            microfrontends: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Microfrontends,
            name: String,
            avatar: String? = nil,
            avatarDarkMode: String? = nil,
            framework: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Framework? = nil,
            link: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Link? = nil,
            rootDirectory: String? = nil,
            tier: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects.Tier? = nil
        ) {
            self.id = id
            self.microfrontends = microfrontends
            self.name = name
            self.avatar = avatar
            self.avatarDarkMode = avatarDarkMode
            self.framework = framework
            self.link = link
            self.rootDirectory = rootDirectory
            self.tier = tier
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Groups.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var group: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Group
        public var projects: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects]
        public var config: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config?
        @Named("configDeploymentId")
        public var configDeploymentId: String?

        public init(
            group: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Group,
            projects: [VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Projects],
            config: VercelContracts7.V1.Microfrontends.Groups.Reply.List.Groups.Config? = nil,
            configDeploymentId: String? = nil
        ) {
            self.group = group
            self.projects = projects
            self.config = config
            self.configDeploymentId = configDeploymentId
        }
    }
}
