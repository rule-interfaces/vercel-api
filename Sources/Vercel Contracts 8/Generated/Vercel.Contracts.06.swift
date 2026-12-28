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

extension VercelContracts8.V1.Storage.Stores.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Direct: Direct.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.CreateQuery,
                _ request: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct: HTTP.Interface {}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/storage/stores/integration/direct"
        HTTP.Query.form(VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.self)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct {
    public enum Request {}
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationProductIdOrSlug")
        public var integrationProductIdOrSlug: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.IntegrationProductIdOrSlug
        public var metadata: [String: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.Metadata]?
        @Named("externalId")
        public var externalId: String?
        @Named("protocolSettings")
        public var protocolSettings: JSON?
        public var source: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.Source?
        @Named("billingPlanId")
        public var billingPlanId: String?
        @Named("paymentMethodId")
        public var paymentMethodId: String?
        @Named("prepaymentAmountCents")
        public var prepaymentAmountCents: Double?

        public init(
            name: String,
            integrationConfigurationId: String,
            integrationProductIdOrSlug: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.IntegrationProductIdOrSlug,
            metadata: [String: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.Metadata]? = nil,
            externalId: String? = nil,
            protocolSettings: JSON? = nil,
            source: VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.Source? = nil,
            billingPlanId: String? = nil,
            paymentMethodId: String? = nil,
            prepaymentAmountCents: Double? = nil
        ) {
            self.name = name
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationProductIdOrSlug = integrationProductIdOrSlug
            self.metadata = metadata
            self.externalId = externalId
            self.protocolSettings = protocolSettings
            self.source = source
            self.billingPlanId = billingPlanId
            self.paymentMethodId = paymentMethodId
            self.prepaymentAmountCents = prepaymentAmountCents
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct {
    public enum Reply {}
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply {
    @Coded(keys: .snake)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var store: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store?

        @inline(never)
        public init(store: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store? = nil) {
            self.store = store
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.IntegrationProductIdOrSlug {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true {
                    do throws(JSON.Error) {
                        return .any(try JSON.coder.parse(json: json))
                    } catch {}
                }
                if true { return .any2(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try JSON.coder.json(value)
                case .any2(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.Metadata {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberList(try JSON.Array(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "marketplace": .marketplace
            case "deploy-button": .deployButton
            case "external": .external
            case "v0": .v0
            case "resource-claims": .resourceClaims
            case "cli": .cli
            case "oauth": .oauth
            case "backoffice": .backoffice
            case "import-recommended-integrations": .importRecommendedIntegrations
            case "project-overview-recommended-integrations": .projectOverviewRecommendedIntegrations
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .marketplace: "marketplace"
        case .deployButton: "deploy-button"
        case .external: "external"
        case .v0: "v0"
        case .resourceClaims: "resource-claims"
        case .cli: "cli"
        case .oauth: "oauth"
        case .backoffice: "backoffice"
        case .importRecommendedIntegrations: "import-recommended-integrations"
        case .projectOverviewRecommendedIntegrations: "project-overview-recommended-integrations"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create {
    public enum IntegrationProductIdOrSlug: Hashable, Sendable, JSON.Coded {
        indirect case any(JSON)
        indirect case any2(JSON)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case textList([String])
        indirect case numberList([Double])
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case marketplace
        case deployButton
        case external
        case v0
        case resourceClaims
        case cli
        case oauth
        case backoffice
        case importRecommendedIntegrations
        case projectOverviewRecommendedIntegrations
        case organization
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers.List {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("*")].contains(json) { return .empty(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers.List.coder).json(value)
                case .empty(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git {
    public enum Providers: Hashable, Sendable, JSON.Coded {
        indirect case list([VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers.List])
        indirect case empty(String)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Git: Hashable, Sendable, JSON.Coded {
        public var providers: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers
        public var owners: [String]?
        public var repos: [String]?

        public init(providers: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git.Providers, owners: [String]? = nil, repos: [String]? = nil) {
            self.providers = providers
            self.owners = owners
            self.repos = repos
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Deployments {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Framework {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployments: Hashable, Sendable, JSON.Coded {
        public var actions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Deployments.Actions]
        public var required: Bool

        public init(actions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Deployments.Actions], required: Bool) {
            self.actions = actions
            self.required = required
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Status {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installation": .installation
            case "resource": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installation: "installation"
        case .resource: "resource"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prepayment": .prepayment
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prepayment: "prepayment"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightedDetails: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String?

        public init(label: String, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quote: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var line: String

        public init(amount: String, line: String) {
            self.amount = amount
            self.line = line
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installation
        case resource
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prepayment
        case subscription
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.AvailableCredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.CredentialTypesTransitions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.SecretRotation {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["maxDelayHours"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.SecretRotation.Object.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.SecretRotation.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.SecretRotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("maxDelayHours")
        public var maxDelayHours: Double
        @Named("customRotationWarning")
        public var customRotationWarning: String?

        public init(maxDelayHours: Double, customRotationWarning: String? = nil) {
            self.maxDelayHours = maxDelayHours
            self.customRotationWarning = customRotationWarning
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities {
    public enum AvailableCredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities {
    public enum CredentialTypesTransitions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities {
    public enum SecretRotation: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.SecretRotation.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition.To {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition {
    public enum To: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ExternalResourceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "onboarding": .onboarding
            case "pending": .pending
            case "ready": .ready
            case "resumed": .resumed
            case "suspended": .suspended
            case "uninstalled": .uninstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .onboarding: "onboarding"
        case .pending: "pending"
        case .ready: "ready"
        case .resumed: "resumed"
        case .suspended: "suspended"
        case .uninstalled: "uninstalled"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Metadata {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .numberList(try JSON.Array(Double.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Notification.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "info": .info
            case "warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .info: "info"
        case .warn: "warn"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Notification {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case info
        case warn
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Ownership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linked": .linked
            case "owned": .owned
            case "sandbox": .sandbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linked: "linked"
        case .owned: "owned"
        case .sandbox: "sandbox"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities.SecretRotation {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["maxDelayHours"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities.SecretRotation.Object.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities.SecretRotation.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities.SecretRotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("maxDelayHours")
        public var maxDelayHours: Double
        @Named("customRotationWarning")
        public var customRotationWarning: String?

        public init(maxDelayHours: Double, customRotationWarning: String? = nil) {
            self.maxDelayHours = maxDelayHours
            self.customRotationWarning = customRotationWarning
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities {
    public enum SecretRotation: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities.SecretRotation.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case input
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case input
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toggle
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.Items.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.Items.TypeValue
        public var `default`: Double?
        public var description: String?
        @Named("exclusiveMaximum")
        public var exclusiveMaximum: Double?
        @Named("exclusiveMinimum")
        public var exclusiveMinimum: Double?
        public var maximum: Double?
        public var minimum: Double?

        public init(default: Double? = nil, description: String? = nil, exclusiveMaximum: Double? = nil, exclusiveMinimum: Double? = nil, maximum: Double? = nil, minimum: Double? = nil) {
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
            self.type = .number
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.Items.TypeValue,
            default: Double?,
            description: String?,
            exclusiveMaximum: Double?,
            exclusiveMinimum: Double?,
            maximum: Double?,
            minimum: Double?
        ) {
            self.type = type
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slider
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case select
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiOptions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radioButton = "radio-button"
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiOptions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.Items.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.Items.TypeValue
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?

        public init(default: String? = nil, description: String? = nil, enum: [String]? = nil, maxLength: Double? = nil, minLength: Double? = nil, pattern: String? = nil) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.type = .string
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.Items.TypeValue,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?
        ) {
            self.type = type
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiSelect = "multi-select"
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiOptions: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["label", "value"]) {
                    return .label(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .label(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden?

        public init(
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object.Hidden? = nil
        ) {
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelRegion = "vercel-region"
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    public enum UiOptions: Hashable, Sendable, JSON.Coded {
        indirect case label(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Label)
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.Items.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.Items {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["label", "value"]) {
                    return .label(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.coder.parse(json: json)
                    )
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .label(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.coder.json(value)

                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden?

        public init(
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object.Hidden? = nil
        ) {
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.Items.TypeValue
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?

        public init(default: String? = nil, description: String? = nil, enum: [String]? = nil, maxLength: Double? = nil, minLength: Double? = nil, pattern: String? = nil) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.type = .string
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.Items.TypeValue,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?
        ) {
            self.type = type
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiVercelRegion = "multi-vercel-region"
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiOptions: Hashable, Sendable, JSON.Coded {
        indirect case label(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Label)
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Object.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice.coder.parse(
                            json: json
                        )
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object {
    public enum Disabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["label", "value"]) {
                    return .label(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["value"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .label(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden?

        public init(
            label: String,
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label.Hidden? = nil
        ) {
            self.label = label
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?
        public var disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled?
        public var hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden?

        public init(
            value: String,
            description: String? = nil,
            disabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Disabled? = nil,
            hidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object.Hidden? = nil
        ) {
            self.value = value
            self.description = description
            self.disabled = disabled
            self.hidden = hidden
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly.Object.coder.json(value)

                case .flag(let value): try Bool.coder.json(value)

                case .choice(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vercelCountry = "vercel-country"
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    public enum UiOptions: Hashable, Sendable, JSON.Coded {
        indirect case label(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Label)
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription.Object.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domain
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.GitProviders {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiControl {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription.Object.coder.parse(json: json)
                    )
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)

                case .object(let value):
                    try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription.Object.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden.Object.coder.parse(json: json))
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["expr"]) {
                    return .object(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly.Object.coder.parse(json: json)
                    )
                }
                if json.isString && [.string("create"), .string("update")].contains(json) {
                    return .choice(
                        try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice.coder.parse(json: json)
                    )
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    public enum GitProviders: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    public enum UiControl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitNamespace = "git-namespace"
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    public enum UiDescription: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription.Object)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    public enum UiDisabled: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UiFormattedValue: Hashable, Sendable, JSON.Coded {
        public var expr: String

        public init(expr: String) {
            self.expr = expr
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    public enum UiHidden: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace {
    public enum UiReadOnly: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly.Object)
        indirect case flag(Bool)
        indirect case choice(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly.Choice)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("slider") {
                    return .slider(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("multi-select") {
                    return .multiSelect(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("array") && json["ui:control"] == .string("multi-vercel-region") {
                    return .multiVercelRegion(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("select") {
                    return .select(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("radio-button") {
                    return .radioButton(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("vercel-region") {
                    return .vercelRegion(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("vercel-country") {
                    return .vercelCountry(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("input") {
                    return .input(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("number") && json["ui:control"] == .string("input") {
                    return .exclusiveMaximum(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("boolean") && json["ui:control"] == .string("toggle") {
                    return .toggle(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("domain") {
                    return .domain(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("string") && json["ui:control"] == .string("git-namespace") {
                    return .gitNamespace(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .input(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.coder.json(value)
                case .exclusiveMaximum(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.coder.json(value)
                case .toggle(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.coder.json(value)
                case .slider(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.coder.json(value)
                case .select(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.coder.json(value)
                case .radioButton(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.coder.json(value)
                case .multiSelect(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.coder.json(value)
                case .vercelRegion(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.coder.json(value)
                case .multiVercelRegion(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.coder.json(value)
                case .vercelCountry(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.coder.json(value)
                case .domain(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.coder.json(value)
                case .gitNamespace(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiControl
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly?

        public init(
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .input
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiControl,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExclusiveMaximum: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiControl
        public var `default`: Double?
        public var description: String?
        @Named("exclusiveMaximum")
        public var exclusiveMaximum: Double?
        @Named("exclusiveMinimum")
        public var exclusiveMinimum: Double?
        public var maximum: Double?
        public var minimum: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly?

        public init(
            default: Double? = nil,
            description: String? = nil,
            exclusiveMaximum: Double? = nil,
            exclusiveMinimum: Double? = nil,
            maximum: Double? = nil,
            minimum: Double? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .number
            self.uiControl = .input
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiControl,
            default: Double?,
            description: String?,
            exclusiveMaximum: Double?,
            exclusiveMinimum: Double?,
            maximum: Double?,
            minimum: Double?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.maximum = maximum
            self.minimum = minimum
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Toggle: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiControl
        public var `default`: Bool?
        public var description: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly?

        public init(
            default: Bool? = nil,
            description: String? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
            self.type = .boolean
            self.uiControl = .toggle
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiControl,
            default: Bool?,
            description: String?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slider: Hashable, Sendable, JSON.Coded {
        public var items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.Items
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiControl
        @Named("ui:steps")
        public var uiSteps: [Double]
        public var `default`: [Double]?
        public var description: String?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly?

        public init(
            items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.Items,
            uiSteps: [Double],
            default: [Double]? = nil,
            description: String? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly? = nil
        ) {
            self.items = items
            self.uiSteps = uiSteps
            self.`default` = `default`
            self.description = description
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
            self.type = .array
            self.uiControl = .slider
        }

        private init(
            items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.Items,
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiControl,
            uiSteps: [Double],
            default: [Double]?,
            description: String?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider.UiReadOnly?
        ) {
            self.items = items
            self.type = type
            self.uiControl = uiControl
            self.uiSteps = uiSteps
            self.`default` = `default`
            self.description = description
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Select: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly?

        public init(
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .select
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiControl,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadioButton: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly?

        public init(
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .radioButton
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiControl,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiSelect: Hashable, Sendable, JSON.Coded {
        public var items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.Items
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions]
        public var `default`: [String]?
        public var description: String?
        public var example: [String]?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly?

        public init(
            items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.Items,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions],
            default: [String]? = nil,
            description: String? = nil,
            example: [String]? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly? = nil
        ) {
            self.items = items
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .array
            self.uiControl = .multiSelect
        }

        private init(
            items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.Items,
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiControl,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiOptions],
            default: [String]?,
            description: String?,
            example: [String]?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect.UiReadOnly?
        ) {
            self.items = items
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelRegion: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly?

        public init(
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .vercelRegion
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiControl,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiVercelRegion: Hashable, Sendable, JSON.Coded {
        public var items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.Items
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions]
        public var `default`: [String]?
        public var description: String?
        public var example: [String]?
        @Named("maxItems")
        public var maxItems: Double?
        @Named("minItems")
        public var minItems: Double?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly?

        public init(
            items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.Items,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions],
            default: [String]? = nil,
            description: String? = nil,
            example: [String]? = nil,
            maxItems: Double? = nil,
            minItems: Double? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly? = nil
        ) {
            self.items = items
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .array
            self.uiControl = .multiVercelRegion
        }

        private init(
            items: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.Items,
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiControl,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiOptions],
            default: [String]?,
            description: String?,
            example: [String]?,
            maxItems: Double?,
            minItems: Double?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion.UiReadOnly?
        ) {
            self.items = items
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.example = example
            self.maxItems = maxItems
            self.minItems = minItems
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VercelCountry: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiControl
        @Named("ui:options")
        public var uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions]
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly?

        public init(
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions],
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly? = nil
        ) {
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .vercelCountry
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiControl,
            uiOptions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiOptions],
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.uiOptions = uiOptions
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiControl
        public var `default`: String?
        public var description: String?
        public var `enum`: [String]?
        @Named("maxLength")
        public var maxLength: Double?
        @Named("minLength")
        public var minLength: Double?
        public var pattern: String?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly?

        public init(
            default: String? = nil,
            description: String? = nil,
            enum: [String]? = nil,
            maxLength: Double? = nil,
            minLength: Double? = nil,
            pattern: String? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly? = nil
        ) {
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .domain
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiControl,
            default: String?,
            description: String?,
            enum: [String]?,
            maxLength: Double?,
            minLength: Double?,
            pattern: String?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.`default` = `default`
            self.description = description
            self.`enum` = `enum`
            self.maxLength = maxLength
            self.minLength = minLength
            self.pattern = pattern
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitNamespace: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.TypeValue
        @Named("ui:control")
        public let uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiControl
        public var description: String?
        @Named("git:providers")
        public var gitProviders: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.GitProviders]?
        @Named("ui:description")
        public var uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription?
        @Named("ui:disabled")
        public var uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled?
        @Named("ui:formatted-value")
        public var uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiFormattedValue?
        @Named("ui:hidden")
        public var uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden?
        @Named("ui:label")
        public var uiLabel: String?
        @Named("ui:paid-only")
        public var uiPaidOnly: Bool?
        @Named("ui:placeholder")
        public var uiPlaceholder: String?
        @Named("ui:read-only")
        public var uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly?

        public init(
            description: String? = nil,
            gitProviders: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.GitProviders]? = nil,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription? = nil,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled? = nil,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiFormattedValue? = nil,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden? = nil,
            uiLabel: String? = nil,
            uiPaidOnly: Bool? = nil,
            uiPlaceholder: String? = nil,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly? = nil
        ) {
            self.description = description
            self.gitProviders = gitProviders
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
            self.type = .string
            self.uiControl = .gitNamespace
        }

        private init(
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.TypeValue,
            uiControl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiControl,
            description: String?,
            gitProviders: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.GitProviders]?,
            uiDescription: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDescription?,
            uiDisabled: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiDisabled?,
            uiFormattedValue: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiFormattedValue?,
            uiHidden: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiHidden?,
            uiLabel: String?,
            uiPaidOnly: Bool?,
            uiPlaceholder: String?,
            uiReadOnly: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace.UiReadOnly?
        ) {
            self.type = type
            self.uiControl = uiControl
            self.description = description
            self.gitProviders = gitProviders
            self.uiDescription = uiDescription
            self.uiDisabled = uiDisabled
            self.uiFormattedValue = uiFormattedValue
            self.uiHidden = uiHidden
            self.uiLabel = uiLabel
            self.uiPaidOnly = uiPaidOnly
            self.uiPlaceholder = uiPlaceholder
            self.uiReadOnly = uiReadOnly
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case input(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Input)
        indirect case exclusiveMaximum(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.ExclusiveMaximum)
        indirect case toggle(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Toggle)
        indirect case slider(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Slider)
        indirect case select(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Select)
        indirect case radioButton(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.RadioButton)
        indirect case multiSelect(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiSelect)
        indirect case vercelRegion(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelRegion)
        indirect case multiVercelRegion(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.MultiVercelRegion)
        indirect case vercelCountry(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.VercelCountry)
        indirect case domain(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.Domain)
        indirect case gitNamespace(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties.GitNamespace)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ProjectConnectionScopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read-write:deployment": .readWriteDeployment
            case "read-write:deployment-check": .readWriteDeploymentCheck
            case "read-write:domain": .readWriteDomain
            case "read-write:drains": .readWriteDrains
            case "read-write:global-project-env-vars": .readWriteGlobalProjectEnvVars
            case "read-write:integration-deployment-action": .readWriteIntegrationDeploymentAction
            case "read-write:log-drain": .readWriteLogDrain
            case "read-write:project-env-vars": .readWriteProjectEnvVars
            case "read-write:project-protection-bypass": .readWriteProjectProtectionBypass
            case "read:deployment": .readDeployment
            case "read:domain": .readDomain
            case "read:project": .readProject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readWriteDeployment: "read-write:deployment"
        case .readWriteDeploymentCheck: "read-write:deployment-check"
        case .readWriteDomain: "read-write:domain"
        case .readWriteDrains: "read-write:drains"
        case .readWriteGlobalProjectEnvVars: "read-write:global-project-env-vars"
        case .readWriteIntegrationDeploymentAction: "read-write:integration-deployment-action"
        case .readWriteLogDrain: "read-write:log-drain"
        case .readWriteProjectEnvVars: "read-write:project-env-vars"
        case .readWriteProjectProtectionBypass: "read-write:project-protection-bypass"
        case .readDeployment: "read:deployment"
        case .readDomain: "read:domain"
        case .readProject: "read:project"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Tags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "authentication": .authentication
            case "blob": .blob
            case "checks": .checks
            case "drains": .drains
            case "edge-config": .edgeConfig
            case "experimentation": .experimentation
            case "kv": .kv
            case "libsql": .libsql
            case "logDrain": .logDrain
            case "mcp": .mcp
            case "messaging": .messaging
            case "mysql": .mysql
            case "observability": .observability
            case "other": .other
            case "postgres": .postgres
            case "rds": .rds
            case "redis": .redis
            case "sqlite": .sqlite
            case "storage": .storage
            case "tag_agents": .tagAgents
            case "tag_ai": .tagAi
            case "tag_analytics": .tagAnalytics
            case "tag_authentication": .tagAuthentication
            case "tag_checks": .tagChecks
            case "tag_cms": .tagCms
            case "tag_code_repository": .tagCodeRepository
            case "tag_code_review": .tagCodeReview
            case "tag_code_security": .tagCodeSecurity
            case "tag_code_testing": .tagCodeTesting
            case "tag_commerce": .tagCommerce
            case "tag_databases": .tagDatabases
            case "tag_dev_tools": .tagDevTools
            case "tag_experimentation": .tagExperimentation
            case "tag_flags": .tagFlags
            case "tag_logDrain": .tagLogDrain
            case "tag_logging": .tagLogging
            case "tag_messaging": .tagMessaging
            case "tag_monitoring": .tagMonitoring
            case "tag_observability": .tagObservability
            case "tag_other": .tagOther
            case "tag_payments": .tagPayments
            case "tag_performance": .tagPerformance
            case "tag_productivity": .tagProductivity
            case "tag_searching": .tagSearching
            case "tag_security": .tagSecurity
            case "tag_storage": .tagStorage
            case "tag_support_agent": .tagSupportAgent
            case "tag_testing": .tagTesting
            case "tag_traceDrain": .tagTraceDrain
            case "tag_video": .tagVideo
            case "tag_web_automation": .tagWebAutomation
            case "tag_workflow": .tagWorkflow
            case "traceDrain": .traceDrain
            case "vector": .vector
            case "video": .video
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .authentication: "authentication"
        case .blob: "blob"
        case .checks: "checks"
        case .drains: "drains"
        case .edgeConfig: "edge-config"
        case .experimentation: "experimentation"
        case .kv: "kv"
        case .libsql: "libsql"
        case .logDrain: "logDrain"
        case .mcp: "mcp"
        case .messaging: "messaging"
        case .mysql: "mysql"
        case .observability: "observability"
        case .other: "other"
        case .postgres: "postgres"
        case .rds: "rds"
        case .redis: "redis"
        case .sqlite: "sqlite"
        case .storage: "storage"
        case .tagAgents: "tag_agents"
        case .tagAi: "tag_ai"
        case .tagAnalytics: "tag_analytics"
        case .tagAuthentication: "tag_authentication"
        case .tagChecks: "tag_checks"
        case .tagCms: "tag_cms"
        case .tagCodeRepository: "tag_code_repository"
        case .tagCodeReview: "tag_code_review"
        case .tagCodeSecurity: "tag_code_security"
        case .tagCodeTesting: "tag_code_testing"
        case .tagCommerce: "tag_commerce"
        case .tagDatabases: "tag_databases"
        case .tagDevTools: "tag_dev_tools"
        case .tagExperimentation: "tag_experimentation"
        case .tagFlags: "tag_flags"
        case .tagLogDrain: "tag_logDrain"
        case .tagLogging: "tag_logging"
        case .tagMessaging: "tag_messaging"
        case .tagMonitoring: "tag_monitoring"
        case .tagObservability: "tag_observability"
        case .tagOther: "tag_other"
        case .tagPayments: "tag_payments"
        case .tagPerformance: "tag_performance"
        case .tagProductivity: "tag_productivity"
        case .tagSearching: "tag_searching"
        case .tagSecurity: "tag_security"
        case .tagStorage: "tag_storage"
        case .tagSupportAgent: "tag_support_agent"
        case .tagTesting: "tag_testing"
        case .tagTraceDrain: "tag_traceDrain"
        case .tagVideo: "tag_video"
        case .tagWebAutomation: "tag_web_automation"
        case .tagWorkflow: "tag_workflow"
        case .traceDrain: "traceDrain"
        case .vector: "vector"
        case .video: "video"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.CredentialTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add_drain": .addDrain
            case "configure_project_connections": .configureProjectConnections
            case "connect_to_project": .connectToProject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addDrain: "add_drain"
        case .configureProjectConnections: "configure_project_connections"
        case .connectToProject: "connect_to_project"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addDrain
        case configureProjectConnections
        case connectToProject
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        public var type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions.TypeValue

        public init(type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions.TypeValue) {
            self.type = type
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Steps: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var title: String
        public var actions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions]?

        public init(content: String, title: String, actions: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps.Actions]? = nil) {
            self.content = content
            self.title = title
            self.actions = actions
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.CredentialTypesCreate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.SecretRotation {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["maxDelayHours"]) {
                    return .object(try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.SecretRotation.Object.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.SecretRotation.Object.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.SecretRotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        @Named("maxDelayHours")
        public var maxDelayHours: Double
        @Named("customRotationWarning")
        public var customRotationWarning: String?

        public init(maxDelayHours: Double, customRotationWarning: String? = nil) {
            self.maxDelayHours = maxDelayHours
            self.customRotationWarning = customRotationWarning
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities {
    public enum CredentialTypesCreate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities {
    public enum SecretRotation: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.SecretRotation.Object)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens.Beta {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens {
    public enum Beta: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var billable: Bool?
        public var checks: Bool?
        @Named("connectedImportResource")
        public var connectedImportResource: Bool?
        @Named("connectedProvisioning")
        public var connectedProvisioning: Bool?
        @Named("credentialTypesCreate")
        public var credentialTypesCreate: [[VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.CredentialTypesCreate]]?
        @Named("flexCommitEligible")
        public var flexCommitEligible: Bool?
        @Named("importResource")
        public var importResource: Bool?
        @Named("maxAllowedTeams")
        public var maxAllowedTeams: Double?
        public var mcp: Bool?
        @Named("mcpConfiguration")
        public var mcpConfiguration: Bool?
        @Named("mcpReadonly")
        public var mcpReadonly: Bool?
        @Named("multipleConnectedAccounts")
        public var multipleConnectedAccounts: Bool?
        @Named("nativeImportResource")
        public var nativeImportResource: Bool?
        public var provisioning: Bool?
        @Named("requiresBrowserInstall")
        public var requiresBrowserInstall: Bool?
        @Named("secretRotation")
        public var secretRotation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.SecretRotation?
        public var sso: Bool?
        @Named("templateCloneOnly")
        public var templateCloneOnly: Bool?
        public var transferable: Bool?
        @Named("updateConfiguration")
        public var updateConfiguration: Bool?
        @Named("v0Flavors")
        public var v0Flavors: Bool?

        public init(
            billable: Bool? = nil,
            checks: Bool? = nil,
            connectedImportResource: Bool? = nil,
            connectedProvisioning: Bool? = nil,
            credentialTypesCreate: [[VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.CredentialTypesCreate]]? = nil,
            flexCommitEligible: Bool? = nil,
            importResource: Bool? = nil,
            maxAllowedTeams: Double? = nil,
            mcp: Bool? = nil,
            mcpConfiguration: Bool? = nil,
            mcpReadonly: Bool? = nil,
            multipleConnectedAccounts: Bool? = nil,
            nativeImportResource: Bool? = nil,
            provisioning: Bool? = nil,
            requiresBrowserInstall: Bool? = nil,
            secretRotation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities.SecretRotation? = nil,
            sso: Bool? = nil,
            templateCloneOnly: Bool? = nil,
            transferable: Bool? = nil,
            updateConfiguration: Bool? = nil,
            v0Flavors: Bool? = nil
        ) {
            self.billable = billable
            self.checks = checks
            self.connectedImportResource = connectedImportResource
            self.connectedProvisioning = connectedProvisioning
            self.credentialTypesCreate = credentialTypesCreate
            self.flexCommitEligible = flexCommitEligible
            self.importResource = importResource
            self.maxAllowedTeams = maxAllowedTeams
            self.mcp = mcp
            self.mcpConfiguration = mcpConfiguration
            self.mcpReadonly = mcpReadonly
            self.multipleConnectedAccounts = multipleConnectedAccounts
            self.nativeImportResource = nativeImportResource
            self.provisioning = provisioning
            self.requiresBrowserInstall = requiresBrowserInstall
            self.secretRotation = secretRotation
            self.sso = sso
            self.templateCloneOnly = templateCloneOnly
            self.transferable = transferable
            self.updateConfiguration = updateConfiguration
            self.v0Flavors = v0Flavors
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcResourceTokens: Hashable, Sendable, JSON.Coded {
        public let beta: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens.Beta

        public init() {
            self.beta = .`true`
        }

        private init(beta: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens.Beta) {
            self.beta = beta
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.LogDrainStatus {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.PrimaryProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "authentication": .authentication
            case "checks": .checks
            case "experimentation": .experimentation
            case "logDrain": .logDrain
            case "messaging": .messaging
            case "observability": .observability
            case "other": .other
            case "storage": .storage
            case "traceDrain": .traceDrain
            case "video": .video
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .authentication: "authentication"
        case .checks: "checks"
        case .experimentation: "experimentation"
        case .logDrain: "logDrain"
        case .messaging: "messaging"
        case .observability: "observability"
        case .other: "other"
        case .storage: "storage"
        case .traceDrain: "traceDrain"
        case .video: "video"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.SupportedProtocols {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ai": .ai
            case "authentication": .authentication
            case "checks": .checks
            case "experimentation": .experimentation
            case "logDrain": .logDrain
            case "messaging": .messaging
            case "observability": .observability
            case "other": .other
            case "storage": .storage
            case "traceDrain": .traceDrain
            case "video": .video
            case "workflow": .workflow
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ai: "ai"
        case .authentication: "authentication"
        case .checks: "checks"
        case .experimentation: "experimentation"
        case .logDrain: "logDrain"
        case .messaging: "messaging"
        case .observability: "observability"
        case .other: "other"
        case .storage: "storage"
        case .traceDrain: "traceDrain"
        case .video: "video"
        case .workflow: "workflow"
        case .otherValue(let value): value
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("agentTools")
        public var agentTools: Bool?
        @Named("autoSensitive")
        public var autoSensitive: Bool?
        public var billable: Bool?
        @Named("connectedImportResource")
        public var connectedImportResource: Bool?
        @Named("databaseUI")
        public var databaseUi: Bool?
        @Named("importResource")
        public var importResource: Bool?
        public var linking: Bool?
        public var mcp: Bool?
        @Named("mcpReadonly")
        public var mcpReadonly: Bool?
        @Named("nativeImportResource")
        public var nativeImportResource: Bool?
        public var projects: Bool?
        public var sandbox: Bool?
        @Named("secretRotation")
        public var secretRotation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities.SecretRotation?
        @Named("secretsSync")
        public var secretsSync: Bool?
        public var sso: Bool?
        public var transferable: Bool?
        public var v0: Bool?
        @Named("v0Flavors")
        public var v0Flavors: Bool?

        public init(
            agentTools: Bool? = nil,
            autoSensitive: Bool? = nil,
            billable: Bool? = nil,
            connectedImportResource: Bool? = nil,
            databaseUi: Bool? = nil,
            importResource: Bool? = nil,
            linking: Bool? = nil,
            mcp: Bool? = nil,
            mcpReadonly: Bool? = nil,
            nativeImportResource: Bool? = nil,
            projects: Bool? = nil,
            sandbox: Bool? = nil,
            secretRotation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities.SecretRotation? = nil,
            secretsSync: Bool? = nil,
            sso: Bool? = nil,
            transferable: Bool? = nil,
            v0: Bool? = nil,
            v0Flavors: Bool? = nil
        ) {
            self.agentTools = agentTools
            self.autoSensitive = autoSensitive
            self.billable = billable
            self.connectedImportResource = connectedImportResource
            self.databaseUi = databaseUi
            self.importResource = importResource
            self.linking = linking
            self.mcp = mcp
            self.mcpReadonly = mcpReadonly
            self.nativeImportResource = nativeImportResource
            self.projects = projects
            self.sandbox = sandbox
            self.secretRotation = secretRotation
            self.secretsSync = secretsSync
            self.sso = sso
            self.transferable = transferable
            self.v0 = v0
            self.v0Flavors = v0Flavors
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataSchema: Hashable, Sendable, JSON.Coded {
        public var properties: [String: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties]
        public let type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.TypeValue
        public var required: [String]?
        @Named("ui:order")
        public var uiOrder: [String]?

        public init(
            properties: [String: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties],
            required: [String]? = nil,
            uiOrder: [String]? = nil
        ) {
            self.properties = properties
            self.required = required
            self.uiOrder = uiOrder
            self.type = .object
        }

        private init(
            properties: [String: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.Properties],
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema.TypeValue,
            required: [String]?,
            uiOrder: [String]?
        ) {
            self.properties = properties
            self.type = type
            self.required = required
            self.uiOrder = uiOrder
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum ProjectConnectionScopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readWriteDeployment
        case readWriteDeploymentCheck
        case readWriteDomain
        case readWriteDrains
        case readWriteGlobalProjectEnvVars
        case readWriteIntegrationDeploymentAction
        case readWriteLogDrain
        case readWriteProjectEnvVars
        case readWriteProjectProtectionBypass
        case readDeployment
        case readDomain
        case readProject
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceLinks: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var title: String

        public init(href: String, title: String) {
            self.href = href
            self.title = title
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum Tags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case authentication
        case blob
        case checks
        case drains
        case edgeConfig
        case experimentation
        case kv
        case libsql
        case logDrain
        case mcp
        case messaging
        case mysql
        case observability
        case other
        case postgres
        case rds
        case redis
        case sqlite
        case storage
        case tagAgents
        case tagAi
        case tagAnalytics
        case tagAuthentication
        case tagChecks
        case tagCms
        case tagCodeRepository
        case tagCodeReview
        case tagCodeSecurity
        case tagCodeTesting
        case tagCommerce
        case tagDatabases
        case tagDevTools
        case tagExperimentation
        case tagFlags
        case tagLogDrain
        case tagLogging
        case tagMessaging
        case tagMonitoring
        case tagObservability
        case tagOther
        case tagPayments
        case tagPerformance
        case tagProductivity
        case tagSearching
        case tagSecurity
        case tagStorage
        case tagSupportAgent
        case tagTesting
        case tagTraceDrain
        case tagVideo
        case tagWebAutomation
        case tagWorkflow
        case traceDrain
        case vector
        case video
        case workflow
        case otherValue(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Repl: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("supportsReadOnlyMode")
        public var supportsReadOnlyMode: Bool
        @Named("welcomeMessage")
        public var welcomeMessage: String?

        public init(enabled: Bool, supportsReadOnlyMode: Bool, welcomeMessage: String? = nil) {
            self.enabled = enabled
            self.supportsReadOnlyMode = supportsReadOnlyMode
            self.welcomeMessage = welcomeMessage
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Guides: Hashable, Sendable, JSON.Coded {
        public var framework: String
        public var steps: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps]
        public var title: String
        @Named("credentialTypes")
        public var credentialTypes: [[VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.CredentialTypes]]?

        public init(
            framework: String,
            steps: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.Steps],
            title: String,
            credentialTypes: [[VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides.CredentialTypes]]? = nil
        ) {
            self.framework = framework
            self.steps = steps
            self.title = title
            self.credentialTypes = credentialTypes
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        public var icon: String
        public var id: String
        public var name: String
        public var slug: String
        public var capabilities: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities?
        public var flags: [String]?
        @Named("oidcResourceTokens")
        public var oidcResourceTokens: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens?
        @Named("supportsInstallationBillingPlans")
        public var supportsInstallationBillingPlans: Bool?

        public init(
            icon: String,
            id: String,
            name: String,
            slug: String,
            capabilities: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.Capabilities? = nil,
            flags: [String]? = nil,
            oidcResourceTokens: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration.OidcResourceTokens? = nil,
            supportsInstallationBillingPlans: Bool? = nil
        ) {
            self.icon = icon
            self.id = id
            self.name = name
            self.slug = slug
            self.capabilities = capabilities
            self.flags = flags
            self.oidcResourceTokens = oidcResourceTokens
            self.supportsInstallationBillingPlans = supportsInstallationBillingPlans
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum LogDrainStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum PrimaryProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case authentication
        case checks
        case experimentation
        case logDrain
        case messaging
        case observability
        case other
        case storage
        case traceDrain
        case video
        case workflow
        case otherValue(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product {
    public enum SupportedProtocols: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ai
        case authentication
        case checks
        case experimentation
        case logDrain
        case messaging
        case observability
        case other
        case storage
        case traceDrain
        case video
        case workflow
        case otherValue(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication.AppUrls.Target {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication.AppUrls {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUrls: Hashable, Sendable, JSON.Coded {
        public var target: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication.AppUrls.Target
        public var url: String

        public init(target: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication.AppUrls.Target, url: String) {
            self.target = target
            self.url = url
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        @Named("appUrls")
        public var appUrls: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication.AppUrls]?

        public init(appUrls: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication.AppUrls]? = nil) {
            self.appUrls = appUrls
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Experimentation: Hashable, Sendable, JSON.Coded {
        @Named("edgeConfigId")
        public var edgeConfigId: String?
        @Named("edgeConfigSyncingEnabled")
        public var edgeConfigSyncingEnabled: Bool?
        @Named("edgeConfigTokenId")
        public var edgeConfigTokenId: String?
        @Named("globalConfigId")
        public var globalConfigId: String?
        @Named("globalConfigSyncingEnabled")
        public var globalConfigSyncingEnabled: Bool?

        public init(edgeConfigId: String? = nil, edgeConfigSyncingEnabled: Bool? = nil, edgeConfigTokenId: String? = nil, globalConfigId: String? = nil, globalConfigSyncingEnabled: Bool? = nil) {
            self.edgeConfigId = edgeConfigId
            self.edgeConfigSyncingEnabled = edgeConfigSyncingEnabled
            self.edgeConfigTokenId = edgeConfigTokenId
            self.globalConfigId = globalConfigId
            self.globalConfigSyncingEnabled = globalConfigSyncingEnabled
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Targets {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectFilter: Hashable, Sendable, JSON.Coded {
        public var git: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git?

        public init(git: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter.Git? = nil) {
            self.git = git
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsMetadata: Hashable, Sendable, JSON.Coded {
        public var environments: [String]
        @Named("environmentVariables")
        public var environmentVariables: [String]
        public var id: String
        public var name: String
        @Named("projectId")
        public var projectId: String
        public var deployments: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Deployments?
        @Named("envVarPrefix")
        public var envVarPrefix: String?
        public var framework: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Framework?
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
            deployments: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Deployments? = nil,
            envVarPrefix: String? = nil,
            framework: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata.Framework? = nil,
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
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

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlan: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        @Named("paymentMethodRequired")
        public var paymentMethodRequired: Bool
        public var scope: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.Scope
        public var type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.TypeValue
        public var cost: String?
        public var details: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.Details]?
        public var disabled: Bool?
        @Named("disabledReason")
        public var disabledReason: String?
        @Named("effectiveDate")
        public var effectiveDate: String?
        @Named("highlightedDetails")
        public var highlightedDetails: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.HighlightedDetails]?
        @Named("initialCharge")
        public var initialCharge: String?
        @Named("maximumAmount")
        public var maximumAmount: String?
        @Named("maximumAmountAutoPurchasePerPeriod")
        public var maximumAmountAutoPurchasePerPeriod: String?
        @Named("minimumAmount")
        public var minimumAmount: String?
        @Named("preauthorizationAmount")
        public var preauthorizationAmount: Double?
        public var quote: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.Quote]?

        public init(
            description: String,
            id: String,
            name: String,
            paymentMethodRequired: Bool,
            scope: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.Scope,
            type: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.TypeValue,
            cost: String? = nil,
            details: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.Details]? = nil,
            disabled: Bool? = nil,
            disabledReason: String? = nil,
            effectiveDate: String? = nil,
            highlightedDetails: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.HighlightedDetails]? = nil,
            initialCharge: String? = nil,
            maximumAmount: String? = nil,
            maximumAmountAutoPurchasePerPeriod: String? = nil,
            minimumAmount: String? = nil,
            preauthorizationAmount: Double? = nil,
            quote: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan.Quote]? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.paymentMethodRequired = paymentMethodRequired
            self.scope = scope
            self.type = type
            self.cost = cost
            self.details = details
            self.disabled = disabled
            self.disabledReason = disabledReason
            self.effectiveDate = effectiveDate
            self.highlightedDetails = highlightedDetails
            self.initialCharge = initialCharge
            self.maximumAmount = maximumAmount
            self.maximumAmountAutoPurchasePerPeriod = maximumAmountAutoPurchasePerPeriod
            self.minimumAmount = minimumAmount
            self.preauthorizationAmount = preauthorizationAmount
            self.quote = quote
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("agentTools")
        public var agentTools: Bool?
        @Named("autoSensitive")
        public var autoSensitive: Bool?
        @Named("availableCredentialTypes")
        public var availableCredentialTypes: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.AvailableCredentialTypes]?
        public var billable: Bool?
        @Named("credentialTypesTransitions")
        public var credentialTypesTransitions: [[VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.CredentialTypesTransitions]]?
        public var mcp: Bool?
        @Named("mcpReadonly")
        public var mcpReadonly: Bool?
        public var projects: Bool?
        @Named("secretRotation")
        public var secretRotation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.SecretRotation?
        @Named("secretsSync")
        public var secretsSync: Bool?
        public var sso: Bool?
        public var transferable: Bool?
        public var v0: Bool?

        public init(
            agentTools: Bool? = nil,
            autoSensitive: Bool? = nil,
            availableCredentialTypes: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.AvailableCredentialTypes]? = nil,
            billable: Bool? = nil,
            credentialTypesTransitions: [[VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.CredentialTypesTransitions]]? = nil,
            mcp: Bool? = nil,
            mcpReadonly: Bool? = nil,
            projects: Bool? = nil,
            secretRotation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities.SecretRotation? = nil,
            secretsSync: Bool? = nil,
            sso: Bool? = nil,
            transferable: Bool? = nil,
            v0: Bool? = nil
        ) {
            self.agentTools = agentTools
            self.autoSensitive = autoSensitive
            self.availableCredentialTypes = availableCredentialTypes
            self.billable = billable
            self.credentialTypesTransitions = credentialTypesTransitions
            self.mcp = mcp
            self.mcpReadonly = mcpReadonly
            self.projects = projects
            self.secretRotation = secretRotation
            self.secretsSync = secretsSync
            self.sso = sso
            self.transferable = transferable
            self.v0 = v0
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum CredentialTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case `static`
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialTypesTransition: Hashable, Sendable, JSON.Coded {
        @Named("requestedAt")
        public var requestedAt: Double
        public var to: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition.To]
        @Named("completedAt")
        public var completedAt: Double?

        public init(requestedAt: Double, to: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition.To], completedAt: Double? = nil) {
            self.requestedAt = requestedAt
            self.to = to
            self.completedAt = completedAt
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum ExternalResourceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case onboarding
        case pending
        case ready
        case resumed
        case suspended
        case uninstalled
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case textList([String])
        indirect case numberList([Double])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var level: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Notification.Level
        public var title: String
        public var href: String?
        public var message: String?

        public init(level: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Notification.Level, title: String, href: String? = nil, message: String? = nil) {
            self.level = level
            self.title = title
            self.href = href
            self.message = message
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linked
        case owned
        case sandbox
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var integration: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("supportedProtocols")
        public var supportedProtocols: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.SupportedProtocols]
        @Named("agentSkills")
        public var agentSkills: [String]?
        public var capabilities: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities?
        @Named("disableResourceRenaming")
        public var disableResourceRenaming: Bool?
        @Named("iconUrl")
        public var iconUrl: String?
        public var id: String?
        @Named("metadataSchema")
        public var metadataSchema: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema?
        public var name: String?
        @Named("projectConnectionScopes")
        public var projectConnectionScopes: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ProjectConnectionScopes]?
        @Named("resourceLinks")
        public var resourceLinks: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ResourceLinks]?
        @Named("resourceTitle")
        public var resourceTitle: String?
        @Named("shortDescription")
        public var shortDescription: String?
        @Named("showSSOLinkOnProjectConnection")
        public var showSsoLinkOnProjectConnection: Bool?
        public var slug: String?
        public var tags: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Tags]?
        public var repl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Repl?
        public var guides: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides]?
        public var aliases: [String]?
        @Named("logDrainStatus")
        public var logDrainStatus: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.LogDrainStatus?
        @Named("primaryProtocol")
        public var primaryProtocol: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.PrimaryProtocol?

        @inline(never)
        public init(
            integration: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Integration,
            integrationConfigurationId: String,
            supportedProtocols: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.SupportedProtocols],
            agentSkills: [String]? = nil,
            capabilities: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Capabilities? = nil,
            disableResourceRenaming: Bool? = nil,
            iconUrl: String? = nil,
            id: String? = nil,
            metadataSchema: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.MetadataSchema? = nil,
            name: String? = nil,
            projectConnectionScopes: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ProjectConnectionScopes]? = nil,
            resourceLinks: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.ResourceLinks]? = nil,
            resourceTitle: String? = nil,
            shortDescription: String? = nil,
            showSsoLinkOnProjectConnection: Bool? = nil,
            slug: String? = nil,
            tags: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Tags]? = nil,
            repl: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Repl? = nil,
            guides: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.Guides]? = nil,
            aliases: [String]? = nil,
            logDrainStatus: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.LogDrainStatus? = nil,
            primaryProtocol: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product.PrimaryProtocol? = nil
        ) {
            self.integration = integration
            self.integrationConfigurationId = integrationConfigurationId
            self.supportedProtocols = supportedProtocols
            self.agentSkills = agentSkills
            self.capabilities = capabilities
            self.disableResourceRenaming = disableResourceRenaming
            self.iconUrl = iconUrl
            self.id = id
            self.metadataSchema = metadataSchema
            self.name = name
            self.projectConnectionScopes = projectConnectionScopes
            self.resourceLinks = resourceLinks
            self.resourceTitle = resourceTitle
            self.shortDescription = shortDescription
            self.showSsoLinkOnProjectConnection = showSsoLinkOnProjectConnection
            self.slug = slug
            self.tags = tags
            self.repl = repl
            self.guides = guides
            self.aliases = aliases
            self.logDrainStatus = logDrainStatus
            self.primaryProtocol = primaryProtocol
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolSettings: Hashable, Sendable, JSON.Coded {
        public var authentication: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication?
        public var experimentation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Experimentation?

        public init(
            authentication: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Authentication? = nil,
            experimentation: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings.Experimentation? = nil
        ) {
            self.authentication = authentication
            self.experimentation = experimentation
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTokenMetadata: Hashable, Sendable, JSON.Coded {
        @Named("defaultRole")
        public var defaultRole: String?
        public var roles: [String]?

        public init(defaultRole: String? = nil, roles: [String]? = nil) {
            self.defaultRole = defaultRole
            self.roles = roles
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var length: Double
        public var name: String
        @Named("frameworkPublishable")
        public var frameworkPublishable: Bool?
        @Named("nonSensitive")
        public var nonSensitive: Bool?
        @Named("tokenSetKey")
        public var tokenSetKey: String?

        public init(length: Double, name: String, frameworkPublishable: Bool? = nil, nonSensitive: Bool? = nil, tokenSetKey: String? = nil) {
            self.length = length
            self.name = name
            self.frameworkPublishable = frameworkPublishable
            self.nonSensitive = nonSensitive
            self.tokenSetKey = tokenSetKey
        }
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        @Named("projectsMetadata")
        public var projectsMetadata: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata]
        @Named("usageQuotaExceeded")
        public var usageQuotaExceeded: Bool
        @Named("externalResourceId")
        public var externalResourceId: String
        public var product: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product
        public var secrets: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Secrets]
        @Named("projectFilter")
        public var projectFilter: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter?
        public var status: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Status?
        @Named("totalConnectedProjects")
        public var totalConnectedProjects: Double?
        @Named("billingPlan")
        public var billingPlan: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan?
        public var capabilities: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities?
        @Named("credentialTypes")
        public var credentialTypes: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypes]?
        @Named("credentialTypesTransition")
        public var credentialTypesTransition: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition?
        @Named("directPartnerConsoleUrl")
        public var directPartnerConsoleUrl: String?
        @Named("externalResourceStatus")
        public var externalResourceStatus: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ExternalResourceStatus?
        public var metadata: [String: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Metadata]?
        public var notification: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Notification?
        public var ownership: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Ownership?
        @Named("parentId")
        public var parentId: String?
        @Named("protocolSettings")
        public var protocolSettings: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings?
        @Named("resourceTokenMetadata")
        public var resourceTokenMetadata: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ResourceTokenMetadata?
        @Named("secretRotationCompletedAt")
        public var secretRotationCompletedAt: Double?
        @Named("secretRotationRequestedAt")
        public var secretRotationRequestedAt: Double?
        @Named("secretRotationRequestedBy")
        public var secretRotationRequestedBy: String?
        @Named("secretRotationRequestedReason")
        public var secretRotationRequestedReason: String?
        @Named("secretsAppliedAt")
        public var secretsAppliedAt: Double?
        public var targets: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Targets]?

        @inline(never)
        public init(
            projectsMetadata: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectsMetadata],
            usageQuotaExceeded: Bool,
            externalResourceId: String,
            product: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Product,
            secrets: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Secrets],
            projectFilter: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProjectFilter? = nil,
            status: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Status? = nil,
            totalConnectedProjects: Double? = nil,
            billingPlan: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.BillingPlan? = nil,
            capabilities: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Capabilities? = nil,
            credentialTypes: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypes]? = nil,
            credentialTypesTransition: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.CredentialTypesTransition? = nil,
            directPartnerConsoleUrl: String? = nil,
            externalResourceStatus: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ExternalResourceStatus? = nil,
            metadata: [String: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Metadata]? = nil,
            notification: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Notification? = nil,
            ownership: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Ownership? = nil,
            parentId: String? = nil,
            protocolSettings: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ProtocolSettings? = nil,
            resourceTokenMetadata: VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.ResourceTokenMetadata? = nil,
            secretRotationCompletedAt: Double? = nil,
            secretRotationRequestedAt: Double? = nil,
            secretRotationRequestedBy: String? = nil,
            secretRotationRequestedReason: String? = nil,
            secretsAppliedAt: Double? = nil,
            targets: [VercelContracts8.V1.Storage.Stores.Integration.Direct.Reply.Create.Store.Targets]? = nil
        ) {
            self.projectsMetadata = projectsMetadata
            self.usageQuotaExceeded = usageQuotaExceeded
            self.externalResourceId = externalResourceId
            self.product = product
            self.secrets = secrets
            self.projectFilter = projectFilter
            self.status = status
            self.totalConnectedProjects = totalConnectedProjects
            self.billingPlan = billingPlan
            self.capabilities = capabilities
            self.credentialTypes = credentialTypes
            self.credentialTypesTransition = credentialTypesTransition
            self.directPartnerConsoleUrl = directPartnerConsoleUrl
            self.externalResourceStatus = externalResourceStatus
            self.metadata = metadata
            self.notification = notification
            self.ownership = ownership
            self.parentId = parentId
            self.protocolSettings = protocolSettings
            self.resourceTokenMetadata = resourceTokenMetadata
            self.secretRotationCompletedAt = secretRotationCompletedAt
            self.secretRotationRequestedAt = secretRotationRequestedAt
            self.secretRotationRequestedBy = secretRotationRequestedBy
            self.secretRotationRequestedReason = secretRotationRequestedReason
            self.secretsAppliedAt = secretsAppliedAt
            self.targets = targets
        }
    }
}
