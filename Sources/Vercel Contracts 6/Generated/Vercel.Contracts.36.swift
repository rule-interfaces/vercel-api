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

extension VercelContracts6.V7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts6.V7.Deployments.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts6.V7.Deployments.Reply.List
        }
    }
}

extension VercelContracts6.V7.Deployments: HTTP.Interface {}

extension VercelContracts6.V7.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v7/deployments"
        HTTP.Query.form(VercelContracts6.V7.Deployments.Request.ListQuery.self).minimum(1, "projectIds") { $0.projectIds?.count }.minimum(1, "ids") { $0.ids?.count }
    }
}

extension VercelContracts6.V7.Deployments {
    public enum Request {}
}

extension VercelContracts6.V7.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var app: String?
        public var from: Double?
        public var limit: Double?
        @Named("projectId")
        public var projectId: String?
        @Named("projectIds")
        public var projectIds: [String]?
        public var ids: [String]?
        public var target: String?
        public var to: Double?
        public var users: String?
        public var creators: String?
        public var since: Double?
        public var until: Double?
        public var state: String?
        @Named("rollbackCandidate")
        public var rollbackCandidate: Bool?
        public var branch: String?
        public var sha: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            app: String? = nil,
            from: Double? = nil,
            limit: Double? = nil,
            projectId: String? = nil,
            projectIds: [String]? = nil,
            ids: [String]? = nil,
            target: String? = nil,
            to: Double? = nil,
            users: String? = nil,
            creators: String? = nil,
            since: Double? = nil,
            until: Double? = nil,
            state: String? = nil,
            rollbackCandidate: Bool? = nil,
            branch: String? = nil,
            sha: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.app = app
            self.from = from
            self.limit = limit
            self.projectId = projectId
            self.projectIds = projectIds
            self.ids = ids
            self.target = target
            self.to = to
            self.users = users
            self.creators = creators
            self.since = since
            self.until = until
            self.state = state
            self.rollbackCandidate = rollbackCandidate
            self.branch = branch
            self.sha = sha
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts6.V7.Deployments {
    public enum Reply {}
}

extension VercelContracts6.V7.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var deployments: [VercelContracts6.V7.Deployments.Reply.List.Deployments]
        public var pagination: Vercel.Pagination

        public init(deployments: [VercelContracts6.V7.Deployments.Reply.List.Deployments], pagination: Vercel.Pagination) {
            self.deployments = deployments
            self.pagination = pagination
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.AliasAssigned {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksConclusion {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksState {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.Creator.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app": .app
            case "integration": .integration
            case "project": .project
            case "system": .system
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .app: "app"
        case .integration: "integration"
        case .project: "project"
        case .system: "system"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.Creator {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case app
        case integration
        case project
        case system
        case user
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings.Framework {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings.NodeVersion {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "DELETED": .deleted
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
        case .deleted: "DELETED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadySubstate {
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

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-trigger-git-deploy": .apiTriggerGitDeploy
            case "cli": .cli
            case "clone/repo": .cloneRepo
            case "drop": .drop
            case "git": .git
            case "git-deploy-hook": .gitDeployHook
            case "import": .`import`
            case "import/repo": .importRepo
            case "redeploy": .redeploy
            case "v0-web": .v0Web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiTriggerGitDeploy: "api-trigger-git-deploy"
        case .cli: "cli"
        case .cloneRepo: "clone/repo"
        case .drop: "drop"
        case .git: "git"
        case .gitDeployHook: "git-deploy-hook"
        case .`import`: "import"
        case .importRepo: "import/repo"
        case .redeploy: "redeploy"
        case .v0Web: "v0-web"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED": .blocked
            case "BUILDING": .building
            case "CANCELED": .canceled
            case "DELETED": .deleted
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
        case .deleted: "DELETED"
        case .error: "ERROR"
        case .initializing: "INITIALIZING"
        case .queued: "QUEUED"
        case .ready: "READY"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "staging": .staging
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .staging: "staging"
        case .other(let value): value
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum AliasAssigned: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum ChecksConclusion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum ChecksState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case registered
        case running
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creator: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var email: String?
        @Named("githubLogin")
        public var githubLogin: String?
        @Named("gitlabLogin")
        public var gitlabLogin: String?
        public var name: String?
        public var type: VercelContracts6.V7.Deployments.Reply.List.Deployments.Creator.TypeValue?
        public var username: String?

        public init(
            uid: String,
            email: String? = nil,
            githubLogin: String? = nil,
            gitlabLogin: String? = nil,
            name: String? = nil,
            type: VercelContracts6.V7.Deployments.Reply.List.Deployments.Creator.TypeValue? = nil,
            username: String? = nil
        ) {
            self.uid = uid
            self.email = email
            self.githubLogin = githubLogin
            self.gitlabLogin = gitlabLogin
            self.name = name
            self.type = type
            self.username = username
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var slug: String?

        public init(id: String, slug: String? = nil) {
            self.id = id
            self.slug = slug
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("customerSupportCodeVisibility")
        public var customerSupportCodeVisibility: Bool?
        @Named("devCommand")
        public var devCommand: String?
        public var framework: VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings.Framework?
        @Named("gitComments")
        public var gitComments: Vercel.GitComments?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("gitLFS")
        public var gitLfs: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("nodeVersion")
        public var nodeVersion: VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings.NodeVersion?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("skipGitConnectDuringLink")
        public var skipGitConnectDuringLink: Bool?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("speedInsights")
        public var speedInsights: Vercel.SpeedInsights?
        @Named("vercelFlags")
        public var vercelFlags: Vercel.VercelFlags?
        @Named("webAnalytics")
        public var webAnalytics: Vercel.ProjectWebAnalytics?

        public init(
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            createdAt: Double? = nil,
            customerSupportCodeVisibility: Bool? = nil,
            devCommand: String? = nil,
            framework: VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings.Framework? = nil,
            gitComments: Vercel.GitComments? = nil,
            gitForkProtection: Bool? = nil,
            gitLfs: Bool? = nil,
            installCommand: String? = nil,
            nodeVersion: VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings.NodeVersion? = nil,
            outputDirectory: String? = nil,
            rootDirectory: String? = nil,
            skipGitConnectDuringLink: Bool? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            speedInsights: Vercel.SpeedInsights? = nil,
            vercelFlags: Vercel.VercelFlags? = nil,
            webAnalytics: Vercel.ProjectWebAnalytics? = nil
        ) {
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.createdAt = createdAt
            self.customerSupportCodeVisibility = customerSupportCodeVisibility
            self.devCommand = devCommand
            self.framework = framework
            self.gitComments = gitComments
            self.gitForkProtection = gitForkProtection
            self.gitLfs = gitLfs
            self.installCommand = installCommand
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.rootDirectory = rootDirectory
            self.skipGitConnectDuringLink = skipGitConnectDuringLink
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.speedInsights = speedInsights
            self.vercelFlags = vercelFlags
            self.webAnalytics = webAnalytics
        }
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum ReadyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case deleted
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum ReadySubstate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promoted
        case rolling
        case staged
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiTriggerGitDeploy
        case cli
        case cloneRepo
        case drop
        case git
        case gitDeployHook
        case `import`
        case importRepo
        case redeploy
        case v0Web
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case building
        case canceled
        case deleted
        case error
        case initializing
        case queued
        case ready
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case staging
        case other(String)
    }
}

extension VercelContracts6.V7.Deployments.Reply.List.Deployments {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lambdas = "LAMBDAS"
    }
}

extension VercelContracts6.V7.Deployments.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployments: Hashable, Sendable, JSON.Coded {
        public var created: Double
        @Named("createdAt")
        public var createdAt: Double
        public var creator: VercelContracts6.V7.Deployments.Reply.List.Deployments.Creator
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        @Named("readyState")
        public var readyState: VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadyState
        public var team: Vercel.Team2
        public let type: VercelContracts6.V7.Deployments.Reply.List.Deployments.TypeValue
        public var uid: String
        public var url: String
        @Named("aliasAssigned")
        public var aliasAssigned: VercelContracts6.V7.Deployments.Reply.List.Deployments.AliasAssigned?
        @Named("aliasError")
        public var aliasError: Vercel.AliasError?
        public var attribution: Vercel.Attribution?
        @Named("buildingAt")
        public var buildingAt: Double?
        public var checks: Vercel.Checks?
        @Named("checksConclusion")
        public var checksConclusion: VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksConclusion?
        @Named("checksState")
        public var checksState: VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksState?
        @Named("connectBuildsEnabled")
        public var connectBuildsEnabled: Bool?
        @Named("connectConfigurationId")
        public var connectConfigurationId: String?
        @Named("customEnvironment")
        public var customEnvironment: VercelContracts6.V7.Deployments.Reply.List.Deployments.CustomEnvironment?
        @Named("defaultRoute")
        public var defaultRoute: String?
        public var deleted: Double?
        @Named("errorCode")
        public var errorCode: String?
        @Named("errorMessage")
        public var errorMessage: String?
        public var expiration: Double?
        @Named("gitSource")
        public var gitSource: Vercel.GitSource?
        @Named("inspectorUrl")
        public var inspectorUrl: String?
        @Named("isRollbackCandidate")
        public var isRollbackCandidate: Bool?
        @Named("manualProvisioning")
        public var manualProvisioning: Vercel.ManualProvisioning?
        public var meta: [String: String]?
        @Named("oomReport")
        public var oomReport: String?
        @Named("passiveConnectConfigurationId")
        public var passiveConnectConfigurationId: String?
        public var platform: Vercel.Platform?
        public var prebuilt: Bool?
        @Named("projectSettings")
        public var projectSettings: VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings?
        @Named("proposedExpiration")
        public var proposedExpiration: Double?
        public var ready: Double?
        @Named("readySubstate")
        public var readySubstate: VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadySubstate?
        @Named("seatBlock")
        public var seatBlock: Vercel.SeatBlock?
        @Named("softDeletedByRetention")
        public var softDeletedByRetention: Bool?
        public var source: VercelContracts6.V7.Deployments.Reply.List.Deployments.Source?
        public var state: VercelContracts6.V7.Deployments.Reply.List.Deployments.State?
        public var target: VercelContracts6.V7.Deployments.Reply.List.Deployments.Target?
        public var undeleted: Double?

        @inline(never)
        public init(
            created: Double,
            createdAt: Double,
            creator: VercelContracts6.V7.Deployments.Reply.List.Deployments.Creator,
            id: String,
            name: String,
            ownerId: String,
            projectId: String,
            readyState: VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadyState,
            team: Vercel.Team2,
            uid: String,
            url: String,
            aliasAssigned: VercelContracts6.V7.Deployments.Reply.List.Deployments.AliasAssigned? = nil,
            aliasError: Vercel.AliasError? = nil,
            attribution: Vercel.Attribution? = nil,
            buildingAt: Double? = nil,
            checks: Vercel.Checks? = nil,
            checksConclusion: VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksConclusion? = nil,
            checksState: VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksState? = nil,
            connectBuildsEnabled: Bool? = nil,
            connectConfigurationId: String? = nil,
            customEnvironment: VercelContracts6.V7.Deployments.Reply.List.Deployments.CustomEnvironment? = nil,
            defaultRoute: String? = nil,
            deleted: Double? = nil,
            errorCode: String? = nil,
            errorMessage: String? = nil,
            expiration: Double? = nil,
            gitSource: Vercel.GitSource? = nil,
            inspectorUrl: String? = nil,
            isRollbackCandidate: Bool? = nil,
            manualProvisioning: Vercel.ManualProvisioning? = nil,
            meta: [String: String]? = nil,
            oomReport: String? = nil,
            passiveConnectConfigurationId: String? = nil,
            platform: Vercel.Platform? = nil,
            prebuilt: Bool? = nil,
            projectSettings: VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings? = nil,
            proposedExpiration: Double? = nil,
            ready: Double? = nil,
            readySubstate: VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadySubstate? = nil,
            seatBlock: Vercel.SeatBlock? = nil,
            softDeletedByRetention: Bool? = nil,
            source: VercelContracts6.V7.Deployments.Reply.List.Deployments.Source? = nil,
            state: VercelContracts6.V7.Deployments.Reply.List.Deployments.State? = nil,
            target: VercelContracts6.V7.Deployments.Reply.List.Deployments.Target? = nil,
            undeleted: Double? = nil
        ) {
            self.created = created
            self.createdAt = createdAt
            self.creator = creator
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.readyState = readyState
            self.team = team
            self.uid = uid
            self.url = url
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.attribution = attribution
            self.buildingAt = buildingAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deleted = deleted
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.expiration = expiration
            self.gitSource = gitSource
            self.inspectorUrl = inspectorUrl
            self.isRollbackCandidate = isRollbackCandidate
            self.manualProvisioning = manualProvisioning
            self.meta = meta
            self.oomReport = oomReport
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.platform = platform
            self.prebuilt = prebuilt
            self.projectSettings = projectSettings
            self.proposedExpiration = proposedExpiration
            self.ready = ready
            self.readySubstate = readySubstate
            self.seatBlock = seatBlock
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.state = state
            self.target = target
            self.undeleted = undeleted
            self.type = .lambdas
        }

        private init(
            created: Double,
            createdAt: Double,
            creator: VercelContracts6.V7.Deployments.Reply.List.Deployments.Creator,
            id: String,
            name: String,
            ownerId: String,
            projectId: String,
            readyState: VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadyState,
            team: Vercel.Team2,
            type: VercelContracts6.V7.Deployments.Reply.List.Deployments.TypeValue,
            uid: String,
            url: String,
            aliasAssigned: VercelContracts6.V7.Deployments.Reply.List.Deployments.AliasAssigned?,
            aliasError: Vercel.AliasError?,
            attribution: Vercel.Attribution?,
            buildingAt: Double?,
            checks: Vercel.Checks?,
            checksConclusion: VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksConclusion?,
            checksState: VercelContracts6.V7.Deployments.Reply.List.Deployments.ChecksState?,
            connectBuildsEnabled: Bool?,
            connectConfigurationId: String?,
            customEnvironment: VercelContracts6.V7.Deployments.Reply.List.Deployments.CustomEnvironment?,
            defaultRoute: String?,
            deleted: Double?,
            errorCode: String?,
            errorMessage: String?,
            expiration: Double?,
            gitSource: Vercel.GitSource?,
            inspectorUrl: String?,
            isRollbackCandidate: Bool?,
            manualProvisioning: Vercel.ManualProvisioning?,
            meta: [String: String]?,
            oomReport: String?,
            passiveConnectConfigurationId: String?,
            platform: Vercel.Platform?,
            prebuilt: Bool?,
            projectSettings: VercelContracts6.V7.Deployments.Reply.List.Deployments.ProjectSettings?,
            proposedExpiration: Double?,
            ready: Double?,
            readySubstate: VercelContracts6.V7.Deployments.Reply.List.Deployments.ReadySubstate?,
            seatBlock: Vercel.SeatBlock?,
            softDeletedByRetention: Bool?,
            source: VercelContracts6.V7.Deployments.Reply.List.Deployments.Source?,
            state: VercelContracts6.V7.Deployments.Reply.List.Deployments.State?,
            target: VercelContracts6.V7.Deployments.Reply.List.Deployments.Target?,
            undeleted: Double?
        ) {
            self.created = created
            self.createdAt = createdAt
            self.creator = creator
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.readyState = readyState
            self.team = team
            self.type = type
            self.uid = uid
            self.url = url
            self.aliasAssigned = aliasAssigned
            self.aliasError = aliasError
            self.attribution = attribution
            self.buildingAt = buildingAt
            self.checks = checks
            self.checksConclusion = checksConclusion
            self.checksState = checksState
            self.connectBuildsEnabled = connectBuildsEnabled
            self.connectConfigurationId = connectConfigurationId
            self.customEnvironment = customEnvironment
            self.defaultRoute = defaultRoute
            self.deleted = deleted
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.expiration = expiration
            self.gitSource = gitSource
            self.inspectorUrl = inspectorUrl
            self.isRollbackCandidate = isRollbackCandidate
            self.manualProvisioning = manualProvisioning
            self.meta = meta
            self.oomReport = oomReport
            self.passiveConnectConfigurationId = passiveConnectConfigurationId
            self.platform = platform
            self.prebuilt = prebuilt
            self.projectSettings = projectSettings
            self.proposedExpiration = proposedExpiration
            self.ready = ready
            self.readySubstate = readySubstate
            self.seatBlock = seatBlock
            self.softDeletedByRetention = softDeletedByRetention
            self.source = source
            self.state = state
            self.target = target
            self.undeleted = undeleted
        }
    }
}
