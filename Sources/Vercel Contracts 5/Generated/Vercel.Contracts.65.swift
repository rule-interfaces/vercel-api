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

extension VercelContracts5.V2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checks: Checks.Interface, Sendable {
        public protocol Interface {
            var runs: VercelContracts5.V2.Projects.Checks.Runs { get }
            func list(idOrName: String, _ query: VercelContracts5.V2.Projects.Checks.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts5.V2.Projects.Checks.Reply.List
            func create(
                idOrName: String,
                _ query: VercelContracts5.V2.Projects.Checks.Request.CreateQuery,
                _ request: VercelContracts5.V2.Projects.Checks.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.Checks2
            func get(idOrName: String, checkId: String, _ query: VercelContracts5.V2.Projects.Checks.Request.GetQuery) async throws(Vercel.Failure) -> Vercel.Checks2
            func update(
                idOrName: String,
                checkId: String,
                _ query: VercelContracts5.V2.Projects.Checks.Request.UpdateQuery,
                _ request: VercelContracts5.V2.Projects.Checks.Request.Update
            ) async throws(Vercel.Failure) -> Vercel.Checks2
            func delete(
                idOrName: String,
                checkId: String,
                _ query: VercelContracts5.V2.Projects.Checks.Request.DeleteQuery
            ) async throws(Vercel.Failure) -> VercelContracts5.V2.Projects.Checks.Reply.Delete
        }
    }
}

extension VercelContracts5.V2.Projects.Checks: HTTP.Interface {}

extension VercelContracts5.V2.Projects.Checks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "checks"
        HTTP.Query.form(VercelContracts5.V2.Projects.Checks.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Projects.Checks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/projects"
        \.idOrName
        "checks"
        HTTP.Query.form(VercelContracts5.V2.Projects.Checks.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Projects.Checks.Request.Create.self)
    }
}

extension VercelContracts5.V2.Projects.Checks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.idOrName
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts5.V2.Projects.Checks.Request.GetQuery.self)
    }
}

extension VercelContracts5.V2.Projects.Checks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/projects"
        \.idOrName
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts5.V2.Projects.Checks.Request.UpdateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Projects.Checks.Request.Update.self)
    }
}

extension VercelContracts5.V2.Projects.Checks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/projects"
        \.idOrName
        "checks"
        \.checkId
        HTTP.Query.form(VercelContracts5.V2.Projects.Checks.Request.DeleteQuery.self)
    }
}

extension VercelContracts5.V2.Projects.Checks {
    public enum Request {}
}

extension VercelContracts5.V2.Projects.Checks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var blocks: VercelContracts5.V2.Projects.Checks.Request.ListQuery.Blocks?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(blocks: VercelContracts5.V2.Projects.Checks.Request.ListQuery.Blocks? = nil, teamId: String? = nil, slug: String? = nil) {
            self.blocks = blocks
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts5.V2.Projects.Checks.Request {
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

extension VercelContracts5.V2.Projects.Checks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var requires: VercelContracts5.V2.Projects.Checks.Request.Create.Requires
        @Named("isRerequestable")
        public var isRerequestable: Bool?
        public var targets: [String]?
        public var blocks: VercelContracts5.V2.Projects.Checks.Request.Create.Blocks?
        public var source: VercelContracts5.V2.Projects.Checks.Request.Create.Source?
        public var timeout: Double?

        public init(
            name: String,
            requires: VercelContracts5.V2.Projects.Checks.Request.Create.Requires,
            isRerequestable: Bool? = nil,
            targets: [String]? = nil,
            blocks: VercelContracts5.V2.Projects.Checks.Request.Create.Blocks? = nil,
            source: VercelContracts5.V2.Projects.Checks.Request.Create.Source? = nil,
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

extension VercelContracts5.V2.Projects.Checks.Request {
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

extension VercelContracts5.V2.Projects.Checks.Request {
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

extension VercelContracts5.V2.Projects.Checks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("isRerequestable")
        public var isRerequestable: Bool?
        public var requires: VercelContracts5.V2.Projects.Checks.Request.Update.Requires?
        public var targets: [String]?
        public var blocks: VercelContracts5.V2.Projects.Checks.Request.Update.Blocks?
        public var timeout: Double?

        public init(
            name: String? = nil,
            isRerequestable: Bool? = nil,
            requires: VercelContracts5.V2.Projects.Checks.Request.Update.Requires? = nil,
            targets: [String]? = nil,
            blocks: VercelContracts5.V2.Projects.Checks.Request.Update.Blocks? = nil,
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

extension VercelContracts5.V2.Projects.Checks.Request {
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

extension VercelContracts5.V2.Projects.Checks {
    public enum Reply {}
}

extension VercelContracts5.V2.Projects.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("availableNativeChecks")
        public var availableNativeChecks: [String]
        public var checks: [Vercel.Checks2]

        public init(availableNativeChecks: [String], checks: [Vercel.Checks2]) {
            self.availableNativeChecks = availableNativeChecks
            self.checks = checks
        }
    }
}

extension VercelContracts5.V2.Projects.Checks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let success: VercelContracts5.V2.Projects.Checks.Reply.Delete.Success

        public init() {
            self.success = .`true`
        }

        private init(success: VercelContracts5.V2.Projects.Checks.Reply.Delete.Success) {
            self.success = success
        }
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.ListQuery.Blocks {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Projects.Checks.Request.ListQuery {
    public enum Blocks: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case buildStart = "build-start"
        case deploymentStart = "deployment-start"
        case deploymentAlias = "deployment-alias"
        case deploymentPromotion = "deployment-promotion"
        case none
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Create.Requires {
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

extension VercelContracts5.V2.Projects.Checks.Request.Create.Blocks {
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

extension VercelContracts5.V2.Projects.Checks.Request.Create.Source.Github.Provider {
    public var description: String { rawValue }
}

extension VercelContracts5.V2.Projects.Checks.Request.Create.Source.Github {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case github
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Create.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("github") { return .github(try VercelContracts5.V2.Projects.Checks.Request.Create.Source.Github.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["kind"]) { return .webhookId(try VercelContracts5.V2.Projects.Checks.Request.Create.Source.WebhookId.coder.parse(json: json)) }
                if json.isObject { return .integrationId(try VercelContracts5.V2.Projects.Checks.Request.Create.Source.IntegrationId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integrationId(let value): try VercelContracts5.V2.Projects.Checks.Request.Create.Source.IntegrationId.coder.json(value)
                case .webhookId(let value): try VercelContracts5.V2.Projects.Checks.Request.Create.Source.WebhookId.coder.json(value)
                case .github(let value): try VercelContracts5.V2.Projects.Checks.Request.Create.Source.Github.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Create.Source {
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

extension VercelContracts5.V2.Projects.Checks.Request.Create.Source {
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

extension VercelContracts5.V2.Projects.Checks.Request.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var kind: String
        @Named("externalCheckName")
        public var externalCheckName: String
        public let provider: VercelContracts5.V2.Projects.Checks.Request.Create.Source.Github.Provider

        public init(kind: String, externalCheckName: String) {
            self.kind = kind
            self.externalCheckName = externalCheckName
            self.provider = .github
        }

        private init(kind: String, externalCheckName: String, provider: VercelContracts5.V2.Projects.Checks.Request.Create.Source.Github.Provider) {
            self.kind = kind
            self.externalCheckName = externalCheckName
            self.provider = provider
        }
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Create {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Create {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentStart
        case deploymentAlias
        case deploymentPromotion
        case none
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case integrationId(VercelContracts5.V2.Projects.Checks.Request.Create.Source.IntegrationId)
        indirect case webhookId(VercelContracts5.V2.Projects.Checks.Request.Create.Source.WebhookId)
        indirect case github(VercelContracts5.V2.Projects.Checks.Request.Create.Source.Github)
        case other(JSON)
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Update.Requires {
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

extension VercelContracts5.V2.Projects.Checks.Request.Update.Blocks {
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

extension VercelContracts5.V2.Projects.Checks.Request.Update {
    public enum Requires: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildReady
        case deploymentUrl
        case none
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.Checks.Request.Update {
    public enum Blocks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buildStart
        case deploymentStart
        case deploymentAlias
        case deploymentPromotion
        case none
        case other(String)
    }
}

extension VercelContracts5.V2.Projects.Checks.Reply.Delete.Success {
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

extension VercelContracts5.V2.Projects.Checks.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
