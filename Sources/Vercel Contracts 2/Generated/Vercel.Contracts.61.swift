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
public import Vercel_Types_2

extension VercelContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogDrains: LogDrains.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: VercelContracts2.V1.LogDrains.Request.GetQuery) async throws(Vercel.Failure) -> VercelContracts2.V1.LogDrains.Reply.Get
            func delete(id: String, _ query: VercelContracts2.V1.LogDrains.Request.DeleteQuery) async throws(Vercel.Failure)
            func list(_ query: VercelContracts2.V1.LogDrains.Request.ListQuery) async throws(Vercel.Failure) -> [VercelContracts2.V1.LogDrains.Reply.List]
            func create(_ query: VercelContracts2.V1.LogDrains.Request.CreateQuery, _ request: VercelContracts2.V1.LogDrains.Request.Create) async throws(Vercel.Failure) -> JSON
        }
    }
}

extension VercelContracts2.V1.LogDrains: HTTP.Interface {}

extension VercelContracts2.V1.LogDrains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/log-drains"
        \.id
        HTTP.Query.form(VercelContracts2.V1.LogDrains.Request.GetQuery.self)
    }
}

extension VercelContracts2.V1.LogDrains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/log-drains"
        \.id
        HTTP.Query.form(VercelContracts2.V1.LogDrains.Request.DeleteQuery.self)
    }
}

extension VercelContracts2.V1.LogDrains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/log-drains"
        HTTP.Query.form(VercelContracts2.V1.LogDrains.Request.ListQuery.self)
    }
}

extension VercelContracts2.V1.LogDrains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/log-drains"
        HTTP.Query.form(VercelContracts2.V1.LogDrains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts2.V1.LogDrains.Request.Create.self)
    }
}

extension VercelContracts2.V1.LogDrains {
    public enum Request {}
}

extension VercelContracts2.V1.LogDrains.Request {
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

extension VercelContracts2.V1.LogDrains.Request {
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

extension VercelContracts2.V1.LogDrains.Request {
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

extension VercelContracts2.V1.LogDrains.Request {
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

extension VercelContracts2.V1.LogDrains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("deliveryFormat")
        public var deliveryFormat: VercelContracts2.V1.LogDrains.Request.Create.DeliveryFormat
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sources: [VercelContracts2.V1.LogDrains.Request.Create.Sources]
        public var headers: [String: String]?
        @Named("projectIds")
        public var projectIds: [String]?
        public var environments: [VercelContracts2.V1.LogDrains.Request.Create.Environments]?
        public var secret: String?
        @Named("samplingRate")
        public var samplingRate: Double?
        public var name: String?

        public init(
            deliveryFormat: VercelContracts2.V1.LogDrains.Request.Create.DeliveryFormat,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sources: [VercelContracts2.V1.LogDrains.Request.Create.Sources],
            headers: [String: String]? = nil,
            projectIds: [String]? = nil,
            environments: [VercelContracts2.V1.LogDrains.Request.Create.Environments]? = nil,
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

extension VercelContracts2.V1.LogDrains {
    public enum Reply {}
}

extension VercelContracts2.V1.LogDrains.Reply {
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
        public var projectsMetadata: [Vercel.ProjectsMetadata]?

        public init(
            createdFrom: String,
            clientId: String? = nil,
            configurationId: String? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectsMetadata: [Vercel.ProjectsMetadata]? = nil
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

extension VercelContracts2.V1.LogDrains.Reply {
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
        public var projectsMetadata: [Vercel.ProjectsMetadata]?

        public init(
            clientId: String? = nil,
            configurationId: String? = nil,
            createdFrom: String? = nil,
            integrationConfigurationUri: String? = nil,
            integrationIcon: String? = nil,
            integrationWebsite: String? = nil,
            projectsMetadata: [Vercel.ProjectsMetadata]? = nil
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

extension VercelContracts2.V1.LogDrains.Request.Create.DeliveryFormat {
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

extension VercelContracts2.V1.LogDrains.Request.Create.Sources {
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

extension VercelContracts2.V1.LogDrains.Request.Create.Environments {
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

extension VercelContracts2.V1.LogDrains.Request.Create {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts2.V1.LogDrains.Request.Create {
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

extension VercelContracts2.V1.LogDrains.Request.Create {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}
