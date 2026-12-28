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

extension VercelContracts9.V2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checks: Checks.Interface, Sendable {
        public protocol Interface {
            var runs: VercelContracts9.V2.Projects.Checks.Runs { get }
            func list(idOrName: String, _ query: VercelContracts9.V2.Projects.Checks.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts9.V2.Projects.Checks.Request.CreateQuery,
                _ request: VercelContracts9.V2.Projects.Checks.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Reply.Create
            func get(idOrName: String, checkId: String, _ query: VercelContracts9.V2.Projects.Checks.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Reply.Get
            func update(
                idOrName: String,
                checkId: String,
                _ query: VercelContracts9.V2.Projects.Checks.Request.UpdateQuery,
                _ request: VercelContracts9.V2.Projects.Checks.Request.Update
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Reply.Update
            func delete(
                idOrName: String,
                checkId: String,
                _ query: VercelContracts9.V2.Projects.Checks.Request.DeleteQuery
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Projects.Checks.Reply.Delete
        }
    }
}

extension VercelContracts9.V2.Projects.Checks: HTTP.Interface {}

extension VercelContracts9.V2.Projects.Checks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "checks"
        HTTP.Query.form(VercelContracts9.V2.Projects.Checks.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Projects.Checks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/projects"
        \.idOrName
        "checks"
        HTTP.Query.form(VercelContracts9.V2.Projects.Checks.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Projects.Checks.Request.Create.self)
    }
}

extension VercelContracts9.V2.Projects.Checks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts9.V2.Projects.Checks.Request.GetQuery.self)
    }
}

extension VercelContracts9.V2.Projects.Checks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/projects"
        \.idOrName
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts9.V2.Projects.Checks.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Projects.Checks.Request.Update.self)
    }
}

extension VercelContracts9.V2.Projects.Checks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/projects"
        \.idOrName
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts9.V2.Projects.Checks.Request.DeleteQuery.self)
    }
}

extension VercelContracts9.V2.Projects.Checks {
    public enum Request {}
}

extension VercelContracts9.V2.Projects.Checks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var blocks: VercelContracts9.V2.Projects.Checks.Request.ListQuery.Blocks?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(blocks: VercelContracts9.V2.Projects.Checks.Request.ListQuery.Blocks? = nil, teamId: String? = nil, slug: String? = nil) {
            self.blocks = blocks
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request {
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

extension VercelContracts9.V2.Projects.Checks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var requires: VercelContracts9.V2.Projects.Checks.Request.Create.Requires
        @Named("isRerequestable")
        public var isRerequestable: Bool?
        public var targets: [String]?
        public var blocks: VercelContracts9.V2.Projects.Checks.Request.Create.Blocks?
        public var source: VercelContracts9.V2.Projects.Checks.Request.Create.Source?
        public var timeout: Double?

        public init(
            name: String,
            requires: VercelContracts9.V2.Projects.Checks.Request.Create.Requires,
            isRerequestable: Bool? = nil,
            targets: [String]? = nil,
            blocks: VercelContracts9.V2.Projects.Checks.Request.Create.Blocks? = nil,
            source: VercelContracts9.V2.Projects.Checks.Request.Create.Source? = nil,
            timeout: Double? = nil
        ) {
            self.name = name
            self.requires = requires
            self.isRerequestable = isRerequestable
            self.targets = targets
            self.blocks = blocks
            self.source = source
            self.timeout = timeout
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request {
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

extension VercelContracts9.V2.Projects.Checks.Request {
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

extension VercelContracts9.V2.Projects.Checks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("isRerequestable")
        public var isRerequestable: Bool?
        public var requires: VercelContracts9.V2.Projects.Checks.Request.Update.Requires?
        public var targets: [String]?
        public var blocks: VercelContracts9.V2.Projects.Checks.Request.Update.Blocks?
        public var timeout: Double?

        public init(
            name: String? = nil,
            isRerequestable: Bool? = nil,
            requires: VercelContracts9.V2.Projects.Checks.Request.Update.Requires? = nil,
            targets: [String]? = nil,
            blocks: VercelContracts9.V2.Projects.Checks.Request.Update.Blocks? = nil,
            timeout: Double? = nil
        ) {
            self.name = name
            self.isRerequestable = isRerequestable
            self.requires = requires
            self.targets = targets
            self.blocks = blocks
            self.timeout = timeout
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request {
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

extension VercelContracts9.V2.Projects.Checks {
    public enum Reply {}
}

extension VercelContracts9.V2.Projects.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("availableNativeChecks")
        public var availableNativeChecks: [String]
        public var checks: [VercelContracts9.V2.Projects.Checks.Reply.List.Checks]

        public init(availableNativeChecks: [String], checks: [VercelContracts9.V2.Projects.Checks.Reply.List.Checks]) {
            self.availableNativeChecks = availableNativeChecks
            self.checks = checks
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var blocks: VercelContracts9.V2.Projects.Checks.Reply.Create.Blocks
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("isRerequestable")
        public var isRerequestable: Bool
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var requires: VercelContracts9.V2.Projects.Checks.Reply.Create.Requires
        public var source: VercelContracts9.V2.Projects.Checks.Reply.Create.Source
        @Named("sourceKind")
        public var sourceKind: String
        public var targets: [String]
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("sourceIntegrationConfigurationId")
        public var sourceIntegrationConfigurationId: String?

        public init(
            blocks: VercelContracts9.V2.Projects.Checks.Reply.Create.Blocks,
            createdAt: Double,
            id: String,
            isRerequestable: Bool,
            name: String,
            ownerId: String,
            projectId: String,
            requires: VercelContracts9.V2.Projects.Checks.Reply.Create.Requires,
            source: VercelContracts9.V2.Projects.Checks.Reply.Create.Source,
            sourceKind: String,
            targets: [String],
            timeout: Double,
            updatedAt: Double,
            deletedAt: Double? = nil,
            sourceIntegrationConfigurationId: String? = nil
        ) {
            self.blocks = blocks
            self.createdAt = createdAt
            self.id = id
            self.isRerequestable = isRerequestable
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.requires = requires
            self.source = source
            self.sourceKind = sourceKind
            self.targets = targets
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.sourceIntegrationConfigurationId = sourceIntegrationConfigurationId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var blocks: VercelContracts9.V2.Projects.Checks.Reply.Get.Blocks
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("isRerequestable")
        public var isRerequestable: Bool
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var requires: VercelContracts9.V2.Projects.Checks.Reply.Get.Requires
        public var source: VercelContracts9.V2.Projects.Checks.Reply.Get.Source
        @Named("sourceKind")
        public var sourceKind: String
        public var targets: [String]
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("sourceIntegrationConfigurationId")
        public var sourceIntegrationConfigurationId: String?

        public init(
            blocks: VercelContracts9.V2.Projects.Checks.Reply.Get.Blocks,
            createdAt: Double,
            id: String,
            isRerequestable: Bool,
            name: String,
            ownerId: String,
            projectId: String,
            requires: VercelContracts9.V2.Projects.Checks.Reply.Get.Requires,
            source: VercelContracts9.V2.Projects.Checks.Reply.Get.Source,
            sourceKind: String,
            targets: [String],
            timeout: Double,
            updatedAt: Double,
            deletedAt: Double? = nil,
            sourceIntegrationConfigurationId: String? = nil
        ) {
            self.blocks = blocks
            self.createdAt = createdAt
            self.id = id
            self.isRerequestable = isRerequestable
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.requires = requires
            self.source = source
            self.sourceKind = sourceKind
            self.targets = targets
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.sourceIntegrationConfigurationId = sourceIntegrationConfigurationId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var blocks: VercelContracts9.V2.Projects.Checks.Reply.Update.Blocks
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("isRerequestable")
        public var isRerequestable: Bool
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var requires: VercelContracts9.V2.Projects.Checks.Reply.Update.Requires
        public var source: VercelContracts9.V2.Projects.Checks.Reply.Update.Source
        @Named("sourceKind")
        public var sourceKind: String
        public var targets: [String]
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("sourceIntegrationConfigurationId")
        public var sourceIntegrationConfigurationId: String?

        public init(
            blocks: VercelContracts9.V2.Projects.Checks.Reply.Update.Blocks,
            createdAt: Double,
            id: String,
            isRerequestable: Bool,
            name: String,
            ownerId: String,
            projectId: String,
            requires: VercelContracts9.V2.Projects.Checks.Reply.Update.Requires,
            source: VercelContracts9.V2.Projects.Checks.Reply.Update.Source,
            sourceKind: String,
            targets: [String],
            timeout: Double,
            updatedAt: Double,
            deletedAt: Double? = nil,
            sourceIntegrationConfigurationId: String? = nil
        ) {
            self.blocks = blocks
            self.createdAt = createdAt
            self.id = id
            self.isRerequestable = isRerequestable
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.requires = requires
            self.source = source
            self.sourceKind = sourceKind
            self.targets = targets
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.sourceIntegrationConfigurationId = sourceIntegrationConfigurationId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let success: VercelContracts9.V2.Projects.Checks.Reply.Delete.Success

        public init() {
            self.success = .`true`
        }

        private init(success: VercelContracts9.V2.Projects.Checks.Reply.Delete.Success) {
            self.success = success
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.ListQuery.Blocks {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Request.ListQuery {
    public enum Blocks: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case buildStart = "build-start"
        case deploymentStart = "deployment-start"
        case deploymentAlias = "deployment-alias"
        case deploymentPromotion = "deployment-promotion"
        case none
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Blocks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-start": .buildStart
            case "deployment-alias": .deploymentAlias
            case "deployment-promotion": .deploymentPromotion
            case "deployment-start": .deploymentStart
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStart: "build-start"
        case .deploymentAlias: "deployment-alias"
        case .deploymentPromotion: "deployment-promotion"
        case .deploymentStart: "deployment-start"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Requires {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-ready": .buildReady
            case "deployment-url": .deploymentUrl
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildReady: "build-ready"
        case .deploymentUrl: "deployment-url"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("git-provider") {
                    return .gitProvider(try VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Webhook.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List.Checks {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source.GitProvider)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var blocks: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Blocks
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        @Named("isRerequestable")
        public var isRerequestable: Bool
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        @Named("projectId")
        public var projectId: String
        public var requires: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Requires
        public var source: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source
        @Named("sourceKind")
        public var sourceKind: String
        public var targets: [String]
        public var timeout: Double
        @Named("updatedAt")
        public var updatedAt: Double
        @Named("deletedAt")
        public var deletedAt: Double?
        @Named("sourceIntegrationConfigurationId")
        public var sourceIntegrationConfigurationId: String?

        public init(
            blocks: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Blocks,
            createdAt: Double,
            id: String,
            isRerequestable: Bool,
            name: String,
            ownerId: String,
            projectId: String,
            requires: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Requires,
            source: VercelContracts9.V2.Projects.Checks.Reply.List.Checks.Source,
            sourceKind: String,
            targets: [String],
            timeout: Double,
            updatedAt: Double,
            deletedAt: Double? = nil,
            sourceIntegrationConfigurationId: String? = nil
        ) {
            self.blocks = blocks
            self.createdAt = createdAt
            self.id = id
            self.isRerequestable = isRerequestable
            self.name = name
            self.ownerId = ownerId
            self.projectId = projectId
            self.requires = requires
            self.source = source
            self.sourceKind = sourceKind
            self.targets = targets
            self.timeout = timeout
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.sourceIntegrationConfigurationId = sourceIntegrationConfigurationId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Requires {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-ready": .buildReady
            case "deployment-url": .deploymentUrl
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildReady: "build-ready"
        case .deploymentUrl: "deployment-url"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Blocks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-start": .buildStart
            case "deployment-start": .deploymentStart
            case "deployment-alias": .deploymentAlias
            case "deployment-promotion": .deploymentPromotion
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStart: "build-start"
        case .deploymentStart: "deployment-start"
        case .deploymentAlias: "deployment-alias"
        case .deploymentPromotion: "deployment-promotion"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Source.Github.Provider {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Source.Github {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("github") { return .github(try VercelContracts9.V2.Projects.Checks.Request.Create.Source.Github.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["kind"]) { return .webhookId(try VercelContracts9.V2.Projects.Checks.Request.Create.Source.WebhookId.coder.parse(json: json)) }
                if json.isObject { return .integrationId(try VercelContracts9.V2.Projects.Checks.Request.Create.Source.IntegrationId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationId(let value): try VercelContracts9.V2.Projects.Checks.Request.Create.Source.IntegrationId.coder.json(value)
                case .webhookId(let value): try VercelContracts9.V2.Projects.Checks.Request.Create.Source.WebhookId.coder.json(value)
                case .github(let value): try VercelContracts9.V2.Projects.Checks.Request.Create.Source.Github.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationId: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("integrationId")
        public var integrationId: String?
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String?
        @Named("resourceId")
        public var resourceId: String?
        @Named("externalResourceId")
        public var externalResourceId: String?

        public init(kind: String? = nil, integrationId: String? = nil, integrationConfigurationId: String? = nil, resourceId: String? = nil, externalResourceId: String? = nil) {
            self.kind = kind
            self.integrationId = integrationId
            self.integrationConfigurationId = integrationConfigurationId
            self.resourceId = resourceId
            self.externalResourceId = externalResourceId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookId: Hashable, Sendable, JSON.Coded {
        public var kind: String
        @Named("webhookId")
        public var webhookId: String?

        public init(kind: String, webhookId: String? = nil) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var kind: String
        @Named("externalCheckName")
        public var externalCheckName: String
        public let provider: VercelContracts9.V2.Projects.Checks.Request.Create.Source.Github.Provider

        public init(kind: String, externalCheckName: String) {
            self.kind = kind
            self.externalCheckName = externalCheckName
            self.provider = .github
        }

        private init(kind: String, externalCheckName: String, provider: VercelContracts9.V2.Projects.Checks.Request.Create.Source.Github.Provider) {
            self.kind = kind
            self.externalCheckName = externalCheckName
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentStart
        case deploymentAlias
        case deploymentPromotion
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integrationId(VercelContracts9.V2.Projects.Checks.Request.Create.Source.IntegrationId)
        indirect case webhookId(VercelContracts9.V2.Projects.Checks.Request.Create.Source.WebhookId)
        indirect case github(VercelContracts9.V2.Projects.Checks.Request.Create.Source.Github)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Blocks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-start": .buildStart
            case "deployment-alias": .deploymentAlias
            case "deployment-promotion": .deploymentPromotion
            case "deployment-start": .deploymentStart
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStart: "build-start"
        case .deploymentAlias: "deployment-alias"
        case .deploymentPromotion: "deployment-promotion"
        case .deploymentStart: "deployment-start"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Requires {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-ready": .buildReady
            case "deployment-url": .deploymentUrl
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildReady: "build-ready"
        case .deploymentUrl: "deployment-url"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("git-provider") { return .gitProvider(try VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Webhook.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Projects.Checks.Reply.Create.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Projects.Checks.Reply.Create.Source.GitProvider)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Blocks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-start": .buildStart
            case "deployment-alias": .deploymentAlias
            case "deployment-promotion": .deploymentPromotion
            case "deployment-start": .deploymentStart
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStart: "build-start"
        case .deploymentAlias: "deployment-alias"
        case .deploymentPromotion: "deployment-promotion"
        case .deploymentStart: "deployment-start"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Requires {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-ready": .buildReady
            case "deployment-url": .deploymentUrl
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildReady: "build-ready"
        case .deploymentUrl: "deployment-url"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("git-provider") { return .gitProvider(try VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Webhook.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Get {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Projects.Checks.Reply.Get.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Projects.Checks.Reply.Get.Source.GitProvider)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Update.Requires {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-ready": .buildReady
            case "deployment-url": .deploymentUrl
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildReady: "build-ready"
        case .deploymentUrl: "deployment-url"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Update.Blocks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-start": .buildStart
            case "deployment-start": .deploymentStart
            case "deployment-alias": .deploymentAlias
            case "deployment-promotion": .deploymentPromotion
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStart: "build-start"
        case .deploymentStart: "deployment-start"
        case .deploymentAlias: "deployment-alias"
        case .deploymentPromotion: "deployment-promotion"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Update {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Request.Update {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentStart
        case deploymentAlias
        case deploymentPromotion
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Blocks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-start": .buildStart
            case "deployment-alias": .deploymentAlias
            case "deployment-promotion": .deploymentPromotion
            case "deployment-start": .deploymentStart
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildStart: "build-start"
        case .deploymentAlias: "deployment-alias"
        case .deploymentPromotion: "deployment-promotion"
        case .deploymentStart: "deployment-start"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Requires {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build-ready": .buildReady
            case "deployment-url": .deploymentUrl
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buildReady: "build-ready"
        case .deploymentUrl: "deployment-url"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Webhook.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Webhook {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.Provider {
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

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gitProvider = "git-provider"
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bitbucket
        case github
        case gitlab
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") { return .integration(try VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Integration.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("git-provider") { return .gitProvider(try VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("webhook") { return .webhook(try VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Webhook.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integration(let value): try VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Integration.coder.json(value)
                case .webhook(let value): try VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Webhook.coder.json(value)
                case .gitProvider(let value): try VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Integration.Kind
        @Named("externalResourceId")
        public var externalResourceId: String?
        @Named("resourceId")
        public var resourceId: String?

        public init(integrationConfigurationId: String, integrationId: String, externalResourceId: String? = nil, resourceId: String? = nil) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
            self.kind = .integration
        }

        private init(
            integrationConfigurationId: String,
            integrationId: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Integration.Kind,
            externalResourceId: String?,
            resourceId: String?
        ) {
            self.integrationConfigurationId = integrationConfigurationId
            self.integrationId = integrationId
            self.kind = kind
            self.externalResourceId = externalResourceId
            self.resourceId = resourceId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Webhook.Kind
        @Named("webhookId")
        public var webhookId: String?

        public init(webhookId: String? = nil) {
            self.webhookId = webhookId
            self.kind = .webhook
        }

        private init(kind: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Webhook.Kind, webhookId: String?) {
            self.kind = kind
            self.webhookId = webhookId
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitProvider: Hashable, Sendable, JSON.Coded {
        @Named("externalCheckName")
        public var externalCheckName: String
        public let kind: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.Kind
        public var provider: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.Provider

        public init(externalCheckName: String, provider: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.Provider) {
            self.externalCheckName = externalCheckName
            self.provider = provider
            self.kind = .gitProvider
        }

        private init(
            externalCheckName: String,
            kind: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.Kind,
            provider: VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider.Provider
        ) {
            self.externalCheckName = externalCheckName
            self.kind = kind
            self.provider = provider
        }
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentAlias
        case deploymentPromotion
        case deploymentStart
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Update {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integration(VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Integration)
        indirect case webhook(VercelContracts9.V2.Projects.Checks.Reply.Update.Source.Webhook)
        indirect case gitProvider(VercelContracts9.V2.Projects.Checks.Reply.Update.Source.GitProvider)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Projects.Checks.Reply.Delete.Success {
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

extension VercelContracts9.V2.Projects.Checks.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
